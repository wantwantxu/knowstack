import 'package:dio/dio.dart';
import 'package:drift/drift.dart';
import 'package:flutter/services.dart';

import '../../domain/entities/category.dart';
import '../../domain/entities/question.dart';
import '../../domain/services/question_bank_importer.dart';
import '../database/app_database.dart';
import '../database/mappers.dart';
import 'pack_validator.dart';

const String kBankAssetRoot = 'assets/question_bank';
const String kCategoriesAsset = '$kBankAssetRoot/categories.json';
const String kManifestAsset = '$kBankAssetRoot/manifest.json';

class _PackEntry {
  const _PackEntry({
    required this.packId,
    required this.name,
    required this.version,
    required this.location,
  });

  final String packId;
  final String name;
  final int version;
  final String location;
}

/// 题库导入：内置题包按 manifest 的 version 增量更新，用户导入的题包整包替换。
class DriftQuestionBankImporter implements QuestionBankImporter {
  DriftQuestionBankImporter({
    required AppDatabase database,
    required AssetBundle assets,
    Dio? dio,
  })  : _db = database,
        _assets = assets,
        _dio = dio ?? Dio();

  final AppDatabase _db;
  final AssetBundle _assets;
  final Dio _dio;

  @override
  Future<ImportResult> importBundled({bool force = false}) async {
    await _importCategoriesFromAssets();
    final manifest = decodeJsonObject(await _assets.loadString(kManifestAsset));
    if (manifest == null) {
      return const ImportResult(errors: ['内置 manifest.json 不是合法 JSON 对象']);
    }

    // 本地题量明显高于 manifest 时，视为旧版换皮题未清掉，自动强制重导。
    if (!force) {
      var expectedCount = 0;
      final packs = manifest['packs'];
      if (packs is List) {
        for (final raw in packs) {
          if (raw is Map && raw['questionCount'] is int) {
            expectedCount += raw['questionCount'] as int;
          }
        }
      }
      final actualCount =
          await _db.select(_db.questions).get().then((rows) => rows.length);
      if (expectedCount > 0 && actualCount > expectedCount * 1.3) {
        force = true;
      }
    }

    final entries = _manifestEntries(manifest);
    if (force) {
      // 先清版本记录与对应题目，避免校验失败时旧换皮题残留。
      await _db.transaction(() async {
        await _db.delete(_db.packImports).go();
        for (final entry in entries) {
          await (_db.delete(_db.questions)
                ..where((t) => t.packId.equals(entry.packId)))
              .go();
        }
      });
    }
    return _run(
      entries,
      (location) async {
        try {
          return await _assets.loadString('$kBankAssetRoot/$location');
        } on Exception {
          return null;
        }
      },
    );
  }

  @override
  Future<ImportResult> importFromJson(String content, {String? sourceLabel}) {
    return _run(
      const [],
      (_) async => content,
      singlePackContent: content,
      sourceLabel: sourceLabel,
    );
  }

  @override
  Future<ImportResult> updateFromRemote(String manifestUrl) async {
    final Uri base;
    try {
      base = Uri.parse(manifestUrl);
      final response = await _dio.get<String>(manifestUrl);
      final manifest = decodeJsonObject(response.data ?? '');
      if (manifest == null) {
        return ImportResult(errors: ['远程 manifest 不是合法 JSON 对象：$manifestUrl']);
      }
      return await _run(
        _manifestEntries(manifest, base: base),
        (location) async {
          try {
            final response = await _dio.get<String>(location);
            return response.data;
          } on DioException {
            return null;
          }
        },
      );
    } on DioException catch (error) {
      return ImportResult(errors: ['远程题库更新失败：${error.message}']);
    } on FormatException catch (error) {
      return ImportResult(errors: ['远程 manifest 地址无效：${error.message}']);
    }
  }

  Future<ImportResult> _run(
    List<_PackEntry> entries,
    Future<String?> Function(String location) load, {
    String? singlePackContent,
    String? sourceLabel,
  }) async {
    final sources = <_PackEntry>[...entries];
    if (singlePackContent != null) {
      final pack = decodeJsonObject(singlePackContent);
      final packId = pack?['packId'];
      final version = pack?['version'];
      if (packId is! String || version is! int) {
        return const ImportResult(errors: ['题包缺少 packId 或 version']);
      }
      sources.add(
        _PackEntry(
          packId: packId,
          name: pack?['name'] as String? ?? packId,
          version: version,
          location: sourceLabel ?? packId,
        ),
      );
    }

    final index = await _categoryIndex();
    final seenQuestionIds = <String>{};
    final seenTitles = <String>{};
    final importedPacks = <String>[];
    final skippedPacks = <String>[];
    final errors = <String>[];
    final warnings = <String>[];
    var importedQuestions = 0;

    for (final entry in sources) {
      final existing = await (_db.select(_db.packImports)
            ..where((t) => t.packId.equals(entry.packId)))
          .getSingleOrNull();

      if (existing != null &&
          existing.version >= entry.version &&
          singlePackContent == null) {
        skippedPacks.add(entry.name);
        continue;
      }

      final content = await load(entry.location);
      if (content == null) {
        errors.add('${entry.name}：题包文件读取失败（${entry.location}）');
        continue;
      }
      final pack = decodeJsonObject(content);
      if (pack == null) {
        errors.add('${entry.name}：不是合法 JSON 对象');
        continue;
      }

      final validation = PackValidator(
        categories: index,
        seenQuestionIds: seenQuestionIds,
        seenTitles: seenTitles,
      ).validate(pack);

      warnings.addAll(
        validation.warnings
            .take(20)
            .map((issue) => '${entry.name} ${issue.location}：${issue.message}'),
      );
      if (!validation.isValid) {
        errors.addAll(
          validation.errors
              .take(20)
              .map((issue) => '${entry.name} ${issue.location}：${issue.message}'),
        );
        continue;
      }

      final rawQuestions = (pack['questions'] as List)
          .whereType<Map<String, Object?>>()
          .toList(growable: false);
      final companions = <QuestionsCompanion>[];
      var failed = false;
      for (final raw in rawQuestions) {
        try {
          companions.add(
            questionToCompanion(_normalize(raw, entry.packId, index)),
          );
        } on Object catch (error) {
          errors.add('${entry.name} ${raw['id']}：解析失败（$error）');
          failed = true;
          break;
        }
      }
      if (failed) continue;

      await _db.transaction(() async {
        await (_db.delete(_db.questions)
              ..where((t) => t.packId.equals(entry.packId)))
            .go();
        await _db.batch(
          (batch) => batch.insertAll(
            _db.questions,
            companions,
            mode: InsertMode.insertOrReplace,
          ),
        );
        await _db.into(_db.packImports).insertOnConflictUpdate(
              PackImportsCompanion.insert(
                packId: entry.packId,
                version: entry.version,
                questionCount: companions.length,
                importedAt: DateTime.now().millisecondsSinceEpoch,
              ),
            );
        await _db.customStatement(
          'DELETE FROM question_progresses '
          'WHERE question_id NOT IN (SELECT id FROM questions)',
        );
      });

      importedPacks.add(entry.name);
      importedQuestions += companions.length;
    }

    return ImportResult(
      importedPacks: importedPacks,
      skippedPacks: skippedPacks,
      importedQuestions: importedQuestions,
      errors: errors,
      warnings: warnings,
    );
  }

  Question _normalize(
    Map<String, Object?> raw,
    String packId,
    CategoryIndex index,
  ) {
    var question = Question.fromJson(raw);

    final parentId = index.parentsById[question.categoryId];
    if (parentId != null) {
      question = question.copyWith(
        categoryId: parentId,
        subCategoryId: question.subCategoryId ?? question.categoryId,
      );
    }

    if (question.questionType.isChoice) {
      question = question.copyWith(
        answer: QuestionAnswer(keys: question.answer.normalizedKeys),
      );
    } else {
      question = question.copyWith(
        answer: QuestionAnswer(
          text: question.answer.text ?? question.answer.keys.join('、'),
        ),
      );
    }

    return question.copyWith(packId: packId);
  }

  Future<CategoryIndex> _categoryIndex() async {
    final rows = await _db.select(_db.categories).get();
    return CategoryIndex({for (final row in rows) row.id: row.parentId});
  }

  Future<void> _importCategoriesFromAssets() async {
    final json = decodeJsonObject(await _assets.loadString(kCategoriesAsset));
    final raw = json?['categories'];
    if (raw is! List) return;
    final companions = raw
        .whereType<Map<String, Object?>>()
        .map((item) => categoryToCompanion(Category.fromJson(item)))
        .toList(growable: false);
    await _db.batch(
      (batch) => batch.insertAll(
        _db.categories,
        companions,
        mode: InsertMode.insertOrReplace,
      ),
    );
  }

  List<_PackEntry> _manifestEntries(
    Map<String, dynamic> manifest, {
    Uri? base,
  }) {
    final raw = manifest['packs'];
    if (raw is! List) return const [];
    final entries = <_PackEntry>[];
    for (final item in raw.whereType<Map<String, dynamic>>()) {
      final packId = item['packId'];
      final version = item['version'];
      final file = item['file'];
      if (packId is! String || version is! int || file is! String) continue;
      entries.add(
        _PackEntry(
          packId: packId,
          name: item['name'] as String? ?? packId,
          version: version,
          location: base == null ? file : base.resolve(file).toString(),
        ),
      );
    }
    return entries;
  }
}
