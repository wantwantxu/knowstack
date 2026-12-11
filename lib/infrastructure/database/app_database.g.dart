// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $CategoriesTable extends Categories
    with TableInfo<$CategoriesTable, CategoryRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CategoriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _moduleMeta = const VerificationMeta('module');
  @override
  late final GeneratedColumn<String> module = GeneratedColumn<String>(
    'module',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _parentIdMeta = const VerificationMeta(
    'parentId',
  );
  @override
  late final GeneratedColumn<String> parentId = GeneratedColumn<String>(
    'parent_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sortOrderMeta = const VerificationMeta(
    'sortOrder',
  );
  @override
  late final GeneratedColumn<int> sortOrder = GeneratedColumn<int>(
    'sort_order',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _iconMeta = const VerificationMeta('icon');
  @override
  late final GeneratedColumn<String> icon = GeneratedColumn<String>(
    'icon',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    module,
    parentId,
    sortOrder,
    icon,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'categories';
  @override
  VerificationContext validateIntegrity(
    Insertable<CategoryRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('module')) {
      context.handle(
        _moduleMeta,
        module.isAcceptableOrUnknown(data['module']!, _moduleMeta),
      );
    } else if (isInserting) {
      context.missing(_moduleMeta);
    }
    if (data.containsKey('parent_id')) {
      context.handle(
        _parentIdMeta,
        parentId.isAcceptableOrUnknown(data['parent_id']!, _parentIdMeta),
      );
    }
    if (data.containsKey('sort_order')) {
      context.handle(
        _sortOrderMeta,
        sortOrder.isAcceptableOrUnknown(data['sort_order']!, _sortOrderMeta),
      );
    }
    if (data.containsKey('icon')) {
      context.handle(
        _iconMeta,
        icon.isAcceptableOrUnknown(data['icon']!, _iconMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CategoryRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CategoryRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      module: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}module'],
      )!,
      parentId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}parent_id'],
      ),
      sortOrder: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sort_order'],
      )!,
      icon: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}icon'],
      ),
    );
  }

  @override
  $CategoriesTable createAlias(String alias) {
    return $CategoriesTable(attachedDatabase, alias);
  }
}

class CategoryRow extends DataClass implements Insertable<CategoryRow> {
  final String id;
  final String name;
  final String module;
  final String? parentId;
  final int sortOrder;
  final String? icon;
  const CategoryRow({
    required this.id,
    required this.name,
    required this.module,
    this.parentId,
    required this.sortOrder,
    this.icon,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    map['module'] = Variable<String>(module);
    if (!nullToAbsent || parentId != null) {
      map['parent_id'] = Variable<String>(parentId);
    }
    map['sort_order'] = Variable<int>(sortOrder);
    if (!nullToAbsent || icon != null) {
      map['icon'] = Variable<String>(icon);
    }
    return map;
  }

  CategoriesCompanion toCompanion(bool nullToAbsent) {
    return CategoriesCompanion(
      id: Value(id),
      name: Value(name),
      module: Value(module),
      parentId: parentId == null && nullToAbsent
          ? const Value.absent()
          : Value(parentId),
      sortOrder: Value(sortOrder),
      icon: icon == null && nullToAbsent ? const Value.absent() : Value(icon),
    );
  }

  factory CategoryRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CategoryRow(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      module: serializer.fromJson<String>(json['module']),
      parentId: serializer.fromJson<String?>(json['parentId']),
      sortOrder: serializer.fromJson<int>(json['sortOrder']),
      icon: serializer.fromJson<String?>(json['icon']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'module': serializer.toJson<String>(module),
      'parentId': serializer.toJson<String?>(parentId),
      'sortOrder': serializer.toJson<int>(sortOrder),
      'icon': serializer.toJson<String?>(icon),
    };
  }

  CategoryRow copyWith({
    String? id,
    String? name,
    String? module,
    Value<String?> parentId = const Value.absent(),
    int? sortOrder,
    Value<String?> icon = const Value.absent(),
  }) => CategoryRow(
    id: id ?? this.id,
    name: name ?? this.name,
    module: module ?? this.module,
    parentId: parentId.present ? parentId.value : this.parentId,
    sortOrder: sortOrder ?? this.sortOrder,
    icon: icon.present ? icon.value : this.icon,
  );
  CategoryRow copyWithCompanion(CategoriesCompanion data) {
    return CategoryRow(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      module: data.module.present ? data.module.value : this.module,
      parentId: data.parentId.present ? data.parentId.value : this.parentId,
      sortOrder: data.sortOrder.present ? data.sortOrder.value : this.sortOrder,
      icon: data.icon.present ? data.icon.value : this.icon,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CategoryRow(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('module: $module, ')
          ..write('parentId: $parentId, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('icon: $icon')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, name, module, parentId, sortOrder, icon);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CategoryRow &&
          other.id == this.id &&
          other.name == this.name &&
          other.module == this.module &&
          other.parentId == this.parentId &&
          other.sortOrder == this.sortOrder &&
          other.icon == this.icon);
}

class CategoriesCompanion extends UpdateCompanion<CategoryRow> {
  final Value<String> id;
  final Value<String> name;
  final Value<String> module;
  final Value<String?> parentId;
  final Value<int> sortOrder;
  final Value<String?> icon;
  final Value<int> rowid;
  const CategoriesCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.module = const Value.absent(),
    this.parentId = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.icon = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CategoriesCompanion.insert({
    required String id,
    required String name,
    required String module,
    this.parentId = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.icon = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       name = Value(name),
       module = Value(module);
  static Insertable<CategoryRow> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<String>? module,
    Expression<String>? parentId,
    Expression<int>? sortOrder,
    Expression<String>? icon,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (module != null) 'module': module,
      if (parentId != null) 'parent_id': parentId,
      if (sortOrder != null) 'sort_order': sortOrder,
      if (icon != null) 'icon': icon,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CategoriesCompanion copyWith({
    Value<String>? id,
    Value<String>? name,
    Value<String>? module,
    Value<String?>? parentId,
    Value<int>? sortOrder,
    Value<String?>? icon,
    Value<int>? rowid,
  }) {
    return CategoriesCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      module: module ?? this.module,
      parentId: parentId ?? this.parentId,
      sortOrder: sortOrder ?? this.sortOrder,
      icon: icon ?? this.icon,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (module.present) {
      map['module'] = Variable<String>(module.value);
    }
    if (parentId.present) {
      map['parent_id'] = Variable<String>(parentId.value);
    }
    if (sortOrder.present) {
      map['sort_order'] = Variable<int>(sortOrder.value);
    }
    if (icon.present) {
      map['icon'] = Variable<String>(icon.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CategoriesCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('module: $module, ')
          ..write('parentId: $parentId, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('icon: $icon, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $QuestionsTable extends Questions
    with TableInfo<$QuestionsTable, QuestionRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $QuestionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _categoryIdMeta = const VerificationMeta(
    'categoryId',
  );
  @override
  late final GeneratedColumn<String> categoryId = GeneratedColumn<String>(
    'category_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _subCategoryIdMeta = const VerificationMeta(
    'subCategoryId',
  );
  @override
  late final GeneratedColumn<String> subCategoryId = GeneratedColumn<String>(
    'sub_category_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _knowledgePointMeta = const VerificationMeta(
    'knowledgePoint',
  );
  @override
  late final GeneratedColumn<String> knowledgePoint = GeneratedColumn<String>(
    'knowledge_point',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _questionTypeMeta = const VerificationMeta(
    'questionType',
  );
  @override
  late final GeneratedColumn<String> questionType = GeneratedColumn<String>(
    'question_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _difficultyMeta = const VerificationMeta(
    'difficulty',
  );
  @override
  late final GeneratedColumn<int> difficulty = GeneratedColumn<int>(
    'difficulty',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(3),
  );
  static const VerificationMeta _frequencyMeta = const VerificationMeta(
    'frequency',
  );
  @override
  late final GeneratedColumn<int> frequency = GeneratedColumn<int>(
    'frequency',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(3),
  );
  static const VerificationMeta _tagsJsonMeta = const VerificationMeta(
    'tagsJson',
  );
  @override
  late final GeneratedColumn<String> tagsJson = GeneratedColumn<String>(
    'tags_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('[]'),
  );
  static const VerificationMeta _questionMeta = const VerificationMeta(
    'question',
  );
  @override
  late final GeneratedColumn<String> question = GeneratedColumn<String>(
    'question',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _optionsJsonMeta = const VerificationMeta(
    'optionsJson',
  );
  @override
  late final GeneratedColumn<String> optionsJson = GeneratedColumn<String>(
    'options_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('[]'),
  );
  static const VerificationMeta _answerTextMeta = const VerificationMeta(
    'answerText',
  );
  @override
  late final GeneratedColumn<String> answerText = GeneratedColumn<String>(
    'answer_text',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _answerKeysJsonMeta = const VerificationMeta(
    'answerKeysJson',
  );
  @override
  late final GeneratedColumn<String> answerKeysJson = GeneratedColumn<String>(
    'answer_keys_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('[]'),
  );
  static const VerificationMeta _analysisMeta = const VerificationMeta(
    'analysis',
  );
  @override
  late final GeneratedColumn<String> analysis = GeneratedColumn<String>(
    'analysis',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _keyPointsJsonMeta = const VerificationMeta(
    'keyPointsJson',
  );
  @override
  late final GeneratedColumn<String> keyPointsJson = GeneratedColumn<String>(
    'key_points_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('[]'),
  );
  static const VerificationMeta _mnemonicMeta = const VerificationMeta(
    'mnemonic',
  );
  @override
  late final GeneratedColumn<String> mnemonic = GeneratedColumn<String>(
    'mnemonic',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _interviewAnswerMeta = const VerificationMeta(
    'interviewAnswer',
  );
  @override
  late final GeneratedColumn<String> interviewAnswer = GeneratedColumn<String>(
    'interview_answer',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _codeMeta = const VerificationMeta('code');
  @override
  late final GeneratedColumn<String> code = GeneratedColumn<String>(
    'code',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _scenarioBackgroundMeta =
      const VerificationMeta('scenarioBackground');
  @override
  late final GeneratedColumn<String> scenarioBackground =
      GeneratedColumn<String>(
        'scenario_background',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _recommendedSolutionMeta =
      const VerificationMeta('recommendedSolution');
  @override
  late final GeneratedColumn<String> recommendedSolution =
      GeneratedColumn<String>(
        'recommended_solution',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _theoryReferenceMeta = const VerificationMeta(
    'theoryReference',
  );
  @override
  late final GeneratedColumn<String> theoryReference = GeneratedColumn<String>(
    'theory_reference',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _relatedQuestionsJsonMeta =
      const VerificationMeta('relatedQuestionsJson');
  @override
  late final GeneratedColumn<String> relatedQuestionsJson =
      GeneratedColumn<String>(
        'related_questions_json',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant('[]'),
      );
  static const VerificationMeta _sourceNameMeta = const VerificationMeta(
    'sourceName',
  );
  @override
  late final GeneratedColumn<String> sourceName = GeneratedColumn<String>(
    'source_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sourceUrlMeta = const VerificationMeta(
    'sourceUrl',
  );
  @override
  late final GeneratedColumn<String> sourceUrl = GeneratedColumn<String>(
    'source_url',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sourceTypeMeta = const VerificationMeta(
    'sourceType',
  );
  @override
  late final GeneratedColumn<String> sourceType = GeneratedColumn<String>(
    'source_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _applicableVersionMeta = const VerificationMeta(
    'applicableVersion',
  );
  @override
  late final GeneratedColumn<String> applicableVersion =
      GeneratedColumn<String>(
        'applicable_version',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _sourceDateMeta = const VerificationMeta(
    'sourceDate',
  );
  @override
  late final GeneratedColumn<String> sourceDate = GeneratedColumn<String>(
    'source_date',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _verifiedAtMeta = const VerificationMeta(
    'verifiedAt',
  );
  @override
  late final GeneratedColumn<String> verifiedAt = GeneratedColumn<String>(
    'verified_at',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _reviewStatusMeta = const VerificationMeta(
    'reviewStatus',
  );
  @override
  late final GeneratedColumn<String> reviewStatus = GeneratedColumn<String>(
    'review_status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _projectTypeMeta = const VerificationMeta(
    'projectType',
  );
  @override
  late final GeneratedColumn<String> projectType = GeneratedColumn<String>(
    'project_type',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _projectScaleMeta = const VerificationMeta(
    'projectScale',
  );
  @override
  late final GeneratedColumn<String> projectScale = GeneratedColumn<String>(
    'project_scale',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _projectStageMeta = const VerificationMeta(
    'projectStage',
  );
  @override
  late final GeneratedColumn<String> projectStage = GeneratedColumn<String>(
    'project_stage',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _constraintsMeta = const VerificationMeta(
    'constraints',
  );
  @override
  late final GeneratedColumn<String> constraints = GeneratedColumn<String>(
    'constraints',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _projectRolesMeta = const VerificationMeta(
    'projectRoles',
  );
  @override
  late final GeneratedColumn<String> projectRoles = GeneratedColumn<String>(
    'project_roles',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _expectedActionsMeta = const VerificationMeta(
    'expectedActions',
  );
  @override
  late final GeneratedColumn<String> expectedActions = GeneratedColumn<String>(
    'expected_actions',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _managementDomainMeta = const VerificationMeta(
    'managementDomain',
  );
  @override
  late final GeneratedColumn<String> managementDomain = GeneratedColumn<String>(
    'management_domain',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _riskAnalysisMeta = const VerificationMeta(
    'riskAnalysis',
  );
  @override
  late final GeneratedColumn<String> riskAnalysis = GeneratedColumn<String>(
    'risk_analysis',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _practicalTipsMeta = const VerificationMeta(
    'practicalTips',
  );
  @override
  late final GeneratedColumn<String> practicalTips = GeneratedColumn<String>(
    'practical_tips',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _packIdMeta = const VerificationMeta('packId');
  @override
  late final GeneratedColumn<String> packId = GeneratedColumn<String>(
    'pack_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    title,
    categoryId,
    subCategoryId,
    knowledgePoint,
    questionType,
    difficulty,
    frequency,
    tagsJson,
    question,
    optionsJson,
    answerText,
    answerKeysJson,
    analysis,
    keyPointsJson,
    mnemonic,
    interviewAnswer,
    code,
    scenarioBackground,
    recommendedSolution,
    theoryReference,
    relatedQuestionsJson,
    sourceName,
    sourceUrl,
    sourceType,
    applicableVersion,
    sourceDate,
    verifiedAt,
    reviewStatus,
    projectType,
    projectScale,
    projectStage,
    constraints,
    projectRoles,
    expectedActions,
    managementDomain,
    riskAnalysis,
    practicalTips,
    packId,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'questions';
  @override
  VerificationContext validateIntegrity(
    Insertable<QuestionRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('category_id')) {
      context.handle(
        _categoryIdMeta,
        categoryId.isAcceptableOrUnknown(data['category_id']!, _categoryIdMeta),
      );
    } else if (isInserting) {
      context.missing(_categoryIdMeta);
    }
    if (data.containsKey('sub_category_id')) {
      context.handle(
        _subCategoryIdMeta,
        subCategoryId.isAcceptableOrUnknown(
          data['sub_category_id']!,
          _subCategoryIdMeta,
        ),
      );
    }
    if (data.containsKey('knowledge_point')) {
      context.handle(
        _knowledgePointMeta,
        knowledgePoint.isAcceptableOrUnknown(
          data['knowledge_point']!,
          _knowledgePointMeta,
        ),
      );
    }
    if (data.containsKey('question_type')) {
      context.handle(
        _questionTypeMeta,
        questionType.isAcceptableOrUnknown(
          data['question_type']!,
          _questionTypeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_questionTypeMeta);
    }
    if (data.containsKey('difficulty')) {
      context.handle(
        _difficultyMeta,
        difficulty.isAcceptableOrUnknown(data['difficulty']!, _difficultyMeta),
      );
    }
    if (data.containsKey('frequency')) {
      context.handle(
        _frequencyMeta,
        frequency.isAcceptableOrUnknown(data['frequency']!, _frequencyMeta),
      );
    }
    if (data.containsKey('tags_json')) {
      context.handle(
        _tagsJsonMeta,
        tagsJson.isAcceptableOrUnknown(data['tags_json']!, _tagsJsonMeta),
      );
    }
    if (data.containsKey('question')) {
      context.handle(
        _questionMeta,
        question.isAcceptableOrUnknown(data['question']!, _questionMeta),
      );
    } else if (isInserting) {
      context.missing(_questionMeta);
    }
    if (data.containsKey('options_json')) {
      context.handle(
        _optionsJsonMeta,
        optionsJson.isAcceptableOrUnknown(
          data['options_json']!,
          _optionsJsonMeta,
        ),
      );
    }
    if (data.containsKey('answer_text')) {
      context.handle(
        _answerTextMeta,
        answerText.isAcceptableOrUnknown(data['answer_text']!, _answerTextMeta),
      );
    }
    if (data.containsKey('answer_keys_json')) {
      context.handle(
        _answerKeysJsonMeta,
        answerKeysJson.isAcceptableOrUnknown(
          data['answer_keys_json']!,
          _answerKeysJsonMeta,
        ),
      );
    }
    if (data.containsKey('analysis')) {
      context.handle(
        _analysisMeta,
        analysis.isAcceptableOrUnknown(data['analysis']!, _analysisMeta),
      );
    }
    if (data.containsKey('key_points_json')) {
      context.handle(
        _keyPointsJsonMeta,
        keyPointsJson.isAcceptableOrUnknown(
          data['key_points_json']!,
          _keyPointsJsonMeta,
        ),
      );
    }
    if (data.containsKey('mnemonic')) {
      context.handle(
        _mnemonicMeta,
        mnemonic.isAcceptableOrUnknown(data['mnemonic']!, _mnemonicMeta),
      );
    }
    if (data.containsKey('interview_answer')) {
      context.handle(
        _interviewAnswerMeta,
        interviewAnswer.isAcceptableOrUnknown(
          data['interview_answer']!,
          _interviewAnswerMeta,
        ),
      );
    }
    if (data.containsKey('code')) {
      context.handle(
        _codeMeta,
        code.isAcceptableOrUnknown(data['code']!, _codeMeta),
      );
    }
    if (data.containsKey('scenario_background')) {
      context.handle(
        _scenarioBackgroundMeta,
        scenarioBackground.isAcceptableOrUnknown(
          data['scenario_background']!,
          _scenarioBackgroundMeta,
        ),
      );
    }
    if (data.containsKey('recommended_solution')) {
      context.handle(
        _recommendedSolutionMeta,
        recommendedSolution.isAcceptableOrUnknown(
          data['recommended_solution']!,
          _recommendedSolutionMeta,
        ),
      );
    }
    if (data.containsKey('theory_reference')) {
      context.handle(
        _theoryReferenceMeta,
        theoryReference.isAcceptableOrUnknown(
          data['theory_reference']!,
          _theoryReferenceMeta,
        ),
      );
    }
    if (data.containsKey('related_questions_json')) {
      context.handle(
        _relatedQuestionsJsonMeta,
        relatedQuestionsJson.isAcceptableOrUnknown(
          data['related_questions_json']!,
          _relatedQuestionsJsonMeta,
        ),
      );
    }
    if (data.containsKey('source_name')) {
      context.handle(
        _sourceNameMeta,
        sourceName.isAcceptableOrUnknown(data['source_name']!, _sourceNameMeta),
      );
    } else if (isInserting) {
      context.missing(_sourceNameMeta);
    }
    if (data.containsKey('source_url')) {
      context.handle(
        _sourceUrlMeta,
        sourceUrl.isAcceptableOrUnknown(data['source_url']!, _sourceUrlMeta),
      );
    }
    if (data.containsKey('source_type')) {
      context.handle(
        _sourceTypeMeta,
        sourceType.isAcceptableOrUnknown(data['source_type']!, _sourceTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_sourceTypeMeta);
    }
    if (data.containsKey('applicable_version')) {
      context.handle(
        _applicableVersionMeta,
        applicableVersion.isAcceptableOrUnknown(
          data['applicable_version']!,
          _applicableVersionMeta,
        ),
      );
    }
    if (data.containsKey('source_date')) {
      context.handle(
        _sourceDateMeta,
        sourceDate.isAcceptableOrUnknown(data['source_date']!, _sourceDateMeta),
      );
    }
    if (data.containsKey('verified_at')) {
      context.handle(
        _verifiedAtMeta,
        verifiedAt.isAcceptableOrUnknown(data['verified_at']!, _verifiedAtMeta),
      );
    }
    if (data.containsKey('review_status')) {
      context.handle(
        _reviewStatusMeta,
        reviewStatus.isAcceptableOrUnknown(
          data['review_status']!,
          _reviewStatusMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_reviewStatusMeta);
    }
    if (data.containsKey('project_type')) {
      context.handle(
        _projectTypeMeta,
        projectType.isAcceptableOrUnknown(
          data['project_type']!,
          _projectTypeMeta,
        ),
      );
    }
    if (data.containsKey('project_scale')) {
      context.handle(
        _projectScaleMeta,
        projectScale.isAcceptableOrUnknown(
          data['project_scale']!,
          _projectScaleMeta,
        ),
      );
    }
    if (data.containsKey('project_stage')) {
      context.handle(
        _projectStageMeta,
        projectStage.isAcceptableOrUnknown(
          data['project_stage']!,
          _projectStageMeta,
        ),
      );
    }
    if (data.containsKey('constraints')) {
      context.handle(
        _constraintsMeta,
        constraints.isAcceptableOrUnknown(
          data['constraints']!,
          _constraintsMeta,
        ),
      );
    }
    if (data.containsKey('project_roles')) {
      context.handle(
        _projectRolesMeta,
        projectRoles.isAcceptableOrUnknown(
          data['project_roles']!,
          _projectRolesMeta,
        ),
      );
    }
    if (data.containsKey('expected_actions')) {
      context.handle(
        _expectedActionsMeta,
        expectedActions.isAcceptableOrUnknown(
          data['expected_actions']!,
          _expectedActionsMeta,
        ),
      );
    }
    if (data.containsKey('management_domain')) {
      context.handle(
        _managementDomainMeta,
        managementDomain.isAcceptableOrUnknown(
          data['management_domain']!,
          _managementDomainMeta,
        ),
      );
    }
    if (data.containsKey('risk_analysis')) {
      context.handle(
        _riskAnalysisMeta,
        riskAnalysis.isAcceptableOrUnknown(
          data['risk_analysis']!,
          _riskAnalysisMeta,
        ),
      );
    }
    if (data.containsKey('practical_tips')) {
      context.handle(
        _practicalTipsMeta,
        practicalTips.isAcceptableOrUnknown(
          data['practical_tips']!,
          _practicalTipsMeta,
        ),
      );
    }
    if (data.containsKey('pack_id')) {
      context.handle(
        _packIdMeta,
        packId.isAcceptableOrUnknown(data['pack_id']!, _packIdMeta),
      );
    } else if (isInserting) {
      context.missing(_packIdMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  QuestionRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return QuestionRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      categoryId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}category_id'],
      )!,
      subCategoryId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sub_category_id'],
      ),
      knowledgePoint: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}knowledge_point'],
      ),
      questionType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}question_type'],
      )!,
      difficulty: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}difficulty'],
      )!,
      frequency: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}frequency'],
      )!,
      tagsJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tags_json'],
      )!,
      question: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}question'],
      )!,
      optionsJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}options_json'],
      )!,
      answerText: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}answer_text'],
      ),
      answerKeysJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}answer_keys_json'],
      )!,
      analysis: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}analysis'],
      ),
      keyPointsJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}key_points_json'],
      )!,
      mnemonic: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}mnemonic'],
      ),
      interviewAnswer: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}interview_answer'],
      ),
      code: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}code'],
      ),
      scenarioBackground: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}scenario_background'],
      ),
      recommendedSolution: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}recommended_solution'],
      ),
      theoryReference: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}theory_reference'],
      ),
      relatedQuestionsJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}related_questions_json'],
      )!,
      sourceName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source_name'],
      )!,
      sourceUrl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source_url'],
      ),
      sourceType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source_type'],
      )!,
      applicableVersion: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}applicable_version'],
      ),
      sourceDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source_date'],
      ),
      verifiedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}verified_at'],
      ),
      reviewStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}review_status'],
      )!,
      projectType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}project_type'],
      ),
      projectScale: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}project_scale'],
      ),
      projectStage: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}project_stage'],
      ),
      constraints: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}constraints'],
      ),
      projectRoles: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}project_roles'],
      ),
      expectedActions: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}expected_actions'],
      ),
      managementDomain: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}management_domain'],
      ),
      riskAnalysis: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}risk_analysis'],
      ),
      practicalTips: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}practical_tips'],
      ),
      packId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}pack_id'],
      )!,
    );
  }

  @override
  $QuestionsTable createAlias(String alias) {
    return $QuestionsTable(attachedDatabase, alias);
  }
}

class QuestionRow extends DataClass implements Insertable<QuestionRow> {
  final String id;
  final String title;
  final String categoryId;
  final String? subCategoryId;
  final String? knowledgePoint;
  final String questionType;
  final int difficulty;
  final int frequency;
  final String tagsJson;
  final String question;
  final String optionsJson;
  final String? answerText;
  final String answerKeysJson;
  final String? analysis;
  final String keyPointsJson;
  final String? mnemonic;
  final String? interviewAnswer;
  final String? code;
  final String? scenarioBackground;
  final String? recommendedSolution;
  final String? theoryReference;
  final String relatedQuestionsJson;
  final String sourceName;
  final String? sourceUrl;
  final String sourceType;
  final String? applicableVersion;
  final String? sourceDate;
  final String? verifiedAt;
  final String reviewStatus;
  final String? projectType;
  final String? projectScale;
  final String? projectStage;
  final String? constraints;
  final String? projectRoles;
  final String? expectedActions;
  final String? managementDomain;
  final String? riskAnalysis;
  final String? practicalTips;
  final String packId;
  const QuestionRow({
    required this.id,
    required this.title,
    required this.categoryId,
    this.subCategoryId,
    this.knowledgePoint,
    required this.questionType,
    required this.difficulty,
    required this.frequency,
    required this.tagsJson,
    required this.question,
    required this.optionsJson,
    this.answerText,
    required this.answerKeysJson,
    this.analysis,
    required this.keyPointsJson,
    this.mnemonic,
    this.interviewAnswer,
    this.code,
    this.scenarioBackground,
    this.recommendedSolution,
    this.theoryReference,
    required this.relatedQuestionsJson,
    required this.sourceName,
    this.sourceUrl,
    required this.sourceType,
    this.applicableVersion,
    this.sourceDate,
    this.verifiedAt,
    required this.reviewStatus,
    this.projectType,
    this.projectScale,
    this.projectStage,
    this.constraints,
    this.projectRoles,
    this.expectedActions,
    this.managementDomain,
    this.riskAnalysis,
    this.practicalTips,
    required this.packId,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['title'] = Variable<String>(title);
    map['category_id'] = Variable<String>(categoryId);
    if (!nullToAbsent || subCategoryId != null) {
      map['sub_category_id'] = Variable<String>(subCategoryId);
    }
    if (!nullToAbsent || knowledgePoint != null) {
      map['knowledge_point'] = Variable<String>(knowledgePoint);
    }
    map['question_type'] = Variable<String>(questionType);
    map['difficulty'] = Variable<int>(difficulty);
    map['frequency'] = Variable<int>(frequency);
    map['tags_json'] = Variable<String>(tagsJson);
    map['question'] = Variable<String>(question);
    map['options_json'] = Variable<String>(optionsJson);
    if (!nullToAbsent || answerText != null) {
      map['answer_text'] = Variable<String>(answerText);
    }
    map['answer_keys_json'] = Variable<String>(answerKeysJson);
    if (!nullToAbsent || analysis != null) {
      map['analysis'] = Variable<String>(analysis);
    }
    map['key_points_json'] = Variable<String>(keyPointsJson);
    if (!nullToAbsent || mnemonic != null) {
      map['mnemonic'] = Variable<String>(mnemonic);
    }
    if (!nullToAbsent || interviewAnswer != null) {
      map['interview_answer'] = Variable<String>(interviewAnswer);
    }
    if (!nullToAbsent || code != null) {
      map['code'] = Variable<String>(code);
    }
    if (!nullToAbsent || scenarioBackground != null) {
      map['scenario_background'] = Variable<String>(scenarioBackground);
    }
    if (!nullToAbsent || recommendedSolution != null) {
      map['recommended_solution'] = Variable<String>(recommendedSolution);
    }
    if (!nullToAbsent || theoryReference != null) {
      map['theory_reference'] = Variable<String>(theoryReference);
    }
    map['related_questions_json'] = Variable<String>(relatedQuestionsJson);
    map['source_name'] = Variable<String>(sourceName);
    if (!nullToAbsent || sourceUrl != null) {
      map['source_url'] = Variable<String>(sourceUrl);
    }
    map['source_type'] = Variable<String>(sourceType);
    if (!nullToAbsent || applicableVersion != null) {
      map['applicable_version'] = Variable<String>(applicableVersion);
    }
    if (!nullToAbsent || sourceDate != null) {
      map['source_date'] = Variable<String>(sourceDate);
    }
    if (!nullToAbsent || verifiedAt != null) {
      map['verified_at'] = Variable<String>(verifiedAt);
    }
    map['review_status'] = Variable<String>(reviewStatus);
    if (!nullToAbsent || projectType != null) {
      map['project_type'] = Variable<String>(projectType);
    }
    if (!nullToAbsent || projectScale != null) {
      map['project_scale'] = Variable<String>(projectScale);
    }
    if (!nullToAbsent || projectStage != null) {
      map['project_stage'] = Variable<String>(projectStage);
    }
    if (!nullToAbsent || constraints != null) {
      map['constraints'] = Variable<String>(constraints);
    }
    if (!nullToAbsent || projectRoles != null) {
      map['project_roles'] = Variable<String>(projectRoles);
    }
    if (!nullToAbsent || expectedActions != null) {
      map['expected_actions'] = Variable<String>(expectedActions);
    }
    if (!nullToAbsent || managementDomain != null) {
      map['management_domain'] = Variable<String>(managementDomain);
    }
    if (!nullToAbsent || riskAnalysis != null) {
      map['risk_analysis'] = Variable<String>(riskAnalysis);
    }
    if (!nullToAbsent || practicalTips != null) {
      map['practical_tips'] = Variable<String>(practicalTips);
    }
    map['pack_id'] = Variable<String>(packId);
    return map;
  }

  QuestionsCompanion toCompanion(bool nullToAbsent) {
    return QuestionsCompanion(
      id: Value(id),
      title: Value(title),
      categoryId: Value(categoryId),
      subCategoryId: subCategoryId == null && nullToAbsent
          ? const Value.absent()
          : Value(subCategoryId),
      knowledgePoint: knowledgePoint == null && nullToAbsent
          ? const Value.absent()
          : Value(knowledgePoint),
      questionType: Value(questionType),
      difficulty: Value(difficulty),
      frequency: Value(frequency),
      tagsJson: Value(tagsJson),
      question: Value(question),
      optionsJson: Value(optionsJson),
      answerText: answerText == null && nullToAbsent
          ? const Value.absent()
          : Value(answerText),
      answerKeysJson: Value(answerKeysJson),
      analysis: analysis == null && nullToAbsent
          ? const Value.absent()
          : Value(analysis),
      keyPointsJson: Value(keyPointsJson),
      mnemonic: mnemonic == null && nullToAbsent
          ? const Value.absent()
          : Value(mnemonic),
      interviewAnswer: interviewAnswer == null && nullToAbsent
          ? const Value.absent()
          : Value(interviewAnswer),
      code: code == null && nullToAbsent ? const Value.absent() : Value(code),
      scenarioBackground: scenarioBackground == null && nullToAbsent
          ? const Value.absent()
          : Value(scenarioBackground),
      recommendedSolution: recommendedSolution == null && nullToAbsent
          ? const Value.absent()
          : Value(recommendedSolution),
      theoryReference: theoryReference == null && nullToAbsent
          ? const Value.absent()
          : Value(theoryReference),
      relatedQuestionsJson: Value(relatedQuestionsJson),
      sourceName: Value(sourceName),
      sourceUrl: sourceUrl == null && nullToAbsent
          ? const Value.absent()
          : Value(sourceUrl),
      sourceType: Value(sourceType),
      applicableVersion: applicableVersion == null && nullToAbsent
          ? const Value.absent()
          : Value(applicableVersion),
      sourceDate: sourceDate == null && nullToAbsent
          ? const Value.absent()
          : Value(sourceDate),
      verifiedAt: verifiedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(verifiedAt),
      reviewStatus: Value(reviewStatus),
      projectType: projectType == null && nullToAbsent
          ? const Value.absent()
          : Value(projectType),
      projectScale: projectScale == null && nullToAbsent
          ? const Value.absent()
          : Value(projectScale),
      projectStage: projectStage == null && nullToAbsent
          ? const Value.absent()
          : Value(projectStage),
      constraints: constraints == null && nullToAbsent
          ? const Value.absent()
          : Value(constraints),
      projectRoles: projectRoles == null && nullToAbsent
          ? const Value.absent()
          : Value(projectRoles),
      expectedActions: expectedActions == null && nullToAbsent
          ? const Value.absent()
          : Value(expectedActions),
      managementDomain: managementDomain == null && nullToAbsent
          ? const Value.absent()
          : Value(managementDomain),
      riskAnalysis: riskAnalysis == null && nullToAbsent
          ? const Value.absent()
          : Value(riskAnalysis),
      practicalTips: practicalTips == null && nullToAbsent
          ? const Value.absent()
          : Value(practicalTips),
      packId: Value(packId),
    );
  }

  factory QuestionRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return QuestionRow(
      id: serializer.fromJson<String>(json['id']),
      title: serializer.fromJson<String>(json['title']),
      categoryId: serializer.fromJson<String>(json['categoryId']),
      subCategoryId: serializer.fromJson<String?>(json['subCategoryId']),
      knowledgePoint: serializer.fromJson<String?>(json['knowledgePoint']),
      questionType: serializer.fromJson<String>(json['questionType']),
      difficulty: serializer.fromJson<int>(json['difficulty']),
      frequency: serializer.fromJson<int>(json['frequency']),
      tagsJson: serializer.fromJson<String>(json['tagsJson']),
      question: serializer.fromJson<String>(json['question']),
      optionsJson: serializer.fromJson<String>(json['optionsJson']),
      answerText: serializer.fromJson<String?>(json['answerText']),
      answerKeysJson: serializer.fromJson<String>(json['answerKeysJson']),
      analysis: serializer.fromJson<String?>(json['analysis']),
      keyPointsJson: serializer.fromJson<String>(json['keyPointsJson']),
      mnemonic: serializer.fromJson<String?>(json['mnemonic']),
      interviewAnswer: serializer.fromJson<String?>(json['interviewAnswer']),
      code: serializer.fromJson<String?>(json['code']),
      scenarioBackground: serializer.fromJson<String?>(
        json['scenarioBackground'],
      ),
      recommendedSolution: serializer.fromJson<String?>(
        json['recommendedSolution'],
      ),
      theoryReference: serializer.fromJson<String?>(json['theoryReference']),
      relatedQuestionsJson: serializer.fromJson<String>(
        json['relatedQuestionsJson'],
      ),
      sourceName: serializer.fromJson<String>(json['sourceName']),
      sourceUrl: serializer.fromJson<String?>(json['sourceUrl']),
      sourceType: serializer.fromJson<String>(json['sourceType']),
      applicableVersion: serializer.fromJson<String?>(
        json['applicableVersion'],
      ),
      sourceDate: serializer.fromJson<String?>(json['sourceDate']),
      verifiedAt: serializer.fromJson<String?>(json['verifiedAt']),
      reviewStatus: serializer.fromJson<String>(json['reviewStatus']),
      projectType: serializer.fromJson<String?>(json['projectType']),
      projectScale: serializer.fromJson<String?>(json['projectScale']),
      projectStage: serializer.fromJson<String?>(json['projectStage']),
      constraints: serializer.fromJson<String?>(json['constraints']),
      projectRoles: serializer.fromJson<String?>(json['projectRoles']),
      expectedActions: serializer.fromJson<String?>(json['expectedActions']),
      managementDomain: serializer.fromJson<String?>(json['managementDomain']),
      riskAnalysis: serializer.fromJson<String?>(json['riskAnalysis']),
      practicalTips: serializer.fromJson<String?>(json['practicalTips']),
      packId: serializer.fromJson<String>(json['packId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'title': serializer.toJson<String>(title),
      'categoryId': serializer.toJson<String>(categoryId),
      'subCategoryId': serializer.toJson<String?>(subCategoryId),
      'knowledgePoint': serializer.toJson<String?>(knowledgePoint),
      'questionType': serializer.toJson<String>(questionType),
      'difficulty': serializer.toJson<int>(difficulty),
      'frequency': serializer.toJson<int>(frequency),
      'tagsJson': serializer.toJson<String>(tagsJson),
      'question': serializer.toJson<String>(question),
      'optionsJson': serializer.toJson<String>(optionsJson),
      'answerText': serializer.toJson<String?>(answerText),
      'answerKeysJson': serializer.toJson<String>(answerKeysJson),
      'analysis': serializer.toJson<String?>(analysis),
      'keyPointsJson': serializer.toJson<String>(keyPointsJson),
      'mnemonic': serializer.toJson<String?>(mnemonic),
      'interviewAnswer': serializer.toJson<String?>(interviewAnswer),
      'code': serializer.toJson<String?>(code),
      'scenarioBackground': serializer.toJson<String?>(scenarioBackground),
      'recommendedSolution': serializer.toJson<String?>(recommendedSolution),
      'theoryReference': serializer.toJson<String?>(theoryReference),
      'relatedQuestionsJson': serializer.toJson<String>(relatedQuestionsJson),
      'sourceName': serializer.toJson<String>(sourceName),
      'sourceUrl': serializer.toJson<String?>(sourceUrl),
      'sourceType': serializer.toJson<String>(sourceType),
      'applicableVersion': serializer.toJson<String?>(applicableVersion),
      'sourceDate': serializer.toJson<String?>(sourceDate),
      'verifiedAt': serializer.toJson<String?>(verifiedAt),
      'reviewStatus': serializer.toJson<String>(reviewStatus),
      'projectType': serializer.toJson<String?>(projectType),
      'projectScale': serializer.toJson<String?>(projectScale),
      'projectStage': serializer.toJson<String?>(projectStage),
      'constraints': serializer.toJson<String?>(constraints),
      'projectRoles': serializer.toJson<String?>(projectRoles),
      'expectedActions': serializer.toJson<String?>(expectedActions),
      'managementDomain': serializer.toJson<String?>(managementDomain),
      'riskAnalysis': serializer.toJson<String?>(riskAnalysis),
      'practicalTips': serializer.toJson<String?>(practicalTips),
      'packId': serializer.toJson<String>(packId),
    };
  }

  QuestionRow copyWith({
    String? id,
    String? title,
    String? categoryId,
    Value<String?> subCategoryId = const Value.absent(),
    Value<String?> knowledgePoint = const Value.absent(),
    String? questionType,
    int? difficulty,
    int? frequency,
    String? tagsJson,
    String? question,
    String? optionsJson,
    Value<String?> answerText = const Value.absent(),
    String? answerKeysJson,
    Value<String?> analysis = const Value.absent(),
    String? keyPointsJson,
    Value<String?> mnemonic = const Value.absent(),
    Value<String?> interviewAnswer = const Value.absent(),
    Value<String?> code = const Value.absent(),
    Value<String?> scenarioBackground = const Value.absent(),
    Value<String?> recommendedSolution = const Value.absent(),
    Value<String?> theoryReference = const Value.absent(),
    String? relatedQuestionsJson,
    String? sourceName,
    Value<String?> sourceUrl = const Value.absent(),
    String? sourceType,
    Value<String?> applicableVersion = const Value.absent(),
    Value<String?> sourceDate = const Value.absent(),
    Value<String?> verifiedAt = const Value.absent(),
    String? reviewStatus,
    Value<String?> projectType = const Value.absent(),
    Value<String?> projectScale = const Value.absent(),
    Value<String?> projectStage = const Value.absent(),
    Value<String?> constraints = const Value.absent(),
    Value<String?> projectRoles = const Value.absent(),
    Value<String?> expectedActions = const Value.absent(),
    Value<String?> managementDomain = const Value.absent(),
    Value<String?> riskAnalysis = const Value.absent(),
    Value<String?> practicalTips = const Value.absent(),
    String? packId,
  }) => QuestionRow(
    id: id ?? this.id,
    title: title ?? this.title,
    categoryId: categoryId ?? this.categoryId,
    subCategoryId: subCategoryId.present
        ? subCategoryId.value
        : this.subCategoryId,
    knowledgePoint: knowledgePoint.present
        ? knowledgePoint.value
        : this.knowledgePoint,
    questionType: questionType ?? this.questionType,
    difficulty: difficulty ?? this.difficulty,
    frequency: frequency ?? this.frequency,
    tagsJson: tagsJson ?? this.tagsJson,
    question: question ?? this.question,
    optionsJson: optionsJson ?? this.optionsJson,
    answerText: answerText.present ? answerText.value : this.answerText,
    answerKeysJson: answerKeysJson ?? this.answerKeysJson,
    analysis: analysis.present ? analysis.value : this.analysis,
    keyPointsJson: keyPointsJson ?? this.keyPointsJson,
    mnemonic: mnemonic.present ? mnemonic.value : this.mnemonic,
    interviewAnswer: interviewAnswer.present
        ? interviewAnswer.value
        : this.interviewAnswer,
    code: code.present ? code.value : this.code,
    scenarioBackground: scenarioBackground.present
        ? scenarioBackground.value
        : this.scenarioBackground,
    recommendedSolution: recommendedSolution.present
        ? recommendedSolution.value
        : this.recommendedSolution,
    theoryReference: theoryReference.present
        ? theoryReference.value
        : this.theoryReference,
    relatedQuestionsJson: relatedQuestionsJson ?? this.relatedQuestionsJson,
    sourceName: sourceName ?? this.sourceName,
    sourceUrl: sourceUrl.present ? sourceUrl.value : this.sourceUrl,
    sourceType: sourceType ?? this.sourceType,
    applicableVersion: applicableVersion.present
        ? applicableVersion.value
        : this.applicableVersion,
    sourceDate: sourceDate.present ? sourceDate.value : this.sourceDate,
    verifiedAt: verifiedAt.present ? verifiedAt.value : this.verifiedAt,
    reviewStatus: reviewStatus ?? this.reviewStatus,
    projectType: projectType.present ? projectType.value : this.projectType,
    projectScale: projectScale.present ? projectScale.value : this.projectScale,
    projectStage: projectStage.present ? projectStage.value : this.projectStage,
    constraints: constraints.present ? constraints.value : this.constraints,
    projectRoles: projectRoles.present ? projectRoles.value : this.projectRoles,
    expectedActions: expectedActions.present
        ? expectedActions.value
        : this.expectedActions,
    managementDomain: managementDomain.present
        ? managementDomain.value
        : this.managementDomain,
    riskAnalysis: riskAnalysis.present ? riskAnalysis.value : this.riskAnalysis,
    practicalTips: practicalTips.present
        ? practicalTips.value
        : this.practicalTips,
    packId: packId ?? this.packId,
  );
  QuestionRow copyWithCompanion(QuestionsCompanion data) {
    return QuestionRow(
      id: data.id.present ? data.id.value : this.id,
      title: data.title.present ? data.title.value : this.title,
      categoryId: data.categoryId.present
          ? data.categoryId.value
          : this.categoryId,
      subCategoryId: data.subCategoryId.present
          ? data.subCategoryId.value
          : this.subCategoryId,
      knowledgePoint: data.knowledgePoint.present
          ? data.knowledgePoint.value
          : this.knowledgePoint,
      questionType: data.questionType.present
          ? data.questionType.value
          : this.questionType,
      difficulty: data.difficulty.present
          ? data.difficulty.value
          : this.difficulty,
      frequency: data.frequency.present ? data.frequency.value : this.frequency,
      tagsJson: data.tagsJson.present ? data.tagsJson.value : this.tagsJson,
      question: data.question.present ? data.question.value : this.question,
      optionsJson: data.optionsJson.present
          ? data.optionsJson.value
          : this.optionsJson,
      answerText: data.answerText.present
          ? data.answerText.value
          : this.answerText,
      answerKeysJson: data.answerKeysJson.present
          ? data.answerKeysJson.value
          : this.answerKeysJson,
      analysis: data.analysis.present ? data.analysis.value : this.analysis,
      keyPointsJson: data.keyPointsJson.present
          ? data.keyPointsJson.value
          : this.keyPointsJson,
      mnemonic: data.mnemonic.present ? data.mnemonic.value : this.mnemonic,
      interviewAnswer: data.interviewAnswer.present
          ? data.interviewAnswer.value
          : this.interviewAnswer,
      code: data.code.present ? data.code.value : this.code,
      scenarioBackground: data.scenarioBackground.present
          ? data.scenarioBackground.value
          : this.scenarioBackground,
      recommendedSolution: data.recommendedSolution.present
          ? data.recommendedSolution.value
          : this.recommendedSolution,
      theoryReference: data.theoryReference.present
          ? data.theoryReference.value
          : this.theoryReference,
      relatedQuestionsJson: data.relatedQuestionsJson.present
          ? data.relatedQuestionsJson.value
          : this.relatedQuestionsJson,
      sourceName: data.sourceName.present
          ? data.sourceName.value
          : this.sourceName,
      sourceUrl: data.sourceUrl.present ? data.sourceUrl.value : this.sourceUrl,
      sourceType: data.sourceType.present
          ? data.sourceType.value
          : this.sourceType,
      applicableVersion: data.applicableVersion.present
          ? data.applicableVersion.value
          : this.applicableVersion,
      sourceDate: data.sourceDate.present
          ? data.sourceDate.value
          : this.sourceDate,
      verifiedAt: data.verifiedAt.present
          ? data.verifiedAt.value
          : this.verifiedAt,
      reviewStatus: data.reviewStatus.present
          ? data.reviewStatus.value
          : this.reviewStatus,
      projectType: data.projectType.present
          ? data.projectType.value
          : this.projectType,
      projectScale: data.projectScale.present
          ? data.projectScale.value
          : this.projectScale,
      projectStage: data.projectStage.present
          ? data.projectStage.value
          : this.projectStage,
      constraints: data.constraints.present
          ? data.constraints.value
          : this.constraints,
      projectRoles: data.projectRoles.present
          ? data.projectRoles.value
          : this.projectRoles,
      expectedActions: data.expectedActions.present
          ? data.expectedActions.value
          : this.expectedActions,
      managementDomain: data.managementDomain.present
          ? data.managementDomain.value
          : this.managementDomain,
      riskAnalysis: data.riskAnalysis.present
          ? data.riskAnalysis.value
          : this.riskAnalysis,
      practicalTips: data.practicalTips.present
          ? data.practicalTips.value
          : this.practicalTips,
      packId: data.packId.present ? data.packId.value : this.packId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('QuestionRow(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('categoryId: $categoryId, ')
          ..write('subCategoryId: $subCategoryId, ')
          ..write('knowledgePoint: $knowledgePoint, ')
          ..write('questionType: $questionType, ')
          ..write('difficulty: $difficulty, ')
          ..write('frequency: $frequency, ')
          ..write('tagsJson: $tagsJson, ')
          ..write('question: $question, ')
          ..write('optionsJson: $optionsJson, ')
          ..write('answerText: $answerText, ')
          ..write('answerKeysJson: $answerKeysJson, ')
          ..write('analysis: $analysis, ')
          ..write('keyPointsJson: $keyPointsJson, ')
          ..write('mnemonic: $mnemonic, ')
          ..write('interviewAnswer: $interviewAnswer, ')
          ..write('code: $code, ')
          ..write('scenarioBackground: $scenarioBackground, ')
          ..write('recommendedSolution: $recommendedSolution, ')
          ..write('theoryReference: $theoryReference, ')
          ..write('relatedQuestionsJson: $relatedQuestionsJson, ')
          ..write('sourceName: $sourceName, ')
          ..write('sourceUrl: $sourceUrl, ')
          ..write('sourceType: $sourceType, ')
          ..write('applicableVersion: $applicableVersion, ')
          ..write('sourceDate: $sourceDate, ')
          ..write('verifiedAt: $verifiedAt, ')
          ..write('reviewStatus: $reviewStatus, ')
          ..write('projectType: $projectType, ')
          ..write('projectScale: $projectScale, ')
          ..write('projectStage: $projectStage, ')
          ..write('constraints: $constraints, ')
          ..write('projectRoles: $projectRoles, ')
          ..write('expectedActions: $expectedActions, ')
          ..write('managementDomain: $managementDomain, ')
          ..write('riskAnalysis: $riskAnalysis, ')
          ..write('practicalTips: $practicalTips, ')
          ..write('packId: $packId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hashAll([
    id,
    title,
    categoryId,
    subCategoryId,
    knowledgePoint,
    questionType,
    difficulty,
    frequency,
    tagsJson,
    question,
    optionsJson,
    answerText,
    answerKeysJson,
    analysis,
    keyPointsJson,
    mnemonic,
    interviewAnswer,
    code,
    scenarioBackground,
    recommendedSolution,
    theoryReference,
    relatedQuestionsJson,
    sourceName,
    sourceUrl,
    sourceType,
    applicableVersion,
    sourceDate,
    verifiedAt,
    reviewStatus,
    projectType,
    projectScale,
    projectStage,
    constraints,
    projectRoles,
    expectedActions,
    managementDomain,
    riskAnalysis,
    practicalTips,
    packId,
  ]);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is QuestionRow &&
          other.id == this.id &&
          other.title == this.title &&
          other.categoryId == this.categoryId &&
          other.subCategoryId == this.subCategoryId &&
          other.knowledgePoint == this.knowledgePoint &&
          other.questionType == this.questionType &&
          other.difficulty == this.difficulty &&
          other.frequency == this.frequency &&
          other.tagsJson == this.tagsJson &&
          other.question == this.question &&
          other.optionsJson == this.optionsJson &&
          other.answerText == this.answerText &&
          other.answerKeysJson == this.answerKeysJson &&
          other.analysis == this.analysis &&
          other.keyPointsJson == this.keyPointsJson &&
          other.mnemonic == this.mnemonic &&
          other.interviewAnswer == this.interviewAnswer &&
          other.code == this.code &&
          other.scenarioBackground == this.scenarioBackground &&
          other.recommendedSolution == this.recommendedSolution &&
          other.theoryReference == this.theoryReference &&
          other.relatedQuestionsJson == this.relatedQuestionsJson &&
          other.sourceName == this.sourceName &&
          other.sourceUrl == this.sourceUrl &&
          other.sourceType == this.sourceType &&
          other.applicableVersion == this.applicableVersion &&
          other.sourceDate == this.sourceDate &&
          other.verifiedAt == this.verifiedAt &&
          other.reviewStatus == this.reviewStatus &&
          other.projectType == this.projectType &&
          other.projectScale == this.projectScale &&
          other.projectStage == this.projectStage &&
          other.constraints == this.constraints &&
          other.projectRoles == this.projectRoles &&
          other.expectedActions == this.expectedActions &&
          other.managementDomain == this.managementDomain &&
          other.riskAnalysis == this.riskAnalysis &&
          other.practicalTips == this.practicalTips &&
          other.packId == this.packId);
}

class QuestionsCompanion extends UpdateCompanion<QuestionRow> {
  final Value<String> id;
  final Value<String> title;
  final Value<String> categoryId;
  final Value<String?> subCategoryId;
  final Value<String?> knowledgePoint;
  final Value<String> questionType;
  final Value<int> difficulty;
  final Value<int> frequency;
  final Value<String> tagsJson;
  final Value<String> question;
  final Value<String> optionsJson;
  final Value<String?> answerText;
  final Value<String> answerKeysJson;
  final Value<String?> analysis;
  final Value<String> keyPointsJson;
  final Value<String?> mnemonic;
  final Value<String?> interviewAnswer;
  final Value<String?> code;
  final Value<String?> scenarioBackground;
  final Value<String?> recommendedSolution;
  final Value<String?> theoryReference;
  final Value<String> relatedQuestionsJson;
  final Value<String> sourceName;
  final Value<String?> sourceUrl;
  final Value<String> sourceType;
  final Value<String?> applicableVersion;
  final Value<String?> sourceDate;
  final Value<String?> verifiedAt;
  final Value<String> reviewStatus;
  final Value<String?> projectType;
  final Value<String?> projectScale;
  final Value<String?> projectStage;
  final Value<String?> constraints;
  final Value<String?> projectRoles;
  final Value<String?> expectedActions;
  final Value<String?> managementDomain;
  final Value<String?> riskAnalysis;
  final Value<String?> practicalTips;
  final Value<String> packId;
  final Value<int> rowid;
  const QuestionsCompanion({
    this.id = const Value.absent(),
    this.title = const Value.absent(),
    this.categoryId = const Value.absent(),
    this.subCategoryId = const Value.absent(),
    this.knowledgePoint = const Value.absent(),
    this.questionType = const Value.absent(),
    this.difficulty = const Value.absent(),
    this.frequency = const Value.absent(),
    this.tagsJson = const Value.absent(),
    this.question = const Value.absent(),
    this.optionsJson = const Value.absent(),
    this.answerText = const Value.absent(),
    this.answerKeysJson = const Value.absent(),
    this.analysis = const Value.absent(),
    this.keyPointsJson = const Value.absent(),
    this.mnemonic = const Value.absent(),
    this.interviewAnswer = const Value.absent(),
    this.code = const Value.absent(),
    this.scenarioBackground = const Value.absent(),
    this.recommendedSolution = const Value.absent(),
    this.theoryReference = const Value.absent(),
    this.relatedQuestionsJson = const Value.absent(),
    this.sourceName = const Value.absent(),
    this.sourceUrl = const Value.absent(),
    this.sourceType = const Value.absent(),
    this.applicableVersion = const Value.absent(),
    this.sourceDate = const Value.absent(),
    this.verifiedAt = const Value.absent(),
    this.reviewStatus = const Value.absent(),
    this.projectType = const Value.absent(),
    this.projectScale = const Value.absent(),
    this.projectStage = const Value.absent(),
    this.constraints = const Value.absent(),
    this.projectRoles = const Value.absent(),
    this.expectedActions = const Value.absent(),
    this.managementDomain = const Value.absent(),
    this.riskAnalysis = const Value.absent(),
    this.practicalTips = const Value.absent(),
    this.packId = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  QuestionsCompanion.insert({
    required String id,
    required String title,
    required String categoryId,
    this.subCategoryId = const Value.absent(),
    this.knowledgePoint = const Value.absent(),
    required String questionType,
    this.difficulty = const Value.absent(),
    this.frequency = const Value.absent(),
    this.tagsJson = const Value.absent(),
    required String question,
    this.optionsJson = const Value.absent(),
    this.answerText = const Value.absent(),
    this.answerKeysJson = const Value.absent(),
    this.analysis = const Value.absent(),
    this.keyPointsJson = const Value.absent(),
    this.mnemonic = const Value.absent(),
    this.interviewAnswer = const Value.absent(),
    this.code = const Value.absent(),
    this.scenarioBackground = const Value.absent(),
    this.recommendedSolution = const Value.absent(),
    this.theoryReference = const Value.absent(),
    this.relatedQuestionsJson = const Value.absent(),
    required String sourceName,
    this.sourceUrl = const Value.absent(),
    required String sourceType,
    this.applicableVersion = const Value.absent(),
    this.sourceDate = const Value.absent(),
    this.verifiedAt = const Value.absent(),
    required String reviewStatus,
    this.projectType = const Value.absent(),
    this.projectScale = const Value.absent(),
    this.projectStage = const Value.absent(),
    this.constraints = const Value.absent(),
    this.projectRoles = const Value.absent(),
    this.expectedActions = const Value.absent(),
    this.managementDomain = const Value.absent(),
    this.riskAnalysis = const Value.absent(),
    this.practicalTips = const Value.absent(),
    required String packId,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       title = Value(title),
       categoryId = Value(categoryId),
       questionType = Value(questionType),
       question = Value(question),
       sourceName = Value(sourceName),
       sourceType = Value(sourceType),
       reviewStatus = Value(reviewStatus),
       packId = Value(packId);
  static Insertable<QuestionRow> custom({
    Expression<String>? id,
    Expression<String>? title,
    Expression<String>? categoryId,
    Expression<String>? subCategoryId,
    Expression<String>? knowledgePoint,
    Expression<String>? questionType,
    Expression<int>? difficulty,
    Expression<int>? frequency,
    Expression<String>? tagsJson,
    Expression<String>? question,
    Expression<String>? optionsJson,
    Expression<String>? answerText,
    Expression<String>? answerKeysJson,
    Expression<String>? analysis,
    Expression<String>? keyPointsJson,
    Expression<String>? mnemonic,
    Expression<String>? interviewAnswer,
    Expression<String>? code,
    Expression<String>? scenarioBackground,
    Expression<String>? recommendedSolution,
    Expression<String>? theoryReference,
    Expression<String>? relatedQuestionsJson,
    Expression<String>? sourceName,
    Expression<String>? sourceUrl,
    Expression<String>? sourceType,
    Expression<String>? applicableVersion,
    Expression<String>? sourceDate,
    Expression<String>? verifiedAt,
    Expression<String>? reviewStatus,
    Expression<String>? projectType,
    Expression<String>? projectScale,
    Expression<String>? projectStage,
    Expression<String>? constraints,
    Expression<String>? projectRoles,
    Expression<String>? expectedActions,
    Expression<String>? managementDomain,
    Expression<String>? riskAnalysis,
    Expression<String>? practicalTips,
    Expression<String>? packId,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (title != null) 'title': title,
      if (categoryId != null) 'category_id': categoryId,
      if (subCategoryId != null) 'sub_category_id': subCategoryId,
      if (knowledgePoint != null) 'knowledge_point': knowledgePoint,
      if (questionType != null) 'question_type': questionType,
      if (difficulty != null) 'difficulty': difficulty,
      if (frequency != null) 'frequency': frequency,
      if (tagsJson != null) 'tags_json': tagsJson,
      if (question != null) 'question': question,
      if (optionsJson != null) 'options_json': optionsJson,
      if (answerText != null) 'answer_text': answerText,
      if (answerKeysJson != null) 'answer_keys_json': answerKeysJson,
      if (analysis != null) 'analysis': analysis,
      if (keyPointsJson != null) 'key_points_json': keyPointsJson,
      if (mnemonic != null) 'mnemonic': mnemonic,
      if (interviewAnswer != null) 'interview_answer': interviewAnswer,
      if (code != null) 'code': code,
      if (scenarioBackground != null) 'scenario_background': scenarioBackground,
      if (recommendedSolution != null)
        'recommended_solution': recommendedSolution,
      if (theoryReference != null) 'theory_reference': theoryReference,
      if (relatedQuestionsJson != null)
        'related_questions_json': relatedQuestionsJson,
      if (sourceName != null) 'source_name': sourceName,
      if (sourceUrl != null) 'source_url': sourceUrl,
      if (sourceType != null) 'source_type': sourceType,
      if (applicableVersion != null) 'applicable_version': applicableVersion,
      if (sourceDate != null) 'source_date': sourceDate,
      if (verifiedAt != null) 'verified_at': verifiedAt,
      if (reviewStatus != null) 'review_status': reviewStatus,
      if (projectType != null) 'project_type': projectType,
      if (projectScale != null) 'project_scale': projectScale,
      if (projectStage != null) 'project_stage': projectStage,
      if (constraints != null) 'constraints': constraints,
      if (projectRoles != null) 'project_roles': projectRoles,
      if (expectedActions != null) 'expected_actions': expectedActions,
      if (managementDomain != null) 'management_domain': managementDomain,
      if (riskAnalysis != null) 'risk_analysis': riskAnalysis,
      if (practicalTips != null) 'practical_tips': practicalTips,
      if (packId != null) 'pack_id': packId,
      if (rowid != null) 'rowid': rowid,
    });
  }

  QuestionsCompanion copyWith({
    Value<String>? id,
    Value<String>? title,
    Value<String>? categoryId,
    Value<String?>? subCategoryId,
    Value<String?>? knowledgePoint,
    Value<String>? questionType,
    Value<int>? difficulty,
    Value<int>? frequency,
    Value<String>? tagsJson,
    Value<String>? question,
    Value<String>? optionsJson,
    Value<String?>? answerText,
    Value<String>? answerKeysJson,
    Value<String?>? analysis,
    Value<String>? keyPointsJson,
    Value<String?>? mnemonic,
    Value<String?>? interviewAnswer,
    Value<String?>? code,
    Value<String?>? scenarioBackground,
    Value<String?>? recommendedSolution,
    Value<String?>? theoryReference,
    Value<String>? relatedQuestionsJson,
    Value<String>? sourceName,
    Value<String?>? sourceUrl,
    Value<String>? sourceType,
    Value<String?>? applicableVersion,
    Value<String?>? sourceDate,
    Value<String?>? verifiedAt,
    Value<String>? reviewStatus,
    Value<String?>? projectType,
    Value<String?>? projectScale,
    Value<String?>? projectStage,
    Value<String?>? constraints,
    Value<String?>? projectRoles,
    Value<String?>? expectedActions,
    Value<String?>? managementDomain,
    Value<String?>? riskAnalysis,
    Value<String?>? practicalTips,
    Value<String>? packId,
    Value<int>? rowid,
  }) {
    return QuestionsCompanion(
      id: id ?? this.id,
      title: title ?? this.title,
      categoryId: categoryId ?? this.categoryId,
      subCategoryId: subCategoryId ?? this.subCategoryId,
      knowledgePoint: knowledgePoint ?? this.knowledgePoint,
      questionType: questionType ?? this.questionType,
      difficulty: difficulty ?? this.difficulty,
      frequency: frequency ?? this.frequency,
      tagsJson: tagsJson ?? this.tagsJson,
      question: question ?? this.question,
      optionsJson: optionsJson ?? this.optionsJson,
      answerText: answerText ?? this.answerText,
      answerKeysJson: answerKeysJson ?? this.answerKeysJson,
      analysis: analysis ?? this.analysis,
      keyPointsJson: keyPointsJson ?? this.keyPointsJson,
      mnemonic: mnemonic ?? this.mnemonic,
      interviewAnswer: interviewAnswer ?? this.interviewAnswer,
      code: code ?? this.code,
      scenarioBackground: scenarioBackground ?? this.scenarioBackground,
      recommendedSolution: recommendedSolution ?? this.recommendedSolution,
      theoryReference: theoryReference ?? this.theoryReference,
      relatedQuestionsJson: relatedQuestionsJson ?? this.relatedQuestionsJson,
      sourceName: sourceName ?? this.sourceName,
      sourceUrl: sourceUrl ?? this.sourceUrl,
      sourceType: sourceType ?? this.sourceType,
      applicableVersion: applicableVersion ?? this.applicableVersion,
      sourceDate: sourceDate ?? this.sourceDate,
      verifiedAt: verifiedAt ?? this.verifiedAt,
      reviewStatus: reviewStatus ?? this.reviewStatus,
      projectType: projectType ?? this.projectType,
      projectScale: projectScale ?? this.projectScale,
      projectStage: projectStage ?? this.projectStage,
      constraints: constraints ?? this.constraints,
      projectRoles: projectRoles ?? this.projectRoles,
      expectedActions: expectedActions ?? this.expectedActions,
      managementDomain: managementDomain ?? this.managementDomain,
      riskAnalysis: riskAnalysis ?? this.riskAnalysis,
      practicalTips: practicalTips ?? this.practicalTips,
      packId: packId ?? this.packId,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (categoryId.present) {
      map['category_id'] = Variable<String>(categoryId.value);
    }
    if (subCategoryId.present) {
      map['sub_category_id'] = Variable<String>(subCategoryId.value);
    }
    if (knowledgePoint.present) {
      map['knowledge_point'] = Variable<String>(knowledgePoint.value);
    }
    if (questionType.present) {
      map['question_type'] = Variable<String>(questionType.value);
    }
    if (difficulty.present) {
      map['difficulty'] = Variable<int>(difficulty.value);
    }
    if (frequency.present) {
      map['frequency'] = Variable<int>(frequency.value);
    }
    if (tagsJson.present) {
      map['tags_json'] = Variable<String>(tagsJson.value);
    }
    if (question.present) {
      map['question'] = Variable<String>(question.value);
    }
    if (optionsJson.present) {
      map['options_json'] = Variable<String>(optionsJson.value);
    }
    if (answerText.present) {
      map['answer_text'] = Variable<String>(answerText.value);
    }
    if (answerKeysJson.present) {
      map['answer_keys_json'] = Variable<String>(answerKeysJson.value);
    }
    if (analysis.present) {
      map['analysis'] = Variable<String>(analysis.value);
    }
    if (keyPointsJson.present) {
      map['key_points_json'] = Variable<String>(keyPointsJson.value);
    }
    if (mnemonic.present) {
      map['mnemonic'] = Variable<String>(mnemonic.value);
    }
    if (interviewAnswer.present) {
      map['interview_answer'] = Variable<String>(interviewAnswer.value);
    }
    if (code.present) {
      map['code'] = Variable<String>(code.value);
    }
    if (scenarioBackground.present) {
      map['scenario_background'] = Variable<String>(scenarioBackground.value);
    }
    if (recommendedSolution.present) {
      map['recommended_solution'] = Variable<String>(recommendedSolution.value);
    }
    if (theoryReference.present) {
      map['theory_reference'] = Variable<String>(theoryReference.value);
    }
    if (relatedQuestionsJson.present) {
      map['related_questions_json'] = Variable<String>(
        relatedQuestionsJson.value,
      );
    }
    if (sourceName.present) {
      map['source_name'] = Variable<String>(sourceName.value);
    }
    if (sourceUrl.present) {
      map['source_url'] = Variable<String>(sourceUrl.value);
    }
    if (sourceType.present) {
      map['source_type'] = Variable<String>(sourceType.value);
    }
    if (applicableVersion.present) {
      map['applicable_version'] = Variable<String>(applicableVersion.value);
    }
    if (sourceDate.present) {
      map['source_date'] = Variable<String>(sourceDate.value);
    }
    if (verifiedAt.present) {
      map['verified_at'] = Variable<String>(verifiedAt.value);
    }
    if (reviewStatus.present) {
      map['review_status'] = Variable<String>(reviewStatus.value);
    }
    if (projectType.present) {
      map['project_type'] = Variable<String>(projectType.value);
    }
    if (projectScale.present) {
      map['project_scale'] = Variable<String>(projectScale.value);
    }
    if (projectStage.present) {
      map['project_stage'] = Variable<String>(projectStage.value);
    }
    if (constraints.present) {
      map['constraints'] = Variable<String>(constraints.value);
    }
    if (projectRoles.present) {
      map['project_roles'] = Variable<String>(projectRoles.value);
    }
    if (expectedActions.present) {
      map['expected_actions'] = Variable<String>(expectedActions.value);
    }
    if (managementDomain.present) {
      map['management_domain'] = Variable<String>(managementDomain.value);
    }
    if (riskAnalysis.present) {
      map['risk_analysis'] = Variable<String>(riskAnalysis.value);
    }
    if (practicalTips.present) {
      map['practical_tips'] = Variable<String>(practicalTips.value);
    }
    if (packId.present) {
      map['pack_id'] = Variable<String>(packId.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('QuestionsCompanion(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('categoryId: $categoryId, ')
          ..write('subCategoryId: $subCategoryId, ')
          ..write('knowledgePoint: $knowledgePoint, ')
          ..write('questionType: $questionType, ')
          ..write('difficulty: $difficulty, ')
          ..write('frequency: $frequency, ')
          ..write('tagsJson: $tagsJson, ')
          ..write('question: $question, ')
          ..write('optionsJson: $optionsJson, ')
          ..write('answerText: $answerText, ')
          ..write('answerKeysJson: $answerKeysJson, ')
          ..write('analysis: $analysis, ')
          ..write('keyPointsJson: $keyPointsJson, ')
          ..write('mnemonic: $mnemonic, ')
          ..write('interviewAnswer: $interviewAnswer, ')
          ..write('code: $code, ')
          ..write('scenarioBackground: $scenarioBackground, ')
          ..write('recommendedSolution: $recommendedSolution, ')
          ..write('theoryReference: $theoryReference, ')
          ..write('relatedQuestionsJson: $relatedQuestionsJson, ')
          ..write('sourceName: $sourceName, ')
          ..write('sourceUrl: $sourceUrl, ')
          ..write('sourceType: $sourceType, ')
          ..write('applicableVersion: $applicableVersion, ')
          ..write('sourceDate: $sourceDate, ')
          ..write('verifiedAt: $verifiedAt, ')
          ..write('reviewStatus: $reviewStatus, ')
          ..write('projectType: $projectType, ')
          ..write('projectScale: $projectScale, ')
          ..write('projectStage: $projectStage, ')
          ..write('constraints: $constraints, ')
          ..write('projectRoles: $projectRoles, ')
          ..write('expectedActions: $expectedActions, ')
          ..write('managementDomain: $managementDomain, ')
          ..write('riskAnalysis: $riskAnalysis, ')
          ..write('practicalTips: $practicalTips, ')
          ..write('packId: $packId, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $QuestionProgressesTable extends QuestionProgresses
    with TableInfo<$QuestionProgressesTable, ProgressRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $QuestionProgressesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _questionIdMeta = const VerificationMeta(
    'questionId',
  );
  @override
  late final GeneratedColumn<String> questionId = GeneratedColumn<String>(
    'question_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _masteryMeta = const VerificationMeta(
    'mastery',
  );
  @override
  late final GeneratedColumn<String> mastery = GeneratedColumn<String>(
    'mastery',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('none'),
  );
  static const VerificationMeta _easeFactorMeta = const VerificationMeta(
    'easeFactor',
  );
  @override
  late final GeneratedColumn<double> easeFactor = GeneratedColumn<double>(
    'ease_factor',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(2.5),
  );
  static const VerificationMeta _intervalDaysMeta = const VerificationMeta(
    'intervalDays',
  );
  @override
  late final GeneratedColumn<int> intervalDays = GeneratedColumn<int>(
    'interval_days',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _repetitionsMeta = const VerificationMeta(
    'repetitions',
  );
  @override
  late final GeneratedColumn<int> repetitions = GeneratedColumn<int>(
    'repetitions',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _nextReviewAtMeta = const VerificationMeta(
    'nextReviewAt',
  );
  @override
  late final GeneratedColumn<int> nextReviewAt = GeneratedColumn<int>(
    'next_review_at',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _lastReviewedAtMeta = const VerificationMeta(
    'lastReviewedAt',
  );
  @override
  late final GeneratedColumn<int> lastReviewedAt = GeneratedColumn<int>(
    'last_reviewed_at',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _correctCountMeta = const VerificationMeta(
    'correctCount',
  );
  @override
  late final GeneratedColumn<int> correctCount = GeneratedColumn<int>(
    'correct_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _wrongCountMeta = const VerificationMeta(
    'wrongCount',
  );
  @override
  late final GeneratedColumn<int> wrongCount = GeneratedColumn<int>(
    'wrong_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _isFavoriteMeta = const VerificationMeta(
    'isFavorite',
  );
  @override
  late final GeneratedColumn<bool> isFavorite = GeneratedColumn<bool>(
    'is_favorite',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_favorite" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _inWrongBookMeta = const VerificationMeta(
    'inWrongBook',
  );
  @override
  late final GeneratedColumn<bool> inWrongBook = GeneratedColumn<bool>(
    'in_wrong_book',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("in_wrong_book" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _lastStudiedAtMeta = const VerificationMeta(
    'lastStudiedAt',
  );
  @override
  late final GeneratedColumn<int> lastStudiedAt = GeneratedColumn<int>(
    'last_studied_at',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    questionId,
    mastery,
    easeFactor,
    intervalDays,
    repetitions,
    nextReviewAt,
    lastReviewedAt,
    correctCount,
    wrongCount,
    isFavorite,
    inWrongBook,
    lastStudiedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'question_progresses';
  @override
  VerificationContext validateIntegrity(
    Insertable<ProgressRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('question_id')) {
      context.handle(
        _questionIdMeta,
        questionId.isAcceptableOrUnknown(data['question_id']!, _questionIdMeta),
      );
    } else if (isInserting) {
      context.missing(_questionIdMeta);
    }
    if (data.containsKey('mastery')) {
      context.handle(
        _masteryMeta,
        mastery.isAcceptableOrUnknown(data['mastery']!, _masteryMeta),
      );
    }
    if (data.containsKey('ease_factor')) {
      context.handle(
        _easeFactorMeta,
        easeFactor.isAcceptableOrUnknown(data['ease_factor']!, _easeFactorMeta),
      );
    }
    if (data.containsKey('interval_days')) {
      context.handle(
        _intervalDaysMeta,
        intervalDays.isAcceptableOrUnknown(
          data['interval_days']!,
          _intervalDaysMeta,
        ),
      );
    }
    if (data.containsKey('repetitions')) {
      context.handle(
        _repetitionsMeta,
        repetitions.isAcceptableOrUnknown(
          data['repetitions']!,
          _repetitionsMeta,
        ),
      );
    }
    if (data.containsKey('next_review_at')) {
      context.handle(
        _nextReviewAtMeta,
        nextReviewAt.isAcceptableOrUnknown(
          data['next_review_at']!,
          _nextReviewAtMeta,
        ),
      );
    }
    if (data.containsKey('last_reviewed_at')) {
      context.handle(
        _lastReviewedAtMeta,
        lastReviewedAt.isAcceptableOrUnknown(
          data['last_reviewed_at']!,
          _lastReviewedAtMeta,
        ),
      );
    }
    if (data.containsKey('correct_count')) {
      context.handle(
        _correctCountMeta,
        correctCount.isAcceptableOrUnknown(
          data['correct_count']!,
          _correctCountMeta,
        ),
      );
    }
    if (data.containsKey('wrong_count')) {
      context.handle(
        _wrongCountMeta,
        wrongCount.isAcceptableOrUnknown(data['wrong_count']!, _wrongCountMeta),
      );
    }
    if (data.containsKey('is_favorite')) {
      context.handle(
        _isFavoriteMeta,
        isFavorite.isAcceptableOrUnknown(data['is_favorite']!, _isFavoriteMeta),
      );
    }
    if (data.containsKey('in_wrong_book')) {
      context.handle(
        _inWrongBookMeta,
        inWrongBook.isAcceptableOrUnknown(
          data['in_wrong_book']!,
          _inWrongBookMeta,
        ),
      );
    }
    if (data.containsKey('last_studied_at')) {
      context.handle(
        _lastStudiedAtMeta,
        lastStudiedAt.isAcceptableOrUnknown(
          data['last_studied_at']!,
          _lastStudiedAtMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {questionId};
  @override
  ProgressRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ProgressRow(
      questionId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}question_id'],
      )!,
      mastery: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}mastery'],
      )!,
      easeFactor: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}ease_factor'],
      )!,
      intervalDays: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}interval_days'],
      )!,
      repetitions: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}repetitions'],
      )!,
      nextReviewAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}next_review_at'],
      ),
      lastReviewedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}last_reviewed_at'],
      ),
      correctCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}correct_count'],
      )!,
      wrongCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}wrong_count'],
      )!,
      isFavorite: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_favorite'],
      )!,
      inWrongBook: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}in_wrong_book'],
      )!,
      lastStudiedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}last_studied_at'],
      ),
    );
  }

  @override
  $QuestionProgressesTable createAlias(String alias) {
    return $QuestionProgressesTable(attachedDatabase, alias);
  }
}

class ProgressRow extends DataClass implements Insertable<ProgressRow> {
  final String questionId;
  final String mastery;
  final double easeFactor;
  final int intervalDays;
  final int repetitions;
  final int? nextReviewAt;
  final int? lastReviewedAt;
  final int correctCount;
  final int wrongCount;
  final bool isFavorite;
  final bool inWrongBook;
  final int? lastStudiedAt;
  const ProgressRow({
    required this.questionId,
    required this.mastery,
    required this.easeFactor,
    required this.intervalDays,
    required this.repetitions,
    this.nextReviewAt,
    this.lastReviewedAt,
    required this.correctCount,
    required this.wrongCount,
    required this.isFavorite,
    required this.inWrongBook,
    this.lastStudiedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['question_id'] = Variable<String>(questionId);
    map['mastery'] = Variable<String>(mastery);
    map['ease_factor'] = Variable<double>(easeFactor);
    map['interval_days'] = Variable<int>(intervalDays);
    map['repetitions'] = Variable<int>(repetitions);
    if (!nullToAbsent || nextReviewAt != null) {
      map['next_review_at'] = Variable<int>(nextReviewAt);
    }
    if (!nullToAbsent || lastReviewedAt != null) {
      map['last_reviewed_at'] = Variable<int>(lastReviewedAt);
    }
    map['correct_count'] = Variable<int>(correctCount);
    map['wrong_count'] = Variable<int>(wrongCount);
    map['is_favorite'] = Variable<bool>(isFavorite);
    map['in_wrong_book'] = Variable<bool>(inWrongBook);
    if (!nullToAbsent || lastStudiedAt != null) {
      map['last_studied_at'] = Variable<int>(lastStudiedAt);
    }
    return map;
  }

  QuestionProgressesCompanion toCompanion(bool nullToAbsent) {
    return QuestionProgressesCompanion(
      questionId: Value(questionId),
      mastery: Value(mastery),
      easeFactor: Value(easeFactor),
      intervalDays: Value(intervalDays),
      repetitions: Value(repetitions),
      nextReviewAt: nextReviewAt == null && nullToAbsent
          ? const Value.absent()
          : Value(nextReviewAt),
      lastReviewedAt: lastReviewedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(lastReviewedAt),
      correctCount: Value(correctCount),
      wrongCount: Value(wrongCount),
      isFavorite: Value(isFavorite),
      inWrongBook: Value(inWrongBook),
      lastStudiedAt: lastStudiedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(lastStudiedAt),
    );
  }

  factory ProgressRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ProgressRow(
      questionId: serializer.fromJson<String>(json['questionId']),
      mastery: serializer.fromJson<String>(json['mastery']),
      easeFactor: serializer.fromJson<double>(json['easeFactor']),
      intervalDays: serializer.fromJson<int>(json['intervalDays']),
      repetitions: serializer.fromJson<int>(json['repetitions']),
      nextReviewAt: serializer.fromJson<int?>(json['nextReviewAt']),
      lastReviewedAt: serializer.fromJson<int?>(json['lastReviewedAt']),
      correctCount: serializer.fromJson<int>(json['correctCount']),
      wrongCount: serializer.fromJson<int>(json['wrongCount']),
      isFavorite: serializer.fromJson<bool>(json['isFavorite']),
      inWrongBook: serializer.fromJson<bool>(json['inWrongBook']),
      lastStudiedAt: serializer.fromJson<int?>(json['lastStudiedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'questionId': serializer.toJson<String>(questionId),
      'mastery': serializer.toJson<String>(mastery),
      'easeFactor': serializer.toJson<double>(easeFactor),
      'intervalDays': serializer.toJson<int>(intervalDays),
      'repetitions': serializer.toJson<int>(repetitions),
      'nextReviewAt': serializer.toJson<int?>(nextReviewAt),
      'lastReviewedAt': serializer.toJson<int?>(lastReviewedAt),
      'correctCount': serializer.toJson<int>(correctCount),
      'wrongCount': serializer.toJson<int>(wrongCount),
      'isFavorite': serializer.toJson<bool>(isFavorite),
      'inWrongBook': serializer.toJson<bool>(inWrongBook),
      'lastStudiedAt': serializer.toJson<int?>(lastStudiedAt),
    };
  }

  ProgressRow copyWith({
    String? questionId,
    String? mastery,
    double? easeFactor,
    int? intervalDays,
    int? repetitions,
    Value<int?> nextReviewAt = const Value.absent(),
    Value<int?> lastReviewedAt = const Value.absent(),
    int? correctCount,
    int? wrongCount,
    bool? isFavorite,
    bool? inWrongBook,
    Value<int?> lastStudiedAt = const Value.absent(),
  }) => ProgressRow(
    questionId: questionId ?? this.questionId,
    mastery: mastery ?? this.mastery,
    easeFactor: easeFactor ?? this.easeFactor,
    intervalDays: intervalDays ?? this.intervalDays,
    repetitions: repetitions ?? this.repetitions,
    nextReviewAt: nextReviewAt.present ? nextReviewAt.value : this.nextReviewAt,
    lastReviewedAt: lastReviewedAt.present
        ? lastReviewedAt.value
        : this.lastReviewedAt,
    correctCount: correctCount ?? this.correctCount,
    wrongCount: wrongCount ?? this.wrongCount,
    isFavorite: isFavorite ?? this.isFavorite,
    inWrongBook: inWrongBook ?? this.inWrongBook,
    lastStudiedAt: lastStudiedAt.present
        ? lastStudiedAt.value
        : this.lastStudiedAt,
  );
  ProgressRow copyWithCompanion(QuestionProgressesCompanion data) {
    return ProgressRow(
      questionId: data.questionId.present
          ? data.questionId.value
          : this.questionId,
      mastery: data.mastery.present ? data.mastery.value : this.mastery,
      easeFactor: data.easeFactor.present
          ? data.easeFactor.value
          : this.easeFactor,
      intervalDays: data.intervalDays.present
          ? data.intervalDays.value
          : this.intervalDays,
      repetitions: data.repetitions.present
          ? data.repetitions.value
          : this.repetitions,
      nextReviewAt: data.nextReviewAt.present
          ? data.nextReviewAt.value
          : this.nextReviewAt,
      lastReviewedAt: data.lastReviewedAt.present
          ? data.lastReviewedAt.value
          : this.lastReviewedAt,
      correctCount: data.correctCount.present
          ? data.correctCount.value
          : this.correctCount,
      wrongCount: data.wrongCount.present
          ? data.wrongCount.value
          : this.wrongCount,
      isFavorite: data.isFavorite.present
          ? data.isFavorite.value
          : this.isFavorite,
      inWrongBook: data.inWrongBook.present
          ? data.inWrongBook.value
          : this.inWrongBook,
      lastStudiedAt: data.lastStudiedAt.present
          ? data.lastStudiedAt.value
          : this.lastStudiedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ProgressRow(')
          ..write('questionId: $questionId, ')
          ..write('mastery: $mastery, ')
          ..write('easeFactor: $easeFactor, ')
          ..write('intervalDays: $intervalDays, ')
          ..write('repetitions: $repetitions, ')
          ..write('nextReviewAt: $nextReviewAt, ')
          ..write('lastReviewedAt: $lastReviewedAt, ')
          ..write('correctCount: $correctCount, ')
          ..write('wrongCount: $wrongCount, ')
          ..write('isFavorite: $isFavorite, ')
          ..write('inWrongBook: $inWrongBook, ')
          ..write('lastStudiedAt: $lastStudiedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    questionId,
    mastery,
    easeFactor,
    intervalDays,
    repetitions,
    nextReviewAt,
    lastReviewedAt,
    correctCount,
    wrongCount,
    isFavorite,
    inWrongBook,
    lastStudiedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ProgressRow &&
          other.questionId == this.questionId &&
          other.mastery == this.mastery &&
          other.easeFactor == this.easeFactor &&
          other.intervalDays == this.intervalDays &&
          other.repetitions == this.repetitions &&
          other.nextReviewAt == this.nextReviewAt &&
          other.lastReviewedAt == this.lastReviewedAt &&
          other.correctCount == this.correctCount &&
          other.wrongCount == this.wrongCount &&
          other.isFavorite == this.isFavorite &&
          other.inWrongBook == this.inWrongBook &&
          other.lastStudiedAt == this.lastStudiedAt);
}

class QuestionProgressesCompanion extends UpdateCompanion<ProgressRow> {
  final Value<String> questionId;
  final Value<String> mastery;
  final Value<double> easeFactor;
  final Value<int> intervalDays;
  final Value<int> repetitions;
  final Value<int?> nextReviewAt;
  final Value<int?> lastReviewedAt;
  final Value<int> correctCount;
  final Value<int> wrongCount;
  final Value<bool> isFavorite;
  final Value<bool> inWrongBook;
  final Value<int?> lastStudiedAt;
  final Value<int> rowid;
  const QuestionProgressesCompanion({
    this.questionId = const Value.absent(),
    this.mastery = const Value.absent(),
    this.easeFactor = const Value.absent(),
    this.intervalDays = const Value.absent(),
    this.repetitions = const Value.absent(),
    this.nextReviewAt = const Value.absent(),
    this.lastReviewedAt = const Value.absent(),
    this.correctCount = const Value.absent(),
    this.wrongCount = const Value.absent(),
    this.isFavorite = const Value.absent(),
    this.inWrongBook = const Value.absent(),
    this.lastStudiedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  QuestionProgressesCompanion.insert({
    required String questionId,
    this.mastery = const Value.absent(),
    this.easeFactor = const Value.absent(),
    this.intervalDays = const Value.absent(),
    this.repetitions = const Value.absent(),
    this.nextReviewAt = const Value.absent(),
    this.lastReviewedAt = const Value.absent(),
    this.correctCount = const Value.absent(),
    this.wrongCount = const Value.absent(),
    this.isFavorite = const Value.absent(),
    this.inWrongBook = const Value.absent(),
    this.lastStudiedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : questionId = Value(questionId);
  static Insertable<ProgressRow> custom({
    Expression<String>? questionId,
    Expression<String>? mastery,
    Expression<double>? easeFactor,
    Expression<int>? intervalDays,
    Expression<int>? repetitions,
    Expression<int>? nextReviewAt,
    Expression<int>? lastReviewedAt,
    Expression<int>? correctCount,
    Expression<int>? wrongCount,
    Expression<bool>? isFavorite,
    Expression<bool>? inWrongBook,
    Expression<int>? lastStudiedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (questionId != null) 'question_id': questionId,
      if (mastery != null) 'mastery': mastery,
      if (easeFactor != null) 'ease_factor': easeFactor,
      if (intervalDays != null) 'interval_days': intervalDays,
      if (repetitions != null) 'repetitions': repetitions,
      if (nextReviewAt != null) 'next_review_at': nextReviewAt,
      if (lastReviewedAt != null) 'last_reviewed_at': lastReviewedAt,
      if (correctCount != null) 'correct_count': correctCount,
      if (wrongCount != null) 'wrong_count': wrongCount,
      if (isFavorite != null) 'is_favorite': isFavorite,
      if (inWrongBook != null) 'in_wrong_book': inWrongBook,
      if (lastStudiedAt != null) 'last_studied_at': lastStudiedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  QuestionProgressesCompanion copyWith({
    Value<String>? questionId,
    Value<String>? mastery,
    Value<double>? easeFactor,
    Value<int>? intervalDays,
    Value<int>? repetitions,
    Value<int?>? nextReviewAt,
    Value<int?>? lastReviewedAt,
    Value<int>? correctCount,
    Value<int>? wrongCount,
    Value<bool>? isFavorite,
    Value<bool>? inWrongBook,
    Value<int?>? lastStudiedAt,
    Value<int>? rowid,
  }) {
    return QuestionProgressesCompanion(
      questionId: questionId ?? this.questionId,
      mastery: mastery ?? this.mastery,
      easeFactor: easeFactor ?? this.easeFactor,
      intervalDays: intervalDays ?? this.intervalDays,
      repetitions: repetitions ?? this.repetitions,
      nextReviewAt: nextReviewAt ?? this.nextReviewAt,
      lastReviewedAt: lastReviewedAt ?? this.lastReviewedAt,
      correctCount: correctCount ?? this.correctCount,
      wrongCount: wrongCount ?? this.wrongCount,
      isFavorite: isFavorite ?? this.isFavorite,
      inWrongBook: inWrongBook ?? this.inWrongBook,
      lastStudiedAt: lastStudiedAt ?? this.lastStudiedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (questionId.present) {
      map['question_id'] = Variable<String>(questionId.value);
    }
    if (mastery.present) {
      map['mastery'] = Variable<String>(mastery.value);
    }
    if (easeFactor.present) {
      map['ease_factor'] = Variable<double>(easeFactor.value);
    }
    if (intervalDays.present) {
      map['interval_days'] = Variable<int>(intervalDays.value);
    }
    if (repetitions.present) {
      map['repetitions'] = Variable<int>(repetitions.value);
    }
    if (nextReviewAt.present) {
      map['next_review_at'] = Variable<int>(nextReviewAt.value);
    }
    if (lastReviewedAt.present) {
      map['last_reviewed_at'] = Variable<int>(lastReviewedAt.value);
    }
    if (correctCount.present) {
      map['correct_count'] = Variable<int>(correctCount.value);
    }
    if (wrongCount.present) {
      map['wrong_count'] = Variable<int>(wrongCount.value);
    }
    if (isFavorite.present) {
      map['is_favorite'] = Variable<bool>(isFavorite.value);
    }
    if (inWrongBook.present) {
      map['in_wrong_book'] = Variable<bool>(inWrongBook.value);
    }
    if (lastStudiedAt.present) {
      map['last_studied_at'] = Variable<int>(lastStudiedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('QuestionProgressesCompanion(')
          ..write('questionId: $questionId, ')
          ..write('mastery: $mastery, ')
          ..write('easeFactor: $easeFactor, ')
          ..write('intervalDays: $intervalDays, ')
          ..write('repetitions: $repetitions, ')
          ..write('nextReviewAt: $nextReviewAt, ')
          ..write('lastReviewedAt: $lastReviewedAt, ')
          ..write('correctCount: $correctCount, ')
          ..write('wrongCount: $wrongCount, ')
          ..write('isFavorite: $isFavorite, ')
          ..write('inWrongBook: $inWrongBook, ')
          ..write('lastStudiedAt: $lastStudiedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $StudyRecordsTable extends StudyRecords
    with TableInfo<$StudyRecordsTable, StudyRecordRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $StudyRecordsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _questionIdMeta = const VerificationMeta(
    'questionId',
  );
  @override
  late final GeneratedColumn<String> questionId = GeneratedColumn<String>(
    'question_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _modeMeta = const VerificationMeta('mode');
  @override
  late final GeneratedColumn<String> mode = GeneratedColumn<String>(
    'mode',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _studiedAtMeta = const VerificationMeta(
    'studiedAt',
  );
  @override
  late final GeneratedColumn<int> studiedAt = GeneratedColumn<int>(
    'studied_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isCorrectMeta = const VerificationMeta(
    'isCorrect',
  );
  @override
  late final GeneratedColumn<bool> isCorrect = GeneratedColumn<bool>(
    'is_correct',
    aliasedName,
    true,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_correct" IN (0, 1))',
    ),
  );
  static const VerificationMeta _selectedKeysJsonMeta = const VerificationMeta(
    'selectedKeysJson',
  );
  @override
  late final GeneratedColumn<String> selectedKeysJson = GeneratedColumn<String>(
    'selected_keys_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('[]'),
  );
  static const VerificationMeta _durationSecondsMeta = const VerificationMeta(
    'durationSeconds',
  );
  @override
  late final GeneratedColumn<int> durationSeconds = GeneratedColumn<int>(
    'duration_seconds',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _sessionIdMeta = const VerificationMeta(
    'sessionId',
  );
  @override
  late final GeneratedColumn<int> sessionId = GeneratedColumn<int>(
    'session_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    questionId,
    mode,
    studiedAt,
    isCorrect,
    selectedKeysJson,
    durationSeconds,
    sessionId,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'study_records';
  @override
  VerificationContext validateIntegrity(
    Insertable<StudyRecordRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('question_id')) {
      context.handle(
        _questionIdMeta,
        questionId.isAcceptableOrUnknown(data['question_id']!, _questionIdMeta),
      );
    } else if (isInserting) {
      context.missing(_questionIdMeta);
    }
    if (data.containsKey('mode')) {
      context.handle(
        _modeMeta,
        mode.isAcceptableOrUnknown(data['mode']!, _modeMeta),
      );
    } else if (isInserting) {
      context.missing(_modeMeta);
    }
    if (data.containsKey('studied_at')) {
      context.handle(
        _studiedAtMeta,
        studiedAt.isAcceptableOrUnknown(data['studied_at']!, _studiedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_studiedAtMeta);
    }
    if (data.containsKey('is_correct')) {
      context.handle(
        _isCorrectMeta,
        isCorrect.isAcceptableOrUnknown(data['is_correct']!, _isCorrectMeta),
      );
    }
    if (data.containsKey('selected_keys_json')) {
      context.handle(
        _selectedKeysJsonMeta,
        selectedKeysJson.isAcceptableOrUnknown(
          data['selected_keys_json']!,
          _selectedKeysJsonMeta,
        ),
      );
    }
    if (data.containsKey('duration_seconds')) {
      context.handle(
        _durationSecondsMeta,
        durationSeconds.isAcceptableOrUnknown(
          data['duration_seconds']!,
          _durationSecondsMeta,
        ),
      );
    }
    if (data.containsKey('session_id')) {
      context.handle(
        _sessionIdMeta,
        sessionId.isAcceptableOrUnknown(data['session_id']!, _sessionIdMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  StudyRecordRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return StudyRecordRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      questionId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}question_id'],
      )!,
      mode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}mode'],
      )!,
      studiedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}studied_at'],
      )!,
      isCorrect: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_correct'],
      ),
      selectedKeysJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}selected_keys_json'],
      )!,
      durationSeconds: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}duration_seconds'],
      )!,
      sessionId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}session_id'],
      ),
    );
  }

  @override
  $StudyRecordsTable createAlias(String alias) {
    return $StudyRecordsTable(attachedDatabase, alias);
  }
}

class StudyRecordRow extends DataClass implements Insertable<StudyRecordRow> {
  final int id;
  final String questionId;
  final String mode;
  final int studiedAt;
  final bool? isCorrect;
  final String selectedKeysJson;
  final int durationSeconds;
  final int? sessionId;
  const StudyRecordRow({
    required this.id,
    required this.questionId,
    required this.mode,
    required this.studiedAt,
    this.isCorrect,
    required this.selectedKeysJson,
    required this.durationSeconds,
    this.sessionId,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['question_id'] = Variable<String>(questionId);
    map['mode'] = Variable<String>(mode);
    map['studied_at'] = Variable<int>(studiedAt);
    if (!nullToAbsent || isCorrect != null) {
      map['is_correct'] = Variable<bool>(isCorrect);
    }
    map['selected_keys_json'] = Variable<String>(selectedKeysJson);
    map['duration_seconds'] = Variable<int>(durationSeconds);
    if (!nullToAbsent || sessionId != null) {
      map['session_id'] = Variable<int>(sessionId);
    }
    return map;
  }

  StudyRecordsCompanion toCompanion(bool nullToAbsent) {
    return StudyRecordsCompanion(
      id: Value(id),
      questionId: Value(questionId),
      mode: Value(mode),
      studiedAt: Value(studiedAt),
      isCorrect: isCorrect == null && nullToAbsent
          ? const Value.absent()
          : Value(isCorrect),
      selectedKeysJson: Value(selectedKeysJson),
      durationSeconds: Value(durationSeconds),
      sessionId: sessionId == null && nullToAbsent
          ? const Value.absent()
          : Value(sessionId),
    );
  }

  factory StudyRecordRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return StudyRecordRow(
      id: serializer.fromJson<int>(json['id']),
      questionId: serializer.fromJson<String>(json['questionId']),
      mode: serializer.fromJson<String>(json['mode']),
      studiedAt: serializer.fromJson<int>(json['studiedAt']),
      isCorrect: serializer.fromJson<bool?>(json['isCorrect']),
      selectedKeysJson: serializer.fromJson<String>(json['selectedKeysJson']),
      durationSeconds: serializer.fromJson<int>(json['durationSeconds']),
      sessionId: serializer.fromJson<int?>(json['sessionId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'questionId': serializer.toJson<String>(questionId),
      'mode': serializer.toJson<String>(mode),
      'studiedAt': serializer.toJson<int>(studiedAt),
      'isCorrect': serializer.toJson<bool?>(isCorrect),
      'selectedKeysJson': serializer.toJson<String>(selectedKeysJson),
      'durationSeconds': serializer.toJson<int>(durationSeconds),
      'sessionId': serializer.toJson<int?>(sessionId),
    };
  }

  StudyRecordRow copyWith({
    int? id,
    String? questionId,
    String? mode,
    int? studiedAt,
    Value<bool?> isCorrect = const Value.absent(),
    String? selectedKeysJson,
    int? durationSeconds,
    Value<int?> sessionId = const Value.absent(),
  }) => StudyRecordRow(
    id: id ?? this.id,
    questionId: questionId ?? this.questionId,
    mode: mode ?? this.mode,
    studiedAt: studiedAt ?? this.studiedAt,
    isCorrect: isCorrect.present ? isCorrect.value : this.isCorrect,
    selectedKeysJson: selectedKeysJson ?? this.selectedKeysJson,
    durationSeconds: durationSeconds ?? this.durationSeconds,
    sessionId: sessionId.present ? sessionId.value : this.sessionId,
  );
  StudyRecordRow copyWithCompanion(StudyRecordsCompanion data) {
    return StudyRecordRow(
      id: data.id.present ? data.id.value : this.id,
      questionId: data.questionId.present
          ? data.questionId.value
          : this.questionId,
      mode: data.mode.present ? data.mode.value : this.mode,
      studiedAt: data.studiedAt.present ? data.studiedAt.value : this.studiedAt,
      isCorrect: data.isCorrect.present ? data.isCorrect.value : this.isCorrect,
      selectedKeysJson: data.selectedKeysJson.present
          ? data.selectedKeysJson.value
          : this.selectedKeysJson,
      durationSeconds: data.durationSeconds.present
          ? data.durationSeconds.value
          : this.durationSeconds,
      sessionId: data.sessionId.present ? data.sessionId.value : this.sessionId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('StudyRecordRow(')
          ..write('id: $id, ')
          ..write('questionId: $questionId, ')
          ..write('mode: $mode, ')
          ..write('studiedAt: $studiedAt, ')
          ..write('isCorrect: $isCorrect, ')
          ..write('selectedKeysJson: $selectedKeysJson, ')
          ..write('durationSeconds: $durationSeconds, ')
          ..write('sessionId: $sessionId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    questionId,
    mode,
    studiedAt,
    isCorrect,
    selectedKeysJson,
    durationSeconds,
    sessionId,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is StudyRecordRow &&
          other.id == this.id &&
          other.questionId == this.questionId &&
          other.mode == this.mode &&
          other.studiedAt == this.studiedAt &&
          other.isCorrect == this.isCorrect &&
          other.selectedKeysJson == this.selectedKeysJson &&
          other.durationSeconds == this.durationSeconds &&
          other.sessionId == this.sessionId);
}

class StudyRecordsCompanion extends UpdateCompanion<StudyRecordRow> {
  final Value<int> id;
  final Value<String> questionId;
  final Value<String> mode;
  final Value<int> studiedAt;
  final Value<bool?> isCorrect;
  final Value<String> selectedKeysJson;
  final Value<int> durationSeconds;
  final Value<int?> sessionId;
  const StudyRecordsCompanion({
    this.id = const Value.absent(),
    this.questionId = const Value.absent(),
    this.mode = const Value.absent(),
    this.studiedAt = const Value.absent(),
    this.isCorrect = const Value.absent(),
    this.selectedKeysJson = const Value.absent(),
    this.durationSeconds = const Value.absent(),
    this.sessionId = const Value.absent(),
  });
  StudyRecordsCompanion.insert({
    this.id = const Value.absent(),
    required String questionId,
    required String mode,
    required int studiedAt,
    this.isCorrect = const Value.absent(),
    this.selectedKeysJson = const Value.absent(),
    this.durationSeconds = const Value.absent(),
    this.sessionId = const Value.absent(),
  }) : questionId = Value(questionId),
       mode = Value(mode),
       studiedAt = Value(studiedAt);
  static Insertable<StudyRecordRow> custom({
    Expression<int>? id,
    Expression<String>? questionId,
    Expression<String>? mode,
    Expression<int>? studiedAt,
    Expression<bool>? isCorrect,
    Expression<String>? selectedKeysJson,
    Expression<int>? durationSeconds,
    Expression<int>? sessionId,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (questionId != null) 'question_id': questionId,
      if (mode != null) 'mode': mode,
      if (studiedAt != null) 'studied_at': studiedAt,
      if (isCorrect != null) 'is_correct': isCorrect,
      if (selectedKeysJson != null) 'selected_keys_json': selectedKeysJson,
      if (durationSeconds != null) 'duration_seconds': durationSeconds,
      if (sessionId != null) 'session_id': sessionId,
    });
  }

  StudyRecordsCompanion copyWith({
    Value<int>? id,
    Value<String>? questionId,
    Value<String>? mode,
    Value<int>? studiedAt,
    Value<bool?>? isCorrect,
    Value<String>? selectedKeysJson,
    Value<int>? durationSeconds,
    Value<int?>? sessionId,
  }) {
    return StudyRecordsCompanion(
      id: id ?? this.id,
      questionId: questionId ?? this.questionId,
      mode: mode ?? this.mode,
      studiedAt: studiedAt ?? this.studiedAt,
      isCorrect: isCorrect ?? this.isCorrect,
      selectedKeysJson: selectedKeysJson ?? this.selectedKeysJson,
      durationSeconds: durationSeconds ?? this.durationSeconds,
      sessionId: sessionId ?? this.sessionId,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (questionId.present) {
      map['question_id'] = Variable<String>(questionId.value);
    }
    if (mode.present) {
      map['mode'] = Variable<String>(mode.value);
    }
    if (studiedAt.present) {
      map['studied_at'] = Variable<int>(studiedAt.value);
    }
    if (isCorrect.present) {
      map['is_correct'] = Variable<bool>(isCorrect.value);
    }
    if (selectedKeysJson.present) {
      map['selected_keys_json'] = Variable<String>(selectedKeysJson.value);
    }
    if (durationSeconds.present) {
      map['duration_seconds'] = Variable<int>(durationSeconds.value);
    }
    if (sessionId.present) {
      map['session_id'] = Variable<int>(sessionId.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('StudyRecordsCompanion(')
          ..write('id: $id, ')
          ..write('questionId: $questionId, ')
          ..write('mode: $mode, ')
          ..write('studiedAt: $studiedAt, ')
          ..write('isCorrect: $isCorrect, ')
          ..write('selectedKeysJson: $selectedKeysJson, ')
          ..write('durationSeconds: $durationSeconds, ')
          ..write('sessionId: $sessionId')
          ..write(')'))
        .toString();
  }
}

class $StudySessionsTable extends StudySessions
    with TableInfo<$StudySessionsTable, StudySessionRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $StudySessionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _modeMeta = const VerificationMeta('mode');
  @override
  late final GeneratedColumn<String> mode = GeneratedColumn<String>(
    'mode',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _scopeMeta = const VerificationMeta('scope');
  @override
  late final GeneratedColumn<String> scope = GeneratedColumn<String>(
    'scope',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _startedAtMeta = const VerificationMeta(
    'startedAt',
  );
  @override
  late final GeneratedColumn<int> startedAt = GeneratedColumn<int>(
    'started_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _endedAtMeta = const VerificationMeta(
    'endedAt',
  );
  @override
  late final GeneratedColumn<int> endedAt = GeneratedColumn<int>(
    'ended_at',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _totalQuestionsMeta = const VerificationMeta(
    'totalQuestions',
  );
  @override
  late final GeneratedColumn<int> totalQuestions = GeneratedColumn<int>(
    'total_questions',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _correctCountMeta = const VerificationMeta(
    'correctCount',
  );
  @override
  late final GeneratedColumn<int> correctCount = GeneratedColumn<int>(
    'correct_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    mode,
    scope,
    title,
    startedAt,
    endedAt,
    totalQuestions,
    correctCount,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'study_sessions';
  @override
  VerificationContext validateIntegrity(
    Insertable<StudySessionRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('mode')) {
      context.handle(
        _modeMeta,
        mode.isAcceptableOrUnknown(data['mode']!, _modeMeta),
      );
    } else if (isInserting) {
      context.missing(_modeMeta);
    }
    if (data.containsKey('scope')) {
      context.handle(
        _scopeMeta,
        scope.isAcceptableOrUnknown(data['scope']!, _scopeMeta),
      );
    } else if (isInserting) {
      context.missing(_scopeMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('started_at')) {
      context.handle(
        _startedAtMeta,
        startedAt.isAcceptableOrUnknown(data['started_at']!, _startedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_startedAtMeta);
    }
    if (data.containsKey('ended_at')) {
      context.handle(
        _endedAtMeta,
        endedAt.isAcceptableOrUnknown(data['ended_at']!, _endedAtMeta),
      );
    }
    if (data.containsKey('total_questions')) {
      context.handle(
        _totalQuestionsMeta,
        totalQuestions.isAcceptableOrUnknown(
          data['total_questions']!,
          _totalQuestionsMeta,
        ),
      );
    }
    if (data.containsKey('correct_count')) {
      context.handle(
        _correctCountMeta,
        correctCount.isAcceptableOrUnknown(
          data['correct_count']!,
          _correctCountMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  StudySessionRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return StudySessionRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      mode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}mode'],
      )!,
      scope: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}scope'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      startedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}started_at'],
      )!,
      endedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}ended_at'],
      ),
      totalQuestions: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}total_questions'],
      )!,
      correctCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}correct_count'],
      )!,
    );
  }

  @override
  $StudySessionsTable createAlias(String alias) {
    return $StudySessionsTable(attachedDatabase, alias);
  }
}

class StudySessionRow extends DataClass implements Insertable<StudySessionRow> {
  final int id;
  final String mode;
  final String scope;
  final String title;
  final int startedAt;
  final int? endedAt;
  final int totalQuestions;
  final int correctCount;
  const StudySessionRow({
    required this.id,
    required this.mode,
    required this.scope,
    required this.title,
    required this.startedAt,
    this.endedAt,
    required this.totalQuestions,
    required this.correctCount,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['mode'] = Variable<String>(mode);
    map['scope'] = Variable<String>(scope);
    map['title'] = Variable<String>(title);
    map['started_at'] = Variable<int>(startedAt);
    if (!nullToAbsent || endedAt != null) {
      map['ended_at'] = Variable<int>(endedAt);
    }
    map['total_questions'] = Variable<int>(totalQuestions);
    map['correct_count'] = Variable<int>(correctCount);
    return map;
  }

  StudySessionsCompanion toCompanion(bool nullToAbsent) {
    return StudySessionsCompanion(
      id: Value(id),
      mode: Value(mode),
      scope: Value(scope),
      title: Value(title),
      startedAt: Value(startedAt),
      endedAt: endedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(endedAt),
      totalQuestions: Value(totalQuestions),
      correctCount: Value(correctCount),
    );
  }

  factory StudySessionRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return StudySessionRow(
      id: serializer.fromJson<int>(json['id']),
      mode: serializer.fromJson<String>(json['mode']),
      scope: serializer.fromJson<String>(json['scope']),
      title: serializer.fromJson<String>(json['title']),
      startedAt: serializer.fromJson<int>(json['startedAt']),
      endedAt: serializer.fromJson<int?>(json['endedAt']),
      totalQuestions: serializer.fromJson<int>(json['totalQuestions']),
      correctCount: serializer.fromJson<int>(json['correctCount']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'mode': serializer.toJson<String>(mode),
      'scope': serializer.toJson<String>(scope),
      'title': serializer.toJson<String>(title),
      'startedAt': serializer.toJson<int>(startedAt),
      'endedAt': serializer.toJson<int?>(endedAt),
      'totalQuestions': serializer.toJson<int>(totalQuestions),
      'correctCount': serializer.toJson<int>(correctCount),
    };
  }

  StudySessionRow copyWith({
    int? id,
    String? mode,
    String? scope,
    String? title,
    int? startedAt,
    Value<int?> endedAt = const Value.absent(),
    int? totalQuestions,
    int? correctCount,
  }) => StudySessionRow(
    id: id ?? this.id,
    mode: mode ?? this.mode,
    scope: scope ?? this.scope,
    title: title ?? this.title,
    startedAt: startedAt ?? this.startedAt,
    endedAt: endedAt.present ? endedAt.value : this.endedAt,
    totalQuestions: totalQuestions ?? this.totalQuestions,
    correctCount: correctCount ?? this.correctCount,
  );
  StudySessionRow copyWithCompanion(StudySessionsCompanion data) {
    return StudySessionRow(
      id: data.id.present ? data.id.value : this.id,
      mode: data.mode.present ? data.mode.value : this.mode,
      scope: data.scope.present ? data.scope.value : this.scope,
      title: data.title.present ? data.title.value : this.title,
      startedAt: data.startedAt.present ? data.startedAt.value : this.startedAt,
      endedAt: data.endedAt.present ? data.endedAt.value : this.endedAt,
      totalQuestions: data.totalQuestions.present
          ? data.totalQuestions.value
          : this.totalQuestions,
      correctCount: data.correctCount.present
          ? data.correctCount.value
          : this.correctCount,
    );
  }

  @override
  String toString() {
    return (StringBuffer('StudySessionRow(')
          ..write('id: $id, ')
          ..write('mode: $mode, ')
          ..write('scope: $scope, ')
          ..write('title: $title, ')
          ..write('startedAt: $startedAt, ')
          ..write('endedAt: $endedAt, ')
          ..write('totalQuestions: $totalQuestions, ')
          ..write('correctCount: $correctCount')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    mode,
    scope,
    title,
    startedAt,
    endedAt,
    totalQuestions,
    correctCount,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is StudySessionRow &&
          other.id == this.id &&
          other.mode == this.mode &&
          other.scope == this.scope &&
          other.title == this.title &&
          other.startedAt == this.startedAt &&
          other.endedAt == this.endedAt &&
          other.totalQuestions == this.totalQuestions &&
          other.correctCount == this.correctCount);
}

class StudySessionsCompanion extends UpdateCompanion<StudySessionRow> {
  final Value<int> id;
  final Value<String> mode;
  final Value<String> scope;
  final Value<String> title;
  final Value<int> startedAt;
  final Value<int?> endedAt;
  final Value<int> totalQuestions;
  final Value<int> correctCount;
  const StudySessionsCompanion({
    this.id = const Value.absent(),
    this.mode = const Value.absent(),
    this.scope = const Value.absent(),
    this.title = const Value.absent(),
    this.startedAt = const Value.absent(),
    this.endedAt = const Value.absent(),
    this.totalQuestions = const Value.absent(),
    this.correctCount = const Value.absent(),
  });
  StudySessionsCompanion.insert({
    this.id = const Value.absent(),
    required String mode,
    required String scope,
    required String title,
    required int startedAt,
    this.endedAt = const Value.absent(),
    this.totalQuestions = const Value.absent(),
    this.correctCount = const Value.absent(),
  }) : mode = Value(mode),
       scope = Value(scope),
       title = Value(title),
       startedAt = Value(startedAt);
  static Insertable<StudySessionRow> custom({
    Expression<int>? id,
    Expression<String>? mode,
    Expression<String>? scope,
    Expression<String>? title,
    Expression<int>? startedAt,
    Expression<int>? endedAt,
    Expression<int>? totalQuestions,
    Expression<int>? correctCount,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (mode != null) 'mode': mode,
      if (scope != null) 'scope': scope,
      if (title != null) 'title': title,
      if (startedAt != null) 'started_at': startedAt,
      if (endedAt != null) 'ended_at': endedAt,
      if (totalQuestions != null) 'total_questions': totalQuestions,
      if (correctCount != null) 'correct_count': correctCount,
    });
  }

  StudySessionsCompanion copyWith({
    Value<int>? id,
    Value<String>? mode,
    Value<String>? scope,
    Value<String>? title,
    Value<int>? startedAt,
    Value<int?>? endedAt,
    Value<int>? totalQuestions,
    Value<int>? correctCount,
  }) {
    return StudySessionsCompanion(
      id: id ?? this.id,
      mode: mode ?? this.mode,
      scope: scope ?? this.scope,
      title: title ?? this.title,
      startedAt: startedAt ?? this.startedAt,
      endedAt: endedAt ?? this.endedAt,
      totalQuestions: totalQuestions ?? this.totalQuestions,
      correctCount: correctCount ?? this.correctCount,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (mode.present) {
      map['mode'] = Variable<String>(mode.value);
    }
    if (scope.present) {
      map['scope'] = Variable<String>(scope.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (startedAt.present) {
      map['started_at'] = Variable<int>(startedAt.value);
    }
    if (endedAt.present) {
      map['ended_at'] = Variable<int>(endedAt.value);
    }
    if (totalQuestions.present) {
      map['total_questions'] = Variable<int>(totalQuestions.value);
    }
    if (correctCount.present) {
      map['correct_count'] = Variable<int>(correctCount.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('StudySessionsCompanion(')
          ..write('id: $id, ')
          ..write('mode: $mode, ')
          ..write('scope: $scope, ')
          ..write('title: $title, ')
          ..write('startedAt: $startedAt, ')
          ..write('endedAt: $endedAt, ')
          ..write('totalQuestions: $totalQuestions, ')
          ..write('correctCount: $correctCount')
          ..write(')'))
        .toString();
  }
}

class $PackImportsTable extends PackImports
    with TableInfo<$PackImportsTable, PackImportRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PackImportsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _packIdMeta = const VerificationMeta('packId');
  @override
  late final GeneratedColumn<String> packId = GeneratedColumn<String>(
    'pack_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _versionMeta = const VerificationMeta(
    'version',
  );
  @override
  late final GeneratedColumn<int> version = GeneratedColumn<int>(
    'version',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _questionCountMeta = const VerificationMeta(
    'questionCount',
  );
  @override
  late final GeneratedColumn<int> questionCount = GeneratedColumn<int>(
    'question_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _importedAtMeta = const VerificationMeta(
    'importedAt',
  );
  @override
  late final GeneratedColumn<int> importedAt = GeneratedColumn<int>(
    'imported_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    packId,
    version,
    questionCount,
    importedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'pack_imports';
  @override
  VerificationContext validateIntegrity(
    Insertable<PackImportRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('pack_id')) {
      context.handle(
        _packIdMeta,
        packId.isAcceptableOrUnknown(data['pack_id']!, _packIdMeta),
      );
    } else if (isInserting) {
      context.missing(_packIdMeta);
    }
    if (data.containsKey('version')) {
      context.handle(
        _versionMeta,
        version.isAcceptableOrUnknown(data['version']!, _versionMeta),
      );
    } else if (isInserting) {
      context.missing(_versionMeta);
    }
    if (data.containsKey('question_count')) {
      context.handle(
        _questionCountMeta,
        questionCount.isAcceptableOrUnknown(
          data['question_count']!,
          _questionCountMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_questionCountMeta);
    }
    if (data.containsKey('imported_at')) {
      context.handle(
        _importedAtMeta,
        importedAt.isAcceptableOrUnknown(data['imported_at']!, _importedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_importedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {packId};
  @override
  PackImportRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PackImportRow(
      packId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}pack_id'],
      )!,
      version: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}version'],
      )!,
      questionCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}question_count'],
      )!,
      importedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}imported_at'],
      )!,
    );
  }

  @override
  $PackImportsTable createAlias(String alias) {
    return $PackImportsTable(attachedDatabase, alias);
  }
}

class PackImportRow extends DataClass implements Insertable<PackImportRow> {
  final String packId;
  final int version;
  final int questionCount;
  final int importedAt;
  const PackImportRow({
    required this.packId,
    required this.version,
    required this.questionCount,
    required this.importedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['pack_id'] = Variable<String>(packId);
    map['version'] = Variable<int>(version);
    map['question_count'] = Variable<int>(questionCount);
    map['imported_at'] = Variable<int>(importedAt);
    return map;
  }

  PackImportsCompanion toCompanion(bool nullToAbsent) {
    return PackImportsCompanion(
      packId: Value(packId),
      version: Value(version),
      questionCount: Value(questionCount),
      importedAt: Value(importedAt),
    );
  }

  factory PackImportRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PackImportRow(
      packId: serializer.fromJson<String>(json['packId']),
      version: serializer.fromJson<int>(json['version']),
      questionCount: serializer.fromJson<int>(json['questionCount']),
      importedAt: serializer.fromJson<int>(json['importedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'packId': serializer.toJson<String>(packId),
      'version': serializer.toJson<int>(version),
      'questionCount': serializer.toJson<int>(questionCount),
      'importedAt': serializer.toJson<int>(importedAt),
    };
  }

  PackImportRow copyWith({
    String? packId,
    int? version,
    int? questionCount,
    int? importedAt,
  }) => PackImportRow(
    packId: packId ?? this.packId,
    version: version ?? this.version,
    questionCount: questionCount ?? this.questionCount,
    importedAt: importedAt ?? this.importedAt,
  );
  PackImportRow copyWithCompanion(PackImportsCompanion data) {
    return PackImportRow(
      packId: data.packId.present ? data.packId.value : this.packId,
      version: data.version.present ? data.version.value : this.version,
      questionCount: data.questionCount.present
          ? data.questionCount.value
          : this.questionCount,
      importedAt: data.importedAt.present
          ? data.importedAt.value
          : this.importedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PackImportRow(')
          ..write('packId: $packId, ')
          ..write('version: $version, ')
          ..write('questionCount: $questionCount, ')
          ..write('importedAt: $importedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(packId, version, questionCount, importedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PackImportRow &&
          other.packId == this.packId &&
          other.version == this.version &&
          other.questionCount == this.questionCount &&
          other.importedAt == this.importedAt);
}

class PackImportsCompanion extends UpdateCompanion<PackImportRow> {
  final Value<String> packId;
  final Value<int> version;
  final Value<int> questionCount;
  final Value<int> importedAt;
  final Value<int> rowid;
  const PackImportsCompanion({
    this.packId = const Value.absent(),
    this.version = const Value.absent(),
    this.questionCount = const Value.absent(),
    this.importedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PackImportsCompanion.insert({
    required String packId,
    required int version,
    required int questionCount,
    required int importedAt,
    this.rowid = const Value.absent(),
  }) : packId = Value(packId),
       version = Value(version),
       questionCount = Value(questionCount),
       importedAt = Value(importedAt);
  static Insertable<PackImportRow> custom({
    Expression<String>? packId,
    Expression<int>? version,
    Expression<int>? questionCount,
    Expression<int>? importedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (packId != null) 'pack_id': packId,
      if (version != null) 'version': version,
      if (questionCount != null) 'question_count': questionCount,
      if (importedAt != null) 'imported_at': importedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PackImportsCompanion copyWith({
    Value<String>? packId,
    Value<int>? version,
    Value<int>? questionCount,
    Value<int>? importedAt,
    Value<int>? rowid,
  }) {
    return PackImportsCompanion(
      packId: packId ?? this.packId,
      version: version ?? this.version,
      questionCount: questionCount ?? this.questionCount,
      importedAt: importedAt ?? this.importedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (packId.present) {
      map['pack_id'] = Variable<String>(packId.value);
    }
    if (version.present) {
      map['version'] = Variable<int>(version.value);
    }
    if (questionCount.present) {
      map['question_count'] = Variable<int>(questionCount.value);
    }
    if (importedAt.present) {
      map['imported_at'] = Variable<int>(importedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PackImportsCompanion(')
          ..write('packId: $packId, ')
          ..write('version: $version, ')
          ..write('questionCount: $questionCount, ')
          ..write('importedAt: $importedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SavedTemplatesTable extends SavedTemplates
    with TableInfo<$SavedTemplatesTable, SavedTemplateRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SavedTemplatesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _templateIdMeta = const VerificationMeta(
    'templateId',
  );
  @override
  late final GeneratedColumn<String> templateId = GeneratedColumn<String>(
    'template_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _contentMeta = const VerificationMeta(
    'content',
  );
  @override
  late final GeneratedColumn<String> content = GeneratedColumn<String>(
    'content',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    templateId,
    title,
    content,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'saved_templates';
  @override
  VerificationContext validateIntegrity(
    Insertable<SavedTemplateRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('template_id')) {
      context.handle(
        _templateIdMeta,
        templateId.isAcceptableOrUnknown(data['template_id']!, _templateIdMeta),
      );
    } else if (isInserting) {
      context.missing(_templateIdMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('content')) {
      context.handle(
        _contentMeta,
        content.isAcceptableOrUnknown(data['content']!, _contentMeta),
      );
    } else if (isInserting) {
      context.missing(_contentMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SavedTemplateRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SavedTemplateRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      templateId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}template_id'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      content: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}content'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $SavedTemplatesTable createAlias(String alias) {
    return $SavedTemplatesTable(attachedDatabase, alias);
  }
}

class SavedTemplateRow extends DataClass
    implements Insertable<SavedTemplateRow> {
  final int id;
  final String templateId;
  final String title;
  final String content;
  final int updatedAt;
  const SavedTemplateRow({
    required this.id,
    required this.templateId,
    required this.title,
    required this.content,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['template_id'] = Variable<String>(templateId);
    map['title'] = Variable<String>(title);
    map['content'] = Variable<String>(content);
    map['updated_at'] = Variable<int>(updatedAt);
    return map;
  }

  SavedTemplatesCompanion toCompanion(bool nullToAbsent) {
    return SavedTemplatesCompanion(
      id: Value(id),
      templateId: Value(templateId),
      title: Value(title),
      content: Value(content),
      updatedAt: Value(updatedAt),
    );
  }

  factory SavedTemplateRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SavedTemplateRow(
      id: serializer.fromJson<int>(json['id']),
      templateId: serializer.fromJson<String>(json['templateId']),
      title: serializer.fromJson<String>(json['title']),
      content: serializer.fromJson<String>(json['content']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'templateId': serializer.toJson<String>(templateId),
      'title': serializer.toJson<String>(title),
      'content': serializer.toJson<String>(content),
      'updatedAt': serializer.toJson<int>(updatedAt),
    };
  }

  SavedTemplateRow copyWith({
    int? id,
    String? templateId,
    String? title,
    String? content,
    int? updatedAt,
  }) => SavedTemplateRow(
    id: id ?? this.id,
    templateId: templateId ?? this.templateId,
    title: title ?? this.title,
    content: content ?? this.content,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  SavedTemplateRow copyWithCompanion(SavedTemplatesCompanion data) {
    return SavedTemplateRow(
      id: data.id.present ? data.id.value : this.id,
      templateId: data.templateId.present
          ? data.templateId.value
          : this.templateId,
      title: data.title.present ? data.title.value : this.title,
      content: data.content.present ? data.content.value : this.content,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SavedTemplateRow(')
          ..write('id: $id, ')
          ..write('templateId: $templateId, ')
          ..write('title: $title, ')
          ..write('content: $content, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, templateId, title, content, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SavedTemplateRow &&
          other.id == this.id &&
          other.templateId == this.templateId &&
          other.title == this.title &&
          other.content == this.content &&
          other.updatedAt == this.updatedAt);
}

class SavedTemplatesCompanion extends UpdateCompanion<SavedTemplateRow> {
  final Value<int> id;
  final Value<String> templateId;
  final Value<String> title;
  final Value<String> content;
  final Value<int> updatedAt;
  const SavedTemplatesCompanion({
    this.id = const Value.absent(),
    this.templateId = const Value.absent(),
    this.title = const Value.absent(),
    this.content = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  SavedTemplatesCompanion.insert({
    this.id = const Value.absent(),
    required String templateId,
    required String title,
    required String content,
    required int updatedAt,
  }) : templateId = Value(templateId),
       title = Value(title),
       content = Value(content),
       updatedAt = Value(updatedAt);
  static Insertable<SavedTemplateRow> custom({
    Expression<int>? id,
    Expression<String>? templateId,
    Expression<String>? title,
    Expression<String>? content,
    Expression<int>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (templateId != null) 'template_id': templateId,
      if (title != null) 'title': title,
      if (content != null) 'content': content,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  SavedTemplatesCompanion copyWith({
    Value<int>? id,
    Value<String>? templateId,
    Value<String>? title,
    Value<String>? content,
    Value<int>? updatedAt,
  }) {
    return SavedTemplatesCompanion(
      id: id ?? this.id,
      templateId: templateId ?? this.templateId,
      title: title ?? this.title,
      content: content ?? this.content,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (templateId.present) {
      map['template_id'] = Variable<String>(templateId.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (content.present) {
      map['content'] = Variable<String>(content.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SavedTemplatesCompanion(')
          ..write('id: $id, ')
          ..write('templateId: $templateId, ')
          ..write('title: $title, ')
          ..write('content: $content, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $CategoriesTable categories = $CategoriesTable(this);
  late final $QuestionsTable questions = $QuestionsTable(this);
  late final $QuestionProgressesTable questionProgresses =
      $QuestionProgressesTable(this);
  late final $StudyRecordsTable studyRecords = $StudyRecordsTable(this);
  late final $StudySessionsTable studySessions = $StudySessionsTable(this);
  late final $PackImportsTable packImports = $PackImportsTable(this);
  late final $SavedTemplatesTable savedTemplates = $SavedTemplatesTable(this);
  late final Index questionsCategoryIdx = Index(
    'questions_category_idx',
    'CREATE INDEX questions_category_idx ON questions (category_id)',
  );
  late final Index questionsTypeIdx = Index(
    'questions_type_idx',
    'CREATE INDEX questions_type_idx ON questions (question_type)',
  );
  late final Index progressDueIdx = Index(
    'progress_due_idx',
    'CREATE INDEX progress_due_idx ON question_progresses (next_review_at)',
  );
  late final Index recordsStudiedIdx = Index(
    'records_studied_idx',
    'CREATE INDEX records_studied_idx ON study_records (studied_at)',
  );
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    categories,
    questions,
    questionProgresses,
    studyRecords,
    studySessions,
    packImports,
    savedTemplates,
    questionsCategoryIdx,
    questionsTypeIdx,
    progressDueIdx,
    recordsStudiedIdx,
  ];
}

typedef $$CategoriesTableCreateCompanionBuilder = CategoriesCompanion Function({
  required String id,
  required String name,
  required String module,
  Value<String?> parentId,
  Value<int> sortOrder,
  Value<String?> icon,
  Value<int> rowid,
});
typedef $$CategoriesTableUpdateCompanionBuilder = CategoriesCompanion Function({
  Value<String> id,
  Value<String> name,
  Value<String> module,
  Value<String?> parentId,
  Value<int> sortOrder,
  Value<String?> icon,
  Value<int> rowid,
});

class $$CategoriesTableFilterComposer
    extends Composer<_$AppDatabase, $CategoriesTable> {
  $$CategoriesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get module => $composableBuilder(
    column: $table.module,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get parentId => $composableBuilder(
    column: $table.parentId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get icon => $composableBuilder(
    column: $table.icon,
    builder: (column) => ColumnFilters(column),
  );
}

class $$CategoriesTableOrderingComposer
    extends Composer<_$AppDatabase, $CategoriesTable> {
  $$CategoriesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get module => $composableBuilder(
    column: $table.module,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get parentId => $composableBuilder(
    column: $table.parentId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get icon => $composableBuilder(
    column: $table.icon,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CategoriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $CategoriesTable> {
  $$CategoriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get module =>
      $composableBuilder(column: $table.module, builder: (column) => column);

  GeneratedColumn<String> get parentId =>
      $composableBuilder(column: $table.parentId, builder: (column) => column);

  GeneratedColumn<int> get sortOrder =>
      $composableBuilder(column: $table.sortOrder, builder: (column) => column);

  GeneratedColumn<String> get icon =>
      $composableBuilder(column: $table.icon, builder: (column) => column);
}

class $$CategoriesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CategoriesTable,
          CategoryRow,
          $$CategoriesTableFilterComposer,
          $$CategoriesTableOrderingComposer,
          $$CategoriesTableAnnotationComposer,
          $$CategoriesTableCreateCompanionBuilder,
          $$CategoriesTableUpdateCompanionBuilder,
          (
            CategoryRow,
            BaseReferences<_$AppDatabase, $CategoriesTable, CategoryRow>,
          ),
          CategoryRow,
          PrefetchHooks Function()
        > {
  $$CategoriesTableTableManager(_$AppDatabase db, $CategoriesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CategoriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CategoriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CategoriesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> module = const Value.absent(),
                Value<String?> parentId = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                Value<String?> icon = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CategoriesCompanion(
                id: id,
                name: name,
                module: module,
                parentId: parentId,
                sortOrder: sortOrder,
                icon: icon,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String name,
                required String module,
                Value<String?> parentId = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                Value<String?> icon = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CategoriesCompanion.insert(
                id: id,
                name: name,
                module: module,
                parentId: parentId,
                sortOrder: sortOrder,
                icon: icon,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$CategoriesTable, CategoryRow>(table),
                  BaseReferences<_$AppDatabase, $CategoriesTable, CategoryRow>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$CategoriesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CategoriesTable,
      CategoryRow,
      $$CategoriesTableFilterComposer,
      $$CategoriesTableOrderingComposer,
      $$CategoriesTableAnnotationComposer,
      $$CategoriesTableCreateCompanionBuilder,
      $$CategoriesTableUpdateCompanionBuilder,
      (
        CategoryRow,
        BaseReferences<_$AppDatabase, $CategoriesTable, CategoryRow>,
      ),
      CategoryRow,
      PrefetchHooks Function()
    >;
typedef $$QuestionsTableCreateCompanionBuilder = QuestionsCompanion Function({
  required String id,
  required String title,
  required String categoryId,
  Value<String?> subCategoryId,
  Value<String?> knowledgePoint,
  required String questionType,
  Value<int> difficulty,
  Value<int> frequency,
  Value<String> tagsJson,
  required String question,
  Value<String> optionsJson,
  Value<String?> answerText,
  Value<String> answerKeysJson,
  Value<String?> analysis,
  Value<String> keyPointsJson,
  Value<String?> mnemonic,
  Value<String?> interviewAnswer,
  Value<String?> code,
  Value<String?> scenarioBackground,
  Value<String?> recommendedSolution,
  Value<String?> theoryReference,
  Value<String> relatedQuestionsJson,
  required String sourceName,
  Value<String?> sourceUrl,
  required String sourceType,
  Value<String?> applicableVersion,
  Value<String?> sourceDate,
  Value<String?> verifiedAt,
  required String reviewStatus,
  Value<String?> projectType,
  Value<String?> projectScale,
  Value<String?> projectStage,
  Value<String?> constraints,
  Value<String?> projectRoles,
  Value<String?> expectedActions,
  Value<String?> managementDomain,
  Value<String?> riskAnalysis,
  Value<String?> practicalTips,
  required String packId,
  Value<int> rowid,
});
typedef $$QuestionsTableUpdateCompanionBuilder = QuestionsCompanion Function({
  Value<String> id,
  Value<String> title,
  Value<String> categoryId,
  Value<String?> subCategoryId,
  Value<String?> knowledgePoint,
  Value<String> questionType,
  Value<int> difficulty,
  Value<int> frequency,
  Value<String> tagsJson,
  Value<String> question,
  Value<String> optionsJson,
  Value<String?> answerText,
  Value<String> answerKeysJson,
  Value<String?> analysis,
  Value<String> keyPointsJson,
  Value<String?> mnemonic,
  Value<String?> interviewAnswer,
  Value<String?> code,
  Value<String?> scenarioBackground,
  Value<String?> recommendedSolution,
  Value<String?> theoryReference,
  Value<String> relatedQuestionsJson,
  Value<String> sourceName,
  Value<String?> sourceUrl,
  Value<String> sourceType,
  Value<String?> applicableVersion,
  Value<String?> sourceDate,
  Value<String?> verifiedAt,
  Value<String> reviewStatus,
  Value<String?> projectType,
  Value<String?> projectScale,
  Value<String?> projectStage,
  Value<String?> constraints,
  Value<String?> projectRoles,
  Value<String?> expectedActions,
  Value<String?> managementDomain,
  Value<String?> riskAnalysis,
  Value<String?> practicalTips,
  Value<String> packId,
  Value<int> rowid,
});

class $$QuestionsTableFilterComposer
    extends Composer<_$AppDatabase, $QuestionsTable> {
  $$QuestionsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get categoryId => $composableBuilder(
    column: $table.categoryId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get subCategoryId => $composableBuilder(
    column: $table.subCategoryId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get knowledgePoint => $composableBuilder(
    column: $table.knowledgePoint,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get questionType => $composableBuilder(
    column: $table.questionType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get difficulty => $composableBuilder(
    column: $table.difficulty,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get frequency => $composableBuilder(
    column: $table.frequency,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tagsJson => $composableBuilder(
    column: $table.tagsJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get question => $composableBuilder(
    column: $table.question,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get optionsJson => $composableBuilder(
    column: $table.optionsJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get answerText => $composableBuilder(
    column: $table.answerText,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get answerKeysJson => $composableBuilder(
    column: $table.answerKeysJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get analysis => $composableBuilder(
    column: $table.analysis,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get keyPointsJson => $composableBuilder(
    column: $table.keyPointsJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get mnemonic => $composableBuilder(
    column: $table.mnemonic,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get interviewAnswer => $composableBuilder(
    column: $table.interviewAnswer,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get code => $composableBuilder(
    column: $table.code,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get scenarioBackground => $composableBuilder(
    column: $table.scenarioBackground,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get recommendedSolution => $composableBuilder(
    column: $table.recommendedSolution,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get theoryReference => $composableBuilder(
    column: $table.theoryReference,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get relatedQuestionsJson => $composableBuilder(
    column: $table.relatedQuestionsJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sourceName => $composableBuilder(
    column: $table.sourceName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sourceUrl => $composableBuilder(
    column: $table.sourceUrl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sourceType => $composableBuilder(
    column: $table.sourceType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get applicableVersion => $composableBuilder(
    column: $table.applicableVersion,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sourceDate => $composableBuilder(
    column: $table.sourceDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get verifiedAt => $composableBuilder(
    column: $table.verifiedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get reviewStatus => $composableBuilder(
    column: $table.reviewStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get projectType => $composableBuilder(
    column: $table.projectType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get projectScale => $composableBuilder(
    column: $table.projectScale,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get projectStage => $composableBuilder(
    column: $table.projectStage,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get constraints => $composableBuilder(
    column: $table.constraints,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get projectRoles => $composableBuilder(
    column: $table.projectRoles,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get expectedActions => $composableBuilder(
    column: $table.expectedActions,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get managementDomain => $composableBuilder(
    column: $table.managementDomain,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get riskAnalysis => $composableBuilder(
    column: $table.riskAnalysis,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get practicalTips => $composableBuilder(
    column: $table.practicalTips,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get packId => $composableBuilder(
    column: $table.packId,
    builder: (column) => ColumnFilters(column),
  );
}

class $$QuestionsTableOrderingComposer
    extends Composer<_$AppDatabase, $QuestionsTable> {
  $$QuestionsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get categoryId => $composableBuilder(
    column: $table.categoryId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get subCategoryId => $composableBuilder(
    column: $table.subCategoryId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get knowledgePoint => $composableBuilder(
    column: $table.knowledgePoint,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get questionType => $composableBuilder(
    column: $table.questionType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get difficulty => $composableBuilder(
    column: $table.difficulty,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get frequency => $composableBuilder(
    column: $table.frequency,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tagsJson => $composableBuilder(
    column: $table.tagsJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get question => $composableBuilder(
    column: $table.question,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get optionsJson => $composableBuilder(
    column: $table.optionsJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get answerText => $composableBuilder(
    column: $table.answerText,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get answerKeysJson => $composableBuilder(
    column: $table.answerKeysJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get analysis => $composableBuilder(
    column: $table.analysis,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get keyPointsJson => $composableBuilder(
    column: $table.keyPointsJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get mnemonic => $composableBuilder(
    column: $table.mnemonic,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get interviewAnswer => $composableBuilder(
    column: $table.interviewAnswer,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get code => $composableBuilder(
    column: $table.code,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get scenarioBackground => $composableBuilder(
    column: $table.scenarioBackground,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get recommendedSolution => $composableBuilder(
    column: $table.recommendedSolution,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get theoryReference => $composableBuilder(
    column: $table.theoryReference,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get relatedQuestionsJson => $composableBuilder(
    column: $table.relatedQuestionsJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sourceName => $composableBuilder(
    column: $table.sourceName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sourceUrl => $composableBuilder(
    column: $table.sourceUrl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sourceType => $composableBuilder(
    column: $table.sourceType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get applicableVersion => $composableBuilder(
    column: $table.applicableVersion,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sourceDate => $composableBuilder(
    column: $table.sourceDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get verifiedAt => $composableBuilder(
    column: $table.verifiedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get reviewStatus => $composableBuilder(
    column: $table.reviewStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get projectType => $composableBuilder(
    column: $table.projectType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get projectScale => $composableBuilder(
    column: $table.projectScale,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get projectStage => $composableBuilder(
    column: $table.projectStage,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get constraints => $composableBuilder(
    column: $table.constraints,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get projectRoles => $composableBuilder(
    column: $table.projectRoles,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get expectedActions => $composableBuilder(
    column: $table.expectedActions,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get managementDomain => $composableBuilder(
    column: $table.managementDomain,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get riskAnalysis => $composableBuilder(
    column: $table.riskAnalysis,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get practicalTips => $composableBuilder(
    column: $table.practicalTips,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get packId => $composableBuilder(
    column: $table.packId,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$QuestionsTableAnnotationComposer
    extends Composer<_$AppDatabase, $QuestionsTable> {
  $$QuestionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get categoryId => $composableBuilder(
    column: $table.categoryId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get subCategoryId => $composableBuilder(
    column: $table.subCategoryId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get knowledgePoint => $composableBuilder(
    column: $table.knowledgePoint,
    builder: (column) => column,
  );

  GeneratedColumn<String> get questionType => $composableBuilder(
    column: $table.questionType,
    builder: (column) => column,
  );

  GeneratedColumn<int> get difficulty => $composableBuilder(
    column: $table.difficulty,
    builder: (column) => column,
  );

  GeneratedColumn<int> get frequency =>
      $composableBuilder(column: $table.frequency, builder: (column) => column);

  GeneratedColumn<String> get tagsJson =>
      $composableBuilder(column: $table.tagsJson, builder: (column) => column);

  GeneratedColumn<String> get question =>
      $composableBuilder(column: $table.question, builder: (column) => column);

  GeneratedColumn<String> get optionsJson => $composableBuilder(
    column: $table.optionsJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get answerText => $composableBuilder(
    column: $table.answerText,
    builder: (column) => column,
  );

  GeneratedColumn<String> get answerKeysJson => $composableBuilder(
    column: $table.answerKeysJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get analysis =>
      $composableBuilder(column: $table.analysis, builder: (column) => column);

  GeneratedColumn<String> get keyPointsJson => $composableBuilder(
    column: $table.keyPointsJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get mnemonic =>
      $composableBuilder(column: $table.mnemonic, builder: (column) => column);

  GeneratedColumn<String> get interviewAnswer => $composableBuilder(
    column: $table.interviewAnswer,
    builder: (column) => column,
  );

  GeneratedColumn<String> get code =>
      $composableBuilder(column: $table.code, builder: (column) => column);

  GeneratedColumn<String> get scenarioBackground => $composableBuilder(
    column: $table.scenarioBackground,
    builder: (column) => column,
  );

  GeneratedColumn<String> get recommendedSolution => $composableBuilder(
    column: $table.recommendedSolution,
    builder: (column) => column,
  );

  GeneratedColumn<String> get theoryReference => $composableBuilder(
    column: $table.theoryReference,
    builder: (column) => column,
  );

  GeneratedColumn<String> get relatedQuestionsJson => $composableBuilder(
    column: $table.relatedQuestionsJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get sourceName => $composableBuilder(
    column: $table.sourceName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get sourceUrl =>
      $composableBuilder(column: $table.sourceUrl, builder: (column) => column);

  GeneratedColumn<String> get sourceType => $composableBuilder(
    column: $table.sourceType,
    builder: (column) => column,
  );

  GeneratedColumn<String> get applicableVersion => $composableBuilder(
    column: $table.applicableVersion,
    builder: (column) => column,
  );

  GeneratedColumn<String> get sourceDate => $composableBuilder(
    column: $table.sourceDate,
    builder: (column) => column,
  );

  GeneratedColumn<String> get verifiedAt => $composableBuilder(
    column: $table.verifiedAt,
    builder: (column) => column,
  );

  GeneratedColumn<String> get reviewStatus => $composableBuilder(
    column: $table.reviewStatus,
    builder: (column) => column,
  );

  GeneratedColumn<String> get projectType => $composableBuilder(
    column: $table.projectType,
    builder: (column) => column,
  );

  GeneratedColumn<String> get projectScale => $composableBuilder(
    column: $table.projectScale,
    builder: (column) => column,
  );

  GeneratedColumn<String> get projectStage => $composableBuilder(
    column: $table.projectStage,
    builder: (column) => column,
  );

  GeneratedColumn<String> get constraints => $composableBuilder(
    column: $table.constraints,
    builder: (column) => column,
  );

  GeneratedColumn<String> get projectRoles => $composableBuilder(
    column: $table.projectRoles,
    builder: (column) => column,
  );

  GeneratedColumn<String> get expectedActions => $composableBuilder(
    column: $table.expectedActions,
    builder: (column) => column,
  );

  GeneratedColumn<String> get managementDomain => $composableBuilder(
    column: $table.managementDomain,
    builder: (column) => column,
  );

  GeneratedColumn<String> get riskAnalysis => $composableBuilder(
    column: $table.riskAnalysis,
    builder: (column) => column,
  );

  GeneratedColumn<String> get practicalTips => $composableBuilder(
    column: $table.practicalTips,
    builder: (column) => column,
  );

  GeneratedColumn<String> get packId =>
      $composableBuilder(column: $table.packId, builder: (column) => column);
}

class $$QuestionsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $QuestionsTable,
          QuestionRow,
          $$QuestionsTableFilterComposer,
          $$QuestionsTableOrderingComposer,
          $$QuestionsTableAnnotationComposer,
          $$QuestionsTableCreateCompanionBuilder,
          $$QuestionsTableUpdateCompanionBuilder,
          (
            QuestionRow,
            BaseReferences<_$AppDatabase, $QuestionsTable, QuestionRow>,
          ),
          QuestionRow,
          PrefetchHooks Function()
        > {
  $$QuestionsTableTableManager(_$AppDatabase db, $QuestionsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$QuestionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$QuestionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$QuestionsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String> categoryId = const Value.absent(),
                Value<String?> subCategoryId = const Value.absent(),
                Value<String?> knowledgePoint = const Value.absent(),
                Value<String> questionType = const Value.absent(),
                Value<int> difficulty = const Value.absent(),
                Value<int> frequency = const Value.absent(),
                Value<String> tagsJson = const Value.absent(),
                Value<String> question = const Value.absent(),
                Value<String> optionsJson = const Value.absent(),
                Value<String?> answerText = const Value.absent(),
                Value<String> answerKeysJson = const Value.absent(),
                Value<String?> analysis = const Value.absent(),
                Value<String> keyPointsJson = const Value.absent(),
                Value<String?> mnemonic = const Value.absent(),
                Value<String?> interviewAnswer = const Value.absent(),
                Value<String?> code = const Value.absent(),
                Value<String?> scenarioBackground = const Value.absent(),
                Value<String?> recommendedSolution = const Value.absent(),
                Value<String?> theoryReference = const Value.absent(),
                Value<String> relatedQuestionsJson = const Value.absent(),
                Value<String> sourceName = const Value.absent(),
                Value<String?> sourceUrl = const Value.absent(),
                Value<String> sourceType = const Value.absent(),
                Value<String?> applicableVersion = const Value.absent(),
                Value<String?> sourceDate = const Value.absent(),
                Value<String?> verifiedAt = const Value.absent(),
                Value<String> reviewStatus = const Value.absent(),
                Value<String?> projectType = const Value.absent(),
                Value<String?> projectScale = const Value.absent(),
                Value<String?> projectStage = const Value.absent(),
                Value<String?> constraints = const Value.absent(),
                Value<String?> projectRoles = const Value.absent(),
                Value<String?> expectedActions = const Value.absent(),
                Value<String?> managementDomain = const Value.absent(),
                Value<String?> riskAnalysis = const Value.absent(),
                Value<String?> practicalTips = const Value.absent(),
                Value<String> packId = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => QuestionsCompanion(
                id: id,
                title: title,
                categoryId: categoryId,
                subCategoryId: subCategoryId,
                knowledgePoint: knowledgePoint,
                questionType: questionType,
                difficulty: difficulty,
                frequency: frequency,
                tagsJson: tagsJson,
                question: question,
                optionsJson: optionsJson,
                answerText: answerText,
                answerKeysJson: answerKeysJson,
                analysis: analysis,
                keyPointsJson: keyPointsJson,
                mnemonic: mnemonic,
                interviewAnswer: interviewAnswer,
                code: code,
                scenarioBackground: scenarioBackground,
                recommendedSolution: recommendedSolution,
                theoryReference: theoryReference,
                relatedQuestionsJson: relatedQuestionsJson,
                sourceName: sourceName,
                sourceUrl: sourceUrl,
                sourceType: sourceType,
                applicableVersion: applicableVersion,
                sourceDate: sourceDate,
                verifiedAt: verifiedAt,
                reviewStatus: reviewStatus,
                projectType: projectType,
                projectScale: projectScale,
                projectStage: projectStage,
                constraints: constraints,
                projectRoles: projectRoles,
                expectedActions: expectedActions,
                managementDomain: managementDomain,
                riskAnalysis: riskAnalysis,
                practicalTips: practicalTips,
                packId: packId,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String title,
                required String categoryId,
                Value<String?> subCategoryId = const Value.absent(),
                Value<String?> knowledgePoint = const Value.absent(),
                required String questionType,
                Value<int> difficulty = const Value.absent(),
                Value<int> frequency = const Value.absent(),
                Value<String> tagsJson = const Value.absent(),
                required String question,
                Value<String> optionsJson = const Value.absent(),
                Value<String?> answerText = const Value.absent(),
                Value<String> answerKeysJson = const Value.absent(),
                Value<String?> analysis = const Value.absent(),
                Value<String> keyPointsJson = const Value.absent(),
                Value<String?> mnemonic = const Value.absent(),
                Value<String?> interviewAnswer = const Value.absent(),
                Value<String?> code = const Value.absent(),
                Value<String?> scenarioBackground = const Value.absent(),
                Value<String?> recommendedSolution = const Value.absent(),
                Value<String?> theoryReference = const Value.absent(),
                Value<String> relatedQuestionsJson = const Value.absent(),
                required String sourceName,
                Value<String?> sourceUrl = const Value.absent(),
                required String sourceType,
                Value<String?> applicableVersion = const Value.absent(),
                Value<String?> sourceDate = const Value.absent(),
                Value<String?> verifiedAt = const Value.absent(),
                required String reviewStatus,
                Value<String?> projectType = const Value.absent(),
                Value<String?> projectScale = const Value.absent(),
                Value<String?> projectStage = const Value.absent(),
                Value<String?> constraints = const Value.absent(),
                Value<String?> projectRoles = const Value.absent(),
                Value<String?> expectedActions = const Value.absent(),
                Value<String?> managementDomain = const Value.absent(),
                Value<String?> riskAnalysis = const Value.absent(),
                Value<String?> practicalTips = const Value.absent(),
                required String packId,
                Value<int> rowid = const Value.absent(),
              }) => QuestionsCompanion.insert(
                id: id,
                title: title,
                categoryId: categoryId,
                subCategoryId: subCategoryId,
                knowledgePoint: knowledgePoint,
                questionType: questionType,
                difficulty: difficulty,
                frequency: frequency,
                tagsJson: tagsJson,
                question: question,
                optionsJson: optionsJson,
                answerText: answerText,
                answerKeysJson: answerKeysJson,
                analysis: analysis,
                keyPointsJson: keyPointsJson,
                mnemonic: mnemonic,
                interviewAnswer: interviewAnswer,
                code: code,
                scenarioBackground: scenarioBackground,
                recommendedSolution: recommendedSolution,
                theoryReference: theoryReference,
                relatedQuestionsJson: relatedQuestionsJson,
                sourceName: sourceName,
                sourceUrl: sourceUrl,
                sourceType: sourceType,
                applicableVersion: applicableVersion,
                sourceDate: sourceDate,
                verifiedAt: verifiedAt,
                reviewStatus: reviewStatus,
                projectType: projectType,
                projectScale: projectScale,
                projectStage: projectStage,
                constraints: constraints,
                projectRoles: projectRoles,
                expectedActions: expectedActions,
                managementDomain: managementDomain,
                riskAnalysis: riskAnalysis,
                practicalTips: practicalTips,
                packId: packId,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$QuestionsTable, QuestionRow>(table),
                  BaseReferences<_$AppDatabase, $QuestionsTable, QuestionRow>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$QuestionsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $QuestionsTable,
      QuestionRow,
      $$QuestionsTableFilterComposer,
      $$QuestionsTableOrderingComposer,
      $$QuestionsTableAnnotationComposer,
      $$QuestionsTableCreateCompanionBuilder,
      $$QuestionsTableUpdateCompanionBuilder,
      (
        QuestionRow,
        BaseReferences<_$AppDatabase, $QuestionsTable, QuestionRow>,
      ),
      QuestionRow,
      PrefetchHooks Function()
    >;
typedef $$QuestionProgressesTableCreateCompanionBuilder =
    QuestionProgressesCompanion Function({
      required String questionId,
      Value<String> mastery,
      Value<double> easeFactor,
      Value<int> intervalDays,
      Value<int> repetitions,
      Value<int?> nextReviewAt,
      Value<int?> lastReviewedAt,
      Value<int> correctCount,
      Value<int> wrongCount,
      Value<bool> isFavorite,
      Value<bool> inWrongBook,
      Value<int?> lastStudiedAt,
      Value<int> rowid,
    });
typedef $$QuestionProgressesTableUpdateCompanionBuilder =
    QuestionProgressesCompanion Function({
      Value<String> questionId,
      Value<String> mastery,
      Value<double> easeFactor,
      Value<int> intervalDays,
      Value<int> repetitions,
      Value<int?> nextReviewAt,
      Value<int?> lastReviewedAt,
      Value<int> correctCount,
      Value<int> wrongCount,
      Value<bool> isFavorite,
      Value<bool> inWrongBook,
      Value<int?> lastStudiedAt,
      Value<int> rowid,
    });

class $$QuestionProgressesTableFilterComposer
    extends Composer<_$AppDatabase, $QuestionProgressesTable> {
  $$QuestionProgressesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get questionId => $composableBuilder(
    column: $table.questionId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get mastery => $composableBuilder(
    column: $table.mastery,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get easeFactor => $composableBuilder(
    column: $table.easeFactor,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get intervalDays => $composableBuilder(
    column: $table.intervalDays,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get repetitions => $composableBuilder(
    column: $table.repetitions,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get nextReviewAt => $composableBuilder(
    column: $table.nextReviewAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get lastReviewedAt => $composableBuilder(
    column: $table.lastReviewedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get correctCount => $composableBuilder(
    column: $table.correctCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get wrongCount => $composableBuilder(
    column: $table.wrongCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isFavorite => $composableBuilder(
    column: $table.isFavorite,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get inWrongBook => $composableBuilder(
    column: $table.inWrongBook,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get lastStudiedAt => $composableBuilder(
    column: $table.lastStudiedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$QuestionProgressesTableOrderingComposer
    extends Composer<_$AppDatabase, $QuestionProgressesTable> {
  $$QuestionProgressesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get questionId => $composableBuilder(
    column: $table.questionId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get mastery => $composableBuilder(
    column: $table.mastery,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get easeFactor => $composableBuilder(
    column: $table.easeFactor,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get intervalDays => $composableBuilder(
    column: $table.intervalDays,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get repetitions => $composableBuilder(
    column: $table.repetitions,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get nextReviewAt => $composableBuilder(
    column: $table.nextReviewAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get lastReviewedAt => $composableBuilder(
    column: $table.lastReviewedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get correctCount => $composableBuilder(
    column: $table.correctCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get wrongCount => $composableBuilder(
    column: $table.wrongCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isFavorite => $composableBuilder(
    column: $table.isFavorite,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get inWrongBook => $composableBuilder(
    column: $table.inWrongBook,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get lastStudiedAt => $composableBuilder(
    column: $table.lastStudiedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$QuestionProgressesTableAnnotationComposer
    extends Composer<_$AppDatabase, $QuestionProgressesTable> {
  $$QuestionProgressesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get questionId => $composableBuilder(
    column: $table.questionId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get mastery =>
      $composableBuilder(column: $table.mastery, builder: (column) => column);

  GeneratedColumn<double> get easeFactor => $composableBuilder(
    column: $table.easeFactor,
    builder: (column) => column,
  );

  GeneratedColumn<int> get intervalDays => $composableBuilder(
    column: $table.intervalDays,
    builder: (column) => column,
  );

  GeneratedColumn<int> get repetitions => $composableBuilder(
    column: $table.repetitions,
    builder: (column) => column,
  );

  GeneratedColumn<int> get nextReviewAt => $composableBuilder(
    column: $table.nextReviewAt,
    builder: (column) => column,
  );

  GeneratedColumn<int> get lastReviewedAt => $composableBuilder(
    column: $table.lastReviewedAt,
    builder: (column) => column,
  );

  GeneratedColumn<int> get correctCount => $composableBuilder(
    column: $table.correctCount,
    builder: (column) => column,
  );

  GeneratedColumn<int> get wrongCount => $composableBuilder(
    column: $table.wrongCount,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isFavorite => $composableBuilder(
    column: $table.isFavorite,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get inWrongBook => $composableBuilder(
    column: $table.inWrongBook,
    builder: (column) => column,
  );

  GeneratedColumn<int> get lastStudiedAt => $composableBuilder(
    column: $table.lastStudiedAt,
    builder: (column) => column,
  );
}

class $$QuestionProgressesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $QuestionProgressesTable,
          ProgressRow,
          $$QuestionProgressesTableFilterComposer,
          $$QuestionProgressesTableOrderingComposer,
          $$QuestionProgressesTableAnnotationComposer,
          $$QuestionProgressesTableCreateCompanionBuilder,
          $$QuestionProgressesTableUpdateCompanionBuilder,
          (
            ProgressRow,
            BaseReferences<
              _$AppDatabase,
              $QuestionProgressesTable,
              ProgressRow
            >,
          ),
          ProgressRow,
          PrefetchHooks Function()
        > {
  $$QuestionProgressesTableTableManager(
    _$AppDatabase db,
    $QuestionProgressesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$QuestionProgressesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$QuestionProgressesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$QuestionProgressesTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> questionId = const Value.absent(),
                Value<String> mastery = const Value.absent(),
                Value<double> easeFactor = const Value.absent(),
                Value<int> intervalDays = const Value.absent(),
                Value<int> repetitions = const Value.absent(),
                Value<int?> nextReviewAt = const Value.absent(),
                Value<int?> lastReviewedAt = const Value.absent(),
                Value<int> correctCount = const Value.absent(),
                Value<int> wrongCount = const Value.absent(),
                Value<bool> isFavorite = const Value.absent(),
                Value<bool> inWrongBook = const Value.absent(),
                Value<int?> lastStudiedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => QuestionProgressesCompanion(
                questionId: questionId,
                mastery: mastery,
                easeFactor: easeFactor,
                intervalDays: intervalDays,
                repetitions: repetitions,
                nextReviewAt: nextReviewAt,
                lastReviewedAt: lastReviewedAt,
                correctCount: correctCount,
                wrongCount: wrongCount,
                isFavorite: isFavorite,
                inWrongBook: inWrongBook,
                lastStudiedAt: lastStudiedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String questionId,
                Value<String> mastery = const Value.absent(),
                Value<double> easeFactor = const Value.absent(),
                Value<int> intervalDays = const Value.absent(),
                Value<int> repetitions = const Value.absent(),
                Value<int?> nextReviewAt = const Value.absent(),
                Value<int?> lastReviewedAt = const Value.absent(),
                Value<int> correctCount = const Value.absent(),
                Value<int> wrongCount = const Value.absent(),
                Value<bool> isFavorite = const Value.absent(),
                Value<bool> inWrongBook = const Value.absent(),
                Value<int?> lastStudiedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => QuestionProgressesCompanion.insert(
                questionId: questionId,
                mastery: mastery,
                easeFactor: easeFactor,
                intervalDays: intervalDays,
                repetitions: repetitions,
                nextReviewAt: nextReviewAt,
                lastReviewedAt: lastReviewedAt,
                correctCount: correctCount,
                wrongCount: wrongCount,
                isFavorite: isFavorite,
                inWrongBook: inWrongBook,
                lastStudiedAt: lastStudiedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$QuestionProgressesTable, ProgressRow>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $QuestionProgressesTable,
                    ProgressRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$QuestionProgressesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $QuestionProgressesTable,
      ProgressRow,
      $$QuestionProgressesTableFilterComposer,
      $$QuestionProgressesTableOrderingComposer,
      $$QuestionProgressesTableAnnotationComposer,
      $$QuestionProgressesTableCreateCompanionBuilder,
      $$QuestionProgressesTableUpdateCompanionBuilder,
      (
        ProgressRow,
        BaseReferences<_$AppDatabase, $QuestionProgressesTable, ProgressRow>,
      ),
      ProgressRow,
      PrefetchHooks Function()
    >;
typedef $$StudyRecordsTableCreateCompanionBuilder =
    StudyRecordsCompanion Function({
      Value<int> id,
      required String questionId,
      required String mode,
      required int studiedAt,
      Value<bool?> isCorrect,
      Value<String> selectedKeysJson,
      Value<int> durationSeconds,
      Value<int?> sessionId,
    });
typedef $$StudyRecordsTableUpdateCompanionBuilder =
    StudyRecordsCompanion Function({
      Value<int> id,
      Value<String> questionId,
      Value<String> mode,
      Value<int> studiedAt,
      Value<bool?> isCorrect,
      Value<String> selectedKeysJson,
      Value<int> durationSeconds,
      Value<int?> sessionId,
    });

class $$StudyRecordsTableFilterComposer
    extends Composer<_$AppDatabase, $StudyRecordsTable> {
  $$StudyRecordsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get questionId => $composableBuilder(
    column: $table.questionId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get mode => $composableBuilder(
    column: $table.mode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get studiedAt => $composableBuilder(
    column: $table.studiedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isCorrect => $composableBuilder(
    column: $table.isCorrect,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get selectedKeysJson => $composableBuilder(
    column: $table.selectedKeysJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get durationSeconds => $composableBuilder(
    column: $table.durationSeconds,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sessionId => $composableBuilder(
    column: $table.sessionId,
    builder: (column) => ColumnFilters(column),
  );
}

class $$StudyRecordsTableOrderingComposer
    extends Composer<_$AppDatabase, $StudyRecordsTable> {
  $$StudyRecordsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get questionId => $composableBuilder(
    column: $table.questionId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get mode => $composableBuilder(
    column: $table.mode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get studiedAt => $composableBuilder(
    column: $table.studiedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isCorrect => $composableBuilder(
    column: $table.isCorrect,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get selectedKeysJson => $composableBuilder(
    column: $table.selectedKeysJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get durationSeconds => $composableBuilder(
    column: $table.durationSeconds,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sessionId => $composableBuilder(
    column: $table.sessionId,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$StudyRecordsTableAnnotationComposer
    extends Composer<_$AppDatabase, $StudyRecordsTable> {
  $$StudyRecordsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get questionId => $composableBuilder(
    column: $table.questionId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get mode =>
      $composableBuilder(column: $table.mode, builder: (column) => column);

  GeneratedColumn<int> get studiedAt =>
      $composableBuilder(column: $table.studiedAt, builder: (column) => column);

  GeneratedColumn<bool> get isCorrect =>
      $composableBuilder(column: $table.isCorrect, builder: (column) => column);

  GeneratedColumn<String> get selectedKeysJson => $composableBuilder(
    column: $table.selectedKeysJson,
    builder: (column) => column,
  );

  GeneratedColumn<int> get durationSeconds => $composableBuilder(
    column: $table.durationSeconds,
    builder: (column) => column,
  );

  GeneratedColumn<int> get sessionId =>
      $composableBuilder(column: $table.sessionId, builder: (column) => column);
}

class $$StudyRecordsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $StudyRecordsTable,
          StudyRecordRow,
          $$StudyRecordsTableFilterComposer,
          $$StudyRecordsTableOrderingComposer,
          $$StudyRecordsTableAnnotationComposer,
          $$StudyRecordsTableCreateCompanionBuilder,
          $$StudyRecordsTableUpdateCompanionBuilder,
          (
            StudyRecordRow,
            BaseReferences<_$AppDatabase, $StudyRecordsTable, StudyRecordRow>,
          ),
          StudyRecordRow,
          PrefetchHooks Function()
        > {
  $$StudyRecordsTableTableManager(_$AppDatabase db, $StudyRecordsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$StudyRecordsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$StudyRecordsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$StudyRecordsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> questionId = const Value.absent(),
                Value<String> mode = const Value.absent(),
                Value<int> studiedAt = const Value.absent(),
                Value<bool?> isCorrect = const Value.absent(),
                Value<String> selectedKeysJson = const Value.absent(),
                Value<int> durationSeconds = const Value.absent(),
                Value<int?> sessionId = const Value.absent(),
              }) => StudyRecordsCompanion(
                id: id,
                questionId: questionId,
                mode: mode,
                studiedAt: studiedAt,
                isCorrect: isCorrect,
                selectedKeysJson: selectedKeysJson,
                durationSeconds: durationSeconds,
                sessionId: sessionId,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String questionId,
                required String mode,
                required int studiedAt,
                Value<bool?> isCorrect = const Value.absent(),
                Value<String> selectedKeysJson = const Value.absent(),
                Value<int> durationSeconds = const Value.absent(),
                Value<int?> sessionId = const Value.absent(),
              }) => StudyRecordsCompanion.insert(
                id: id,
                questionId: questionId,
                mode: mode,
                studiedAt: studiedAt,
                isCorrect: isCorrect,
                selectedKeysJson: selectedKeysJson,
                durationSeconds: durationSeconds,
                sessionId: sessionId,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$StudyRecordsTable, StudyRecordRow>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $StudyRecordsTable,
                    StudyRecordRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$StudyRecordsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $StudyRecordsTable,
      StudyRecordRow,
      $$StudyRecordsTableFilterComposer,
      $$StudyRecordsTableOrderingComposer,
      $$StudyRecordsTableAnnotationComposer,
      $$StudyRecordsTableCreateCompanionBuilder,
      $$StudyRecordsTableUpdateCompanionBuilder,
      (
        StudyRecordRow,
        BaseReferences<_$AppDatabase, $StudyRecordsTable, StudyRecordRow>,
      ),
      StudyRecordRow,
      PrefetchHooks Function()
    >;
typedef $$StudySessionsTableCreateCompanionBuilder =
    StudySessionsCompanion Function({
      Value<int> id,
      required String mode,
      required String scope,
      required String title,
      required int startedAt,
      Value<int?> endedAt,
      Value<int> totalQuestions,
      Value<int> correctCount,
    });
typedef $$StudySessionsTableUpdateCompanionBuilder =
    StudySessionsCompanion Function({
      Value<int> id,
      Value<String> mode,
      Value<String> scope,
      Value<String> title,
      Value<int> startedAt,
      Value<int?> endedAt,
      Value<int> totalQuestions,
      Value<int> correctCount,
    });

class $$StudySessionsTableFilterComposer
    extends Composer<_$AppDatabase, $StudySessionsTable> {
  $$StudySessionsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get mode => $composableBuilder(
    column: $table.mode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get scope => $composableBuilder(
    column: $table.scope,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get startedAt => $composableBuilder(
    column: $table.startedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get endedAt => $composableBuilder(
    column: $table.endedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get totalQuestions => $composableBuilder(
    column: $table.totalQuestions,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get correctCount => $composableBuilder(
    column: $table.correctCount,
    builder: (column) => ColumnFilters(column),
  );
}

class $$StudySessionsTableOrderingComposer
    extends Composer<_$AppDatabase, $StudySessionsTable> {
  $$StudySessionsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get mode => $composableBuilder(
    column: $table.mode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get scope => $composableBuilder(
    column: $table.scope,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get startedAt => $composableBuilder(
    column: $table.startedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get endedAt => $composableBuilder(
    column: $table.endedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get totalQuestions => $composableBuilder(
    column: $table.totalQuestions,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get correctCount => $composableBuilder(
    column: $table.correctCount,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$StudySessionsTableAnnotationComposer
    extends Composer<_$AppDatabase, $StudySessionsTable> {
  $$StudySessionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get mode =>
      $composableBuilder(column: $table.mode, builder: (column) => column);

  GeneratedColumn<String> get scope =>
      $composableBuilder(column: $table.scope, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<int> get startedAt =>
      $composableBuilder(column: $table.startedAt, builder: (column) => column);

  GeneratedColumn<int> get endedAt =>
      $composableBuilder(column: $table.endedAt, builder: (column) => column);

  GeneratedColumn<int> get totalQuestions => $composableBuilder(
    column: $table.totalQuestions,
    builder: (column) => column,
  );

  GeneratedColumn<int> get correctCount => $composableBuilder(
    column: $table.correctCount,
    builder: (column) => column,
  );
}

class $$StudySessionsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $StudySessionsTable,
          StudySessionRow,
          $$StudySessionsTableFilterComposer,
          $$StudySessionsTableOrderingComposer,
          $$StudySessionsTableAnnotationComposer,
          $$StudySessionsTableCreateCompanionBuilder,
          $$StudySessionsTableUpdateCompanionBuilder,
          (
            StudySessionRow,
            BaseReferences<_$AppDatabase, $StudySessionsTable, StudySessionRow>,
          ),
          StudySessionRow,
          PrefetchHooks Function()
        > {
  $$StudySessionsTableTableManager(_$AppDatabase db, $StudySessionsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$StudySessionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$StudySessionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$StudySessionsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> mode = const Value.absent(),
                Value<String> scope = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<int> startedAt = const Value.absent(),
                Value<int?> endedAt = const Value.absent(),
                Value<int> totalQuestions = const Value.absent(),
                Value<int> correctCount = const Value.absent(),
              }) => StudySessionsCompanion(
                id: id,
                mode: mode,
                scope: scope,
                title: title,
                startedAt: startedAt,
                endedAt: endedAt,
                totalQuestions: totalQuestions,
                correctCount: correctCount,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String mode,
                required String scope,
                required String title,
                required int startedAt,
                Value<int?> endedAt = const Value.absent(),
                Value<int> totalQuestions = const Value.absent(),
                Value<int> correctCount = const Value.absent(),
              }) => StudySessionsCompanion.insert(
                id: id,
                mode: mode,
                scope: scope,
                title: title,
                startedAt: startedAt,
                endedAt: endedAt,
                totalQuestions: totalQuestions,
                correctCount: correctCount,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$StudySessionsTable, StudySessionRow>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $StudySessionsTable,
                    StudySessionRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$StudySessionsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $StudySessionsTable,
      StudySessionRow,
      $$StudySessionsTableFilterComposer,
      $$StudySessionsTableOrderingComposer,
      $$StudySessionsTableAnnotationComposer,
      $$StudySessionsTableCreateCompanionBuilder,
      $$StudySessionsTableUpdateCompanionBuilder,
      (
        StudySessionRow,
        BaseReferences<_$AppDatabase, $StudySessionsTable, StudySessionRow>,
      ),
      StudySessionRow,
      PrefetchHooks Function()
    >;
typedef $$PackImportsTableCreateCompanionBuilder =
    PackImportsCompanion Function({
      required String packId,
      required int version,
      required int questionCount,
      required int importedAt,
      Value<int> rowid,
    });
typedef $$PackImportsTableUpdateCompanionBuilder =
    PackImportsCompanion Function({
      Value<String> packId,
      Value<int> version,
      Value<int> questionCount,
      Value<int> importedAt,
      Value<int> rowid,
    });

class $$PackImportsTableFilterComposer
    extends Composer<_$AppDatabase, $PackImportsTable> {
  $$PackImportsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get packId => $composableBuilder(
    column: $table.packId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get questionCount => $composableBuilder(
    column: $table.questionCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get importedAt => $composableBuilder(
    column: $table.importedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$PackImportsTableOrderingComposer
    extends Composer<_$AppDatabase, $PackImportsTable> {
  $$PackImportsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get packId => $composableBuilder(
    column: $table.packId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get questionCount => $composableBuilder(
    column: $table.questionCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get importedAt => $composableBuilder(
    column: $table.importedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$PackImportsTableAnnotationComposer
    extends Composer<_$AppDatabase, $PackImportsTable> {
  $$PackImportsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get packId =>
      $composableBuilder(column: $table.packId, builder: (column) => column);

  GeneratedColumn<int> get version =>
      $composableBuilder(column: $table.version, builder: (column) => column);

  GeneratedColumn<int> get questionCount => $composableBuilder(
    column: $table.questionCount,
    builder: (column) => column,
  );

  GeneratedColumn<int> get importedAt => $composableBuilder(
    column: $table.importedAt,
    builder: (column) => column,
  );
}

class $$PackImportsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PackImportsTable,
          PackImportRow,
          $$PackImportsTableFilterComposer,
          $$PackImportsTableOrderingComposer,
          $$PackImportsTableAnnotationComposer,
          $$PackImportsTableCreateCompanionBuilder,
          $$PackImportsTableUpdateCompanionBuilder,
          (
            PackImportRow,
            BaseReferences<_$AppDatabase, $PackImportsTable, PackImportRow>,
          ),
          PackImportRow,
          PrefetchHooks Function()
        > {
  $$PackImportsTableTableManager(_$AppDatabase db, $PackImportsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PackImportsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PackImportsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PackImportsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> packId = const Value.absent(),
                Value<int> version = const Value.absent(),
                Value<int> questionCount = const Value.absent(),
                Value<int> importedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PackImportsCompanion(
                packId: packId,
                version: version,
                questionCount: questionCount,
                importedAt: importedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String packId,
                required int version,
                required int questionCount,
                required int importedAt,
                Value<int> rowid = const Value.absent(),
              }) => PackImportsCompanion.insert(
                packId: packId,
                version: version,
                questionCount: questionCount,
                importedAt: importedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$PackImportsTable, PackImportRow>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $PackImportsTable,
                    PackImportRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$PackImportsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PackImportsTable,
      PackImportRow,
      $$PackImportsTableFilterComposer,
      $$PackImportsTableOrderingComposer,
      $$PackImportsTableAnnotationComposer,
      $$PackImportsTableCreateCompanionBuilder,
      $$PackImportsTableUpdateCompanionBuilder,
      (
        PackImportRow,
        BaseReferences<_$AppDatabase, $PackImportsTable, PackImportRow>,
      ),
      PackImportRow,
      PrefetchHooks Function()
    >;
typedef $$SavedTemplatesTableCreateCompanionBuilder =
    SavedTemplatesCompanion Function({
      Value<int> id,
      required String templateId,
      required String title,
      required String content,
      required int updatedAt,
    });
typedef $$SavedTemplatesTableUpdateCompanionBuilder =
    SavedTemplatesCompanion Function({
      Value<int> id,
      Value<String> templateId,
      Value<String> title,
      Value<String> content,
      Value<int> updatedAt,
    });

class $$SavedTemplatesTableFilterComposer
    extends Composer<_$AppDatabase, $SavedTemplatesTable> {
  $$SavedTemplatesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get templateId => $composableBuilder(
    column: $table.templateId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get content => $composableBuilder(
    column: $table.content,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SavedTemplatesTableOrderingComposer
    extends Composer<_$AppDatabase, $SavedTemplatesTable> {
  $$SavedTemplatesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get templateId => $composableBuilder(
    column: $table.templateId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get content => $composableBuilder(
    column: $table.content,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SavedTemplatesTableAnnotationComposer
    extends Composer<_$AppDatabase, $SavedTemplatesTable> {
  $$SavedTemplatesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get templateId => $composableBuilder(
    column: $table.templateId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get content =>
      $composableBuilder(column: $table.content, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$SavedTemplatesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SavedTemplatesTable,
          SavedTemplateRow,
          $$SavedTemplatesTableFilterComposer,
          $$SavedTemplatesTableOrderingComposer,
          $$SavedTemplatesTableAnnotationComposer,
          $$SavedTemplatesTableCreateCompanionBuilder,
          $$SavedTemplatesTableUpdateCompanionBuilder,
          (
            SavedTemplateRow,
            BaseReferences<
              _$AppDatabase,
              $SavedTemplatesTable,
              SavedTemplateRow
            >,
          ),
          SavedTemplateRow,
          PrefetchHooks Function()
        > {
  $$SavedTemplatesTableTableManager(
    _$AppDatabase db,
    $SavedTemplatesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SavedTemplatesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SavedTemplatesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SavedTemplatesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> templateId = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String> content = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
              }) => SavedTemplatesCompanion(
                id: id,
                templateId: templateId,
                title: title,
                content: content,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String templateId,
                required String title,
                required String content,
                required int updatedAt,
              }) => SavedTemplatesCompanion.insert(
                id: id,
                templateId: templateId,
                title: title,
                content: content,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SavedTemplatesTable, SavedTemplateRow>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $SavedTemplatesTable,
                    SavedTemplateRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SavedTemplatesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SavedTemplatesTable,
      SavedTemplateRow,
      $$SavedTemplatesTableFilterComposer,
      $$SavedTemplatesTableOrderingComposer,
      $$SavedTemplatesTableAnnotationComposer,
      $$SavedTemplatesTableCreateCompanionBuilder,
      $$SavedTemplatesTableUpdateCompanionBuilder,
      (
        SavedTemplateRow,
        BaseReferences<_$AppDatabase, $SavedTemplatesTable, SavedTemplateRow>,
      ),
      SavedTemplateRow,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$CategoriesTableTableManager get categories =>
      $$CategoriesTableTableManager(_db, _db.categories);
  $$QuestionsTableTableManager get questions =>
      $$QuestionsTableTableManager(_db, _db.questions);
  $$QuestionProgressesTableTableManager get questionProgresses =>
      $$QuestionProgressesTableTableManager(_db, _db.questionProgresses);
  $$StudyRecordsTableTableManager get studyRecords =>
      $$StudyRecordsTableTableManager(_db, _db.studyRecords);
  $$StudySessionsTableTableManager get studySessions =>
      $$StudySessionsTableTableManager(_db, _db.studySessions);
  $$PackImportsTableTableManager get packImports =>
      $$PackImportsTableTableManager(_db, _db.packImports);
  $$SavedTemplatesTableTableManager get savedTemplates =>
      $$SavedTemplatesTableTableManager(_db, _db.savedTemplates);
}
