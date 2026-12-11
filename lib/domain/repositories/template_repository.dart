import '../entities/pm_template.dart';

/// 项目管理模板实例的持久化接口。
abstract interface class TemplateRepository {
  Future<List<SavedTemplate>> list();

  Future<SavedTemplate?> get(int id);

  Future<int> save(SavedTemplate template);

  Future<void> delete(int id);
}
