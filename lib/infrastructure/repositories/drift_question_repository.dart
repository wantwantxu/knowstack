import 'package:drift/drift.dart';

import '../../domain/entities/category.dart';
import '../../domain/entities/enums.dart';
import '../../domain/entities/question.dart';
import '../../domain/repositories/question_repository.dart';
import '../database/app_database.dart';
import '../database/mappers.dart';

class DriftQuestionRepository implements QuestionRepository {
  DriftQuestionRepository(this._db);

  final AppDatabase _db;

  @override
  Future<List<Category>> getCategories({Module? module}) async {
    final query = _db.select(_db.categories)
      ..orderBy([(t) => OrderingTerm.asc(t.sortOrder)]);
    if (module != null) {
      query.where((t) => t.module.equals(module.name));
    }
    final rows = await query.get();
    return rows.map(categoryFromRow).toList(growable: false);
  }

  @override
  Future<List<Category>> getChildren(String parentId) async {
    final rows = await (_db.select(_db.categories)
          ..where((t) => t.parentId.equals(parentId))
          ..orderBy([(t) => OrderingTerm.asc(t.sortOrder)]))
        .get();
    return rows.map(categoryFromRow).toList(growable: false);
  }

  @override
  Future<Category?> getCategory(String id) async {
    final row = await (_db.select(_db.categories)..where((t) => t.id.equals(id)))
        .getSingleOrNull();
    return row == null ? null : categoryFromRow(row);
  }

  @override
  Future<Question?> getQuestion(String id) async {
    final row = await (_db.select(_db.questions)..where((t) => t.id.equals(id)))
        .getSingleOrNull();
    return row == null ? null : questionFromRow(row);
  }

  @override
  Future<List<Question>> query(QuestionQuery query) async {
    final statement = _db.select(_db.questions);

    if (query.module != null) {
      final categoryIds = await _categoryIdsForModule(query.module!);
      if (categoryIds.isEmpty) return const [];
      statement.where((t) => t.categoryId.isIn(categoryIds));
    }

    final modules = query.modules;
    if (modules != null && modules.isNotEmpty) {
      final categoryIds = <String>{};
      for (final module in modules) {
        categoryIds.addAll(await _categoryIdsForModule(module));
      }
      if (categoryIds.isEmpty) return const [];
      statement.where((t) => t.categoryId.isIn(categoryIds));
    }

    if (query.categoryId != null) {
      final ids = <String>[query.categoryId!];
      if (query.includeSubcategories) {
        ids.addAll(await _childCategoryIds(query.categoryId!));
      }
      statement.where((t) => t.categoryId.isIn(ids));
    }

    final categoryIds = query.categoryIds;
    if (categoryIds != null && categoryIds.isNotEmpty) {
      final ids = <String>{...categoryIds};
      if (query.includeSubcategories) {
        for (final categoryId in categoryIds) {
          ids.addAll(await _childCategoryIds(categoryId));
        }
      }
      statement.where((t) => t.categoryId.isIn(ids));
    }

    if (query.subCategoryId != null) {
      statement.where((t) => t.subCategoryId.equals(query.subCategoryId!));
    }

    final subCategoryIds = query.subCategoryIds;
    if (subCategoryIds != null && subCategoryIds.isNotEmpty) {
      statement.where((t) => t.subCategoryId.isIn(subCategoryIds));
    }

    final difficulties = query.difficulties;
    if (difficulties != null && difficulties.isNotEmpty) {
      statement.where((t) => t.difficulty.isIn(difficulties));
    }

    final types = query.types;
    if (types != null && types.isNotEmpty) {
      statement.where((t) => t.questionType.isIn(types.map((e) => e.name)));
    }

    final ids = query.ids;
    if (ids != null) {
      if (ids.isEmpty) return const [];
      statement.where((t) => t.id.isIn(ids));
    }

    final search = query.search?.trim();
    if (search != null && search.isNotEmpty) {
      statement.where(
        (t) =>
            t.title.contains(search) |
            t.question.contains(search) |
            t.knowledgePoint.contains(search) |
            t.tagsJson.contains(search),
      );
    }

    if (query.onlyFavorite || query.onlyWrong || query.onlyDue) {
      final ids = await _progressFilteredIds(query);
      if (ids.isEmpty) return const [];
      statement.where((t) => t.id.isIn(ids));
    }

    switch (query.sort) {
      case QuestionSort.frequencyDesc:
        statement.orderBy([
          (t) => OrderingTerm.desc(t.frequency),
          (t) => OrderingTerm.asc(t.id),
        ]);
      case QuestionSort.difficultyAsc:
        statement.orderBy([
          (t) => OrderingTerm.asc(t.difficulty),
          (t) => OrderingTerm.asc(t.id),
        ]);
      case QuestionSort.difficultyDesc:
        statement.orderBy([
          (t) => OrderingTerm.desc(t.difficulty),
          (t) => OrderingTerm.asc(t.id),
        ]);
      case QuestionSort.random:
        statement.orderBy([(_) => OrderingTerm.random()]);
      case QuestionSort.defaultOrder:
        statement.orderBy([(t) => OrderingTerm.asc(t.id)]);
    }

    if (query.limit != null) statement.limit(query.limit!, offset: query.offset);

    final rows = await statement.get();
    return rows.map(questionFromRow).toList(growable: false);
  }

  @override
  Future<int> count(QuestionQuery query) async {
    final questions = await this.query(query.copyWith(limit: null, offset: null));
    return questions.length;
  }

  @override
  Future<Map<String, int>> countByCategory({Module? module}) async {
    final countExp = _db.questions.id.count();
    final statement = _db.selectOnly(_db.questions)
      ..addColumns([_db.questions.categoryId, countExp])
      ..groupBy([_db.questions.categoryId]);

    if (module != null) {
      final categoryIds = await _categoryIdsForModule(module);
      if (categoryIds.isEmpty) return const {};
      statement.where(_db.questions.categoryId.isIn(categoryIds));
    }

    final rows = await statement.get();
    return {
      for (final row in rows)
        row.read(_db.questions.categoryId)!: row.read(countExp) ?? 0,
    };
  }

  @override
  Future<Map<String, int>> countBySubCategory({Module? module}) async {
    final countExp = _db.questions.id.count();
    final statement = _db.selectOnly(_db.questions)
      ..addColumns([_db.questions.subCategoryId, countExp])
      ..where(_db.questions.subCategoryId.isNotNull())
      ..groupBy([_db.questions.subCategoryId]);

    if (module != null) {
      final categoryIds = await _categoryIdsForModule(module);
      if (categoryIds.isEmpty) return const {};
      statement.where(_db.questions.categoryId.isIn(categoryIds));
    }

    final rows = await statement.get();
    return {
      for (final row in rows)
        row.read(_db.questions.subCategoryId)!: row.read(countExp) ?? 0,
    };
  }

  @override
  Future<List<ImportedPack>> importedPacks() async {
    final rows = await (_db.select(_db.packImports)
          ..orderBy([(t) => OrderingTerm.asc(t.packId)]))
        .get();
    return [
      for (final row in rows)
        ImportedPack(
          packId: row.packId,
          version: row.version,
          questionCount: row.questionCount,
          importedAt: DateTime.fromMillisecondsSinceEpoch(row.importedAt),
        ),
    ];
  }

  @override
  Future<List<Question>> recommended({
    required Module module,
    int limit = 10,
  }) {
    return query(
      QuestionQuery(
        module: module,
        sort: QuestionSort.frequencyDesc,
        limit: limit,
      ),
    );
  }

  @override
  Future<List<Question>> byIds(List<String> ids) async {
    if (ids.isEmpty) return const [];
    final rows = await (_db.select(_db.questions)..where((t) => t.id.isIn(ids)))
        .get();
    final byId = {for (final row in rows) row.id: questionFromRow(row)};
    return [for (final id in ids) if (byId[id] != null) byId[id]!];
  }

  Future<List<String>> _categoryIdsForModule(Module module) async {
    final rows = await (_db.select(_db.categories)
          ..where((t) => t.module.equals(module.name)))
        .get();
    return rows.map((row) => row.id).toList(growable: false);
  }

  Future<List<String>> _childCategoryIds(String parentId) async {
    final rows = await (_db.select(_db.categories)
          ..where((t) => t.parentId.equals(parentId)))
        .get();
    return rows.map((row) => row.id).toList(growable: false);
  }

  Future<List<String>> _progressFilteredIds(QuestionQuery query) async {
    final statement = _db.select(_db.questionProgresses);
    if (query.onlyFavorite) {
      statement.where((t) => t.isFavorite.equals(true));
    }
    if (query.onlyWrong) {
      statement.where((t) => t.inWrongBook.equals(true));
    }
    if (query.onlyDue) {
      statement.where(
        (t) => t.nextReviewAt.isNotNull() &
            t.nextReviewAt.isSmallerOrEqualValue(
              DateTime.now().millisecondsSinceEpoch,
            ),
      );
    }
    final rows = await statement.get();
    return rows.map((row) => row.questionId).toList(growable: false);
  }
}
