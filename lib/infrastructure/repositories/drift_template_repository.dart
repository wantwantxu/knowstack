import 'package:drift/drift.dart';

import '../../domain/entities/pm_template.dart';
import '../../domain/repositories/template_repository.dart';
import '../database/app_database.dart';

class DriftTemplateRepository implements TemplateRepository {
  DriftTemplateRepository(this._db);

  final AppDatabase _db;

  @override
  Future<List<SavedTemplate>> list() async {
    final rows = await (_db.select(_db.savedTemplates)
          ..orderBy([(t) => OrderingTerm.desc(t.updatedAt)]))
        .get();
    return rows.map(_fromRow).toList(growable: false);
  }

  @override
  Future<SavedTemplate?> get(int id) async {
    final row = await (_db.select(_db.savedTemplates)
          ..where((t) => t.id.equals(id)))
        .getSingleOrNull();
    return row == null ? null : _fromRow(row);
  }

  @override
  Future<int> save(SavedTemplate template) async {
    final millis = template.updatedAt.millisecondsSinceEpoch;
    if (template.id == 0) {
      return _db.into(_db.savedTemplates).insert(
            SavedTemplatesCompanion.insert(
              templateId: template.templateId,
              title: template.title,
              content: template.content,
              updatedAt: millis,
            ),
          );
    }
    await (_db.update(_db.savedTemplates)
          ..where((t) => t.id.equals(template.id)))
        .write(
      SavedTemplatesCompanion(
        templateId: Value(template.templateId),
        title: Value(template.title),
        content: Value(template.content),
        updatedAt: Value(millis),
      ),
    );
    return template.id;
  }

  @override
  Future<void> delete(int id) async {
    await (_db.delete(_db.savedTemplates)..where((t) => t.id.equals(id))).go();
  }

  SavedTemplate _fromRow(SavedTemplateRow row) => SavedTemplate(
        id: row.id,
        templateId: row.templateId,
        title: row.title,
        content: row.content,
        updatedAt: DateTime.fromMillisecondsSinceEpoch(row.updatedAt),
      );
}
