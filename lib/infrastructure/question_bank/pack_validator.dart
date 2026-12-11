import 'dart:convert';

const int kSchemaVersion = 1;

const Set<String> kModules = {'tech', 'pm', 'pmp', 'ruankao'};

const Set<String> kQuestionTypes = {
  'recall',
  'single',
  'multiple',
  'judge',
  'scenario',
};

const Set<String> kSourceTypes = {
  'publicRepo',
  'publicCommunity',
  'officialDoc',
  'original',
  'aiGenerated',
  'officialExam',
};

const Set<String> kReviewStatuses = {'pending', 'verified', 'disputed'};

const Set<String> kChoiceTypes = {'single', 'multiple', 'judge'};

class PackIssue {
  const PackIssue(this.location, this.message, {this.isWarning = false});

  final String location;
  final String message;
  final bool isWarning;

  @override
  String toString() =>
      '${isWarning ? 'WARN' : 'ERROR'} $location: $message';
}

class PackValidationResult {
  PackValidationResult(this.issues, this.questionCount);

  final List<PackIssue> issues;
  final int questionCount;

  List<PackIssue> get errors => issues.where((i) => !i.isWarning).toList();
  List<PackIssue> get warnings => issues.where((i) => i.isWarning).toList();

  bool get isValid => errors.isEmpty;
}

class CategoryIndex {
  CategoryIndex(this.parentsById);

  /// categoryId -> parentId（顶级分类为 null）
  final Map<String, String?> parentsById;

  factory CategoryIndex.fromJson(Map<String, dynamic> json) {
    final parents = <String, String?>{};
    final raw = json['categories'];
    if (raw is List) {
      for (final item in raw.whereType<Map<String, dynamic>>()) {
        final id = item['id'];
        if (id is String) {
          parents[id] = item['parentId'] as String?;
        }
      }
    }
    return CategoryIndex(parents);
  }

  bool contains(String id) => parentsById.containsKey(id);

  bool isChildOf(String childId, String parentId) =>
      parentsById[childId] == parentId;
}

/// 校验一个题包（原始 JSON Map），不依赖 Flutter，可同时用于 App 导入与命令行。
class PackValidator {
  PackValidator({
    required this.categories,
    Set<String>? seenQuestionIds,
    Set<String>? seenTitles,
  })  : seenQuestionIds = seenQuestionIds ?? <String>{},
        seenTitles = seenTitles ?? <String>{};

  final CategoryIndex categories;

  /// 传入的集合会被就地更新，便于跨题包检测重复 id / title。
  final Set<String> seenQuestionIds;
  final Set<String> seenTitles;

  PackValidationResult validate(Map<String, dynamic> pack) {
    final issues = <PackIssue>[];
    final packId = pack['packId'];

    if (pack['schemaVersion'] != kSchemaVersion) {
      issues.add(PackIssue('pack', 'schemaVersion 必须为 $kSchemaVersion'));
    }
    if (packId is! String || packId.isEmpty) {
      issues.add(const PackIssue('pack', 'packId 缺失'));
    } else if (!RegExp(r'^[a-z0-9-]+$').hasMatch(packId)) {
      issues.add(PackIssue('pack', 'packId 只能包含小写字母、数字和连字符：$packId'));
    }
    if (!_isNonEmptyString(pack['name'])) {
      issues.add(const PackIssue('pack', 'name 缺失'));
    }
    if (!kModules.contains(pack['module'])) {
      issues.add(PackIssue('pack', 'module 非法：${pack['module']}'));
    }
    if (pack['version'] is! int || (pack['version'] as int) < 1) {
      issues.add(const PackIssue('pack', 'version 必须为 >= 1 的整数'));
    }

    final rawQuestions = pack['questions'];
    if (rawQuestions is! List || rawQuestions.isEmpty) {
      issues.add(const PackIssue('pack', 'questions 必须是非空数组'));
      return PackValidationResult(issues, 0);
    }

    var count = 0;
    for (var i = 0; i < rawQuestions.length; i++) {
      final raw = rawQuestions[i];
      final location = 'questions[$i]';
      if (raw is! Map<String, dynamic>) {
        issues.add(PackIssue(location, '题目必须是对象'));
        continue;
      }
      final id = raw['id'];
      final where = id is String && id.isNotEmpty ? '$location($id)' : location;
      issues.addAll(_validateQuestion(raw, where));
      count++;
    }

    return PackValidationResult(issues, count);
  }

  List<PackIssue> _validateQuestion(Map<String, dynamic> q, String where) {
    final issues = <PackIssue>[];

    void error(String message) => issues.add(PackIssue(where, message));
    void warn(String message) =>
        issues.add(PackIssue(where, message, isWarning: true));

    final id = q['id'];
    if (!_isNonEmptyString(id)) {
      error('id 缺失');
    } else if (!seenQuestionIds.add(id as String)) {
      error('id 重复：$id');
    }

    final title = q['title'];
    if (!_isNonEmptyString(title)) {
      error('title 缺失');
    } else if (!seenTitles.add(title as String)) {
      error('title 重复：$title');
    }

    final categoryId = q['categoryId'];
    if (!_isNonEmptyString(categoryId)) {
      error('categoryId 缺失');
    } else if (!categories.contains(categoryId as String)) {
      error('categoryId 不存在于分类体系：$categoryId');
    }

    final subCategoryId = q['subCategoryId'];
    if (subCategoryId != null) {
      if (subCategoryId is! String) {
        error('subCategoryId 必须是字符串');
      } else if (!categories.contains(subCategoryId)) {
        error('subCategoryId 不存在于分类体系：$subCategoryId');
      } else if (categoryId is String &&
          !categories.isChildOf(subCategoryId, categoryId)) {
        error('subCategoryId $subCategoryId 不是 categoryId $categoryId 的子分类');
      }
    }

    final questionType = q['questionType'];
    if (!kQuestionTypes.contains(questionType)) {
      error('questionType 非法：$questionType');
      return issues;
    }

    for (final field in const ['difficulty', 'frequency']) {
      final value = q[field];
      if (value == null) continue;
      if (value is! int || value < 1 || value > 5) {
        error('$field 必须是 1-5 的整数');
      }
    }

    if (!_isNonEmptyString(q['question'])) {
      error('question 缺失');
    }

    final optionKeys = _validateOptions(q['options'], where, issues);

    if (!_validateAnswer(q['answer'], questionType as String, optionKeys, issues, where)) {
      // 具体错误已在 _validateAnswer 中登记
    }

    if (kChoiceTypes.contains(questionType) && !_isNonEmptyString(q['analysis'])) {
      error('选择题必须提供 analysis');
    }

    for (final field in const ['tags', 'keyPoints', 'relatedQuestions']) {
      final value = q[field];
      if (value == null) continue;
      if (value is! List || value.any((e) => e is! String)) {
        error('$field 必须是字符串数组');
      }
    }

    for (final field in const [
      'knowledgePoint',
      'analysis',
      'mnemonic',
      'interviewAnswer',
      'code',
      'applicableVersion',
      'sourceDate',
      'verifiedAt',
      'sourceUrl',
    ]) {
      final value = q[field];
      if (value != null && value is! String) {
        error('$field 必须是字符串');
      }
    }

    if (!_isNonEmptyString(q['sourceName'])) {
      error('sourceName 缺失');
    }
    if (!kSourceTypes.contains(q['sourceType'])) {
      error('sourceType 非法：${q['sourceType']}');
    }
    if (!kReviewStatuses.contains(q['reviewStatus'])) {
      error('reviewStatus 非法：${q['reviewStatus']}');
    }

    if (q['sourceType'] == 'aiGenerated' && q['reviewStatus'] != 'pending') {
      warn('AI 生成题目的 reviewStatus 应为 pending');
    }

    if (questionType == 'scenario') {
      for (final field in const ['scenarioBackground', 'recommendedSolution']) {
        if (!_isNonEmptyString(q[field])) {
          error('场景题必须提供 $field');
        }
      }
    }

    return issues;
  }

  Set<String> _validateOptions(
    Object? raw,
    String where,
    List<PackIssue> issues,
  ) {
    final keys = <String>{};
    if (raw == null) return keys;
    if (raw is! List) {
      issues.add(PackIssue(where, 'options 必须是数组'));
      return keys;
    }
    for (var i = 0; i < raw.length; i++) {
      final option = raw[i];
      if (option is! Map<String, dynamic>) {
        issues.add(PackIssue(where, 'options[$i] 必须是对象'));
        continue;
      }
      final key = option['key'];
      final text = option['text'];
      if (key is! String || !RegExp(r'^[A-Z]$').hasMatch(key)) {
        issues.add(PackIssue(where, 'options[$i].key 必须是 A-Z 的单个字母'));
        continue;
      }
      if (!keys.add(key)) {
        issues.add(PackIssue(where, 'options key 重复：$key'));
      }
      if (!_isNonEmptyString(text)) {
        issues.add(PackIssue(where, 'options[$i].text 缺失'));
      }
    }
    return keys;
  }

  bool _validateAnswer(
    Object? answer,
    String questionType,
    Set<String> optionKeys,
    List<PackIssue> issues,
    String where,
  ) {
    void error(String message) => issues.add(PackIssue(where, message));

    switch (questionType) {
      case 'recall':
      case 'scenario':
        if (!_isNonEmptyString(answer)) {
          error('answer 必须是 Markdown 文本');
          return false;
        }
        return true;
      case 'single':
        if (answer is! String) {
          error('单选题 answer 必须是选项 key');
          return false;
        }
        if (!optionKeys.contains(answer)) {
          error('answer $answer 不在选项中');
          return false;
        }
        return true;
      case 'judge':
        if (answer is! String) {
          error('判断题 answer 必须是选项 key 或 true/false');
          return false;
        }
        if (optionKeys.isEmpty) {
          if (answer != 'true' && answer != 'false') {
            error('无选项的判断题 answer 必须是 true 或 false');
            return false;
          }
          return true;
        }
        if (!optionKeys.contains(answer)) {
          error('answer $answer 不在选项中');
          return false;
        }
        return true;
      case 'multiple':
        if (answer is! List || answer.any((e) => e is! String)) {
          error('多选题 answer 必须是选项 key 数组');
          return false;
        }
        final selected = answer.cast<String>().toSet();
        if (selected.length < 2) {
          error('多选题至少需要 2 个正确答案');
          return false;
        }
        final unknown = selected.difference(optionKeys);
        if (unknown.isNotEmpty) {
          error('answer 含未定义的选项：${unknown.join(',')}');
          return false;
        }
        return true;
    }
    return false;
  }
}

bool _isNonEmptyString(Object? value) => value is String && value.trim().isNotEmpty;

/// 校验 manifest 与其引用的题包文件；[loadPack] 负责按 file 路径读取题包 JSON。
PackValidationResult validateManifest(
  Map<String, dynamic> manifest,
  Map<String, Map<String, dynamic>> packsByFile,
  CategoryIndex categories,
) {
  final issues = <PackIssue>[];
  var total = 0;

  if (manifest['schemaVersion'] != kSchemaVersion) {
    issues.add(PackIssue('manifest', 'schemaVersion 必须为 $kSchemaVersion'));
  }

  final rawPacks = manifest['packs'];
  if (rawPacks is! List) {
    issues.add(const PackIssue('manifest', 'packs 必须是数组'));
    return PackValidationResult(issues, 0);
  }

  final seenQuestionIds = <String>{};
  final seenTitles = <String>{};
  final seenPackIds = <String>{};

  for (var i = 0; i < rawPacks.length; i++) {
    final entry = rawPacks[i];
    final location = 'manifest.packs[$i]';
    if (entry is! Map<String, dynamic>) {
      issues.add(PackIssue(location, '条目必须是对象'));
      continue;
    }
    final packId = entry['packId'];
    if (!_isNonEmptyString(packId)) {
      issues.add(PackIssue(location, 'packId 缺失'));
      continue;
    }
    if (!seenPackIds.add(packId as String)) {
      issues.add(PackIssue(location, 'packId 重复：$packId'));
    }
    final file = entry['file'];
    if (!_isNonEmptyString(file)) {
      issues.add(PackIssue(location, 'file 缺失'));
      continue;
    }
    if (entry['version'] is! int || (entry['version'] as int) < 1) {
      issues.add(PackIssue(location, 'version 必须为 >= 1 的整数'));
    }
    if (!kModules.contains(entry['module'])) {
      issues.add(PackIssue(location, 'module 非法：${entry['module']}'));
    }

    final pack = packsByFile[file];
    if (pack == null) {
      issues.add(PackIssue(location, '题包文件不存在：$file'));
      continue;
    }
    if (pack['packId'] != packId) {
      issues.add(PackIssue(location, '题包内 packId 与 manifest 不一致'));
    }
    if (pack['version'] != entry['version']) {
      issues.add(PackIssue(location, '题包内 version 与 manifest 不一致'));
    }
    if (entry['questionCount'] is int &&
        pack['questions'] is List &&
        (pack['questions'] as List).length != entry['questionCount']) {
      issues.add(PackIssue(
        location,
        'questionCount 与题包实际数量不一致：${entry['questionCount']} != ${(pack['questions'] as List).length}',
      ));
    }

    final result = PackValidator(
      categories: categories,
      seenQuestionIds: seenQuestionIds,
      seenTitles: seenTitles,
    ).validate(pack);
    issues.addAll(result.issues);
    total += result.questionCount;
  }

  return PackValidationResult(issues, total);
}

Map<String, dynamic>? decodeJsonObject(String content) {
  try {
    final decoded = jsonDecode(content);
    return decoded is Map<String, dynamic> ? decoded : null;
  } on FormatException {
    return null;
  }
}
