import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/entities/category.dart';
import '../../domain/entities/enums.dart';
import '../../domain/entities/question.dart';
import '../../domain/repositories/question_repository.dart';
import 'core_providers.dart';

final categoriesProvider = FutureProvider<List<Category>>(
  (ref) => ref.watch(questionRepositoryProvider).getCategories(),
);

final categoryChildrenProvider =
    FutureProvider.family<List<Category>, String>(
  (ref, parentId) =>
      ref.watch(questionRepositoryProvider).getChildren(parentId),
);

final questionListProvider =
    FutureProvider.family<List<Question>, QuestionQuery>(
  (ref, query) => ref.watch(questionRepositoryProvider).query(query),
);

final questionCountProvider = FutureProvider.family<int, QuestionQuery>(
  (ref, query) => ref.watch(questionRepositoryProvider).count(query),
);

final categoryCountsProvider = FutureProvider<Map<String, int>>(
  (ref) => ref.watch(questionRepositoryProvider).countByCategory(),
);

final subCategoryCountsProvider = FutureProvider<Map<String, int>>(
  (ref) => ref.watch(questionRepositoryProvider).countBySubCategory(),
);

final importedPacksProvider = FutureProvider<List<ImportedPack>>(
  (ref) => ref.watch(questionRepositoryProvider).importedPacks(),
);

final recommendedQuestionsProvider =
    FutureProvider.family<List<Question>, Module>(
  (ref, module) =>
      ref.watch(questionRepositoryProvider).recommended(module: module),
);

final questionDetailProvider = FutureProvider.family<Question?, String>(
  (ref, id) => ref.watch(questionRepositoryProvider).getQuestion(id),
);
