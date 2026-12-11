import 'package:freezed_annotation/freezed_annotation.dart';

import '../entities/category.dart';
import '../entities/enums.dart';
import '../entities/question.dart';

part 'question_repository.freezed.dart';

enum QuestionSort {
  frequencyDesc,
  difficultyAsc,
  difficultyDesc,
  random,
  defaultOrder,
}

class ImportedPack {
  const ImportedPack({
    required this.packId,
    required this.version,
    required this.questionCount,
    required this.importedAt,
  });

  final String packId;
  final int version;
  final int questionCount;
  final DateTime importedAt;
}

@freezed
abstract class QuestionQuery with _$QuestionQuery {
  const factory QuestionQuery({
    Module? module,
    /// 多选知识模块：命中任一模块即入选。
    Set<Module>? modules,
    String? categoryId,
    String? subCategoryId,

    /// 多选板块：命中任一顶级分类即入选。
    Set<String>? categoryIds,
    /// 多选子板块：命中任一二级分类即入选。
    Set<String>? subCategoryIds,
    /// 难度等级筛选（1-5）。
    Set<int>? difficulties,
    @Default(true) bool includeSubcategories,
    Set<QuestionType>? types,
    List<String>? ids,
    String? search,
    @Default(false) bool onlyDue,
    @Default(false) bool onlyFavorite,
    @Default(false) bool onlyWrong,
    @Default(QuestionSort.defaultOrder) QuestionSort sort,
    int? limit,
    int? offset,
  }) = _QuestionQuery;
}

abstract interface class QuestionRepository {
  Future<List<Category>> getCategories({Module? module});

  Future<List<Category>> getChildren(String parentId);

  Future<Category?> getCategory(String id);

  Future<Question?> getQuestion(String id);

  Future<List<Question>> query(QuestionQuery query);

  Future<int> count(QuestionQuery query);

  /// 一级分类 id -> 题目数量。
  Future<Map<String, int>> countByCategory({Module? module});

  /// 二级分类 id -> 题目数量。
  Future<Map<String, int>> countBySubCategory({Module? module});

  /// 已导入题包及版本，用于题库管理页展示。
  Future<List<ImportedPack>> importedPacks();

  /// 高频题推荐：按 frequency 降序。
  Future<List<Question>> recommended({required Module module, int limit = 10});

  Future<List<Question>> byIds(List<String> ids);
}
