// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'database.dart';

// ignore_for_file: type=lint
class $CharactersTable extends Characters
    with TableInfo<$CharactersTable, Character> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CharactersTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _descriptionMeta = const VerificationMeta(
    'description',
  );
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
    'description',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _firstMessageMeta = const VerificationMeta(
    'firstMessage',
  );
  @override
  late final GeneratedColumn<String> firstMessage = GeneratedColumn<String>(
    'first_message',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _personalitySummaryMeta =
      const VerificationMeta('personalitySummary');
  @override
  late final GeneratedColumn<String> personalitySummary =
      GeneratedColumn<String>(
        'personality_summary',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _scenarioMeta = const VerificationMeta(
    'scenario',
  );
  @override
  late final GeneratedColumn<String> scenario = GeneratedColumn<String>(
    'scenario',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _exampleDialogueMeta = const VerificationMeta(
    'exampleDialogue',
  );
  @override
  late final GeneratedColumn<String> exampleDialogue = GeneratedColumn<String>(
    'example_dialogue',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _authorMeta = const VerificationMeta('author');
  @override
  late final GeneratedColumn<String> author = GeneratedColumn<String>(
    'author',
    aliasedName,
    true,
    additionalChecks: GeneratedColumn.checkTextLength(),
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _photoPathMeta = const VerificationMeta(
    'photoPath',
  );
  @override
  late final GeneratedColumn<String> photoPath = GeneratedColumn<String>(
    'photo_path',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _bannerPathMeta = const VerificationMeta(
    'bannerPath',
  );
  @override
  late final GeneratedColumn<String> bannerPath = GeneratedColumn<String>(
    'banner_path',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isPersonaMeta = const VerificationMeta(
    'isPersona',
  );
  @override
  late final GeneratedColumn<bool> isPersona = GeneratedColumn<bool>(
    'is_persona',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_persona" IN (0, 1))',
    ),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    description,
    firstMessage,
    personalitySummary,
    scenario,
    exampleDialogue,
    author,
    photoPath,
    bannerPath,
    isPersona,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'characters';
  @override
  VerificationContext validateIntegrity(
    Insertable<Character> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('description')) {
      context.handle(
        _descriptionMeta,
        description.isAcceptableOrUnknown(
          data['description']!,
          _descriptionMeta,
        ),
      );
    }
    if (data.containsKey('first_message')) {
      context.handle(
        _firstMessageMeta,
        firstMessage.isAcceptableOrUnknown(
          data['first_message']!,
          _firstMessageMeta,
        ),
      );
    }
    if (data.containsKey('personality_summary')) {
      context.handle(
        _personalitySummaryMeta,
        personalitySummary.isAcceptableOrUnknown(
          data['personality_summary']!,
          _personalitySummaryMeta,
        ),
      );
    }
    if (data.containsKey('scenario')) {
      context.handle(
        _scenarioMeta,
        scenario.isAcceptableOrUnknown(data['scenario']!, _scenarioMeta),
      );
    }
    if (data.containsKey('example_dialogue')) {
      context.handle(
        _exampleDialogueMeta,
        exampleDialogue.isAcceptableOrUnknown(
          data['example_dialogue']!,
          _exampleDialogueMeta,
        ),
      );
    }
    if (data.containsKey('author')) {
      context.handle(
        _authorMeta,
        author.isAcceptableOrUnknown(data['author']!, _authorMeta),
      );
    }
    if (data.containsKey('photo_path')) {
      context.handle(
        _photoPathMeta,
        photoPath.isAcceptableOrUnknown(data['photo_path']!, _photoPathMeta),
      );
    }
    if (data.containsKey('banner_path')) {
      context.handle(
        _bannerPathMeta,
        bannerPath.isAcceptableOrUnknown(data['banner_path']!, _bannerPathMeta),
      );
    }
    if (data.containsKey('is_persona')) {
      context.handle(
        _isPersonaMeta,
        isPersona.isAcceptableOrUnknown(data['is_persona']!, _isPersonaMeta),
      );
    } else if (isInserting) {
      context.missing(_isPersonaMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Character map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Character(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      ),
      exampleDialogue: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}example_dialogue'],
      ),
      photoPath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}photo_path'],
      ),
      bannerPath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}banner_path'],
      ),
      isPersona: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_persona'],
      )!,
    );
  }

  @override
  $CharactersTable createAlias(String alias) {
    return $CharactersTable(attachedDatabase, alias);
  }
}

class CharactersCompanion extends UpdateCompanion<Character> {
  final Value<int> id;
  final Value<String> name;
  final Value<String?> description;
  final Value<String?> firstMessage;
  final Value<String?> personalitySummary;
  final Value<String?> scenario;
  final Value<String?> exampleDialogue;
  final Value<String?> author;
  final Value<String?> photoPath;
  final Value<String?> bannerPath;
  final Value<bool> isPersona;
  const CharactersCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.description = const Value.absent(),
    this.firstMessage = const Value.absent(),
    this.personalitySummary = const Value.absent(),
    this.scenario = const Value.absent(),
    this.exampleDialogue = const Value.absent(),
    this.author = const Value.absent(),
    this.photoPath = const Value.absent(),
    this.bannerPath = const Value.absent(),
    this.isPersona = const Value.absent(),
  });
  CharactersCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    this.description = const Value.absent(),
    this.firstMessage = const Value.absent(),
    this.personalitySummary = const Value.absent(),
    this.scenario = const Value.absent(),
    this.exampleDialogue = const Value.absent(),
    this.author = const Value.absent(),
    this.photoPath = const Value.absent(),
    this.bannerPath = const Value.absent(),
    required bool isPersona,
  }) : name = Value(name),
       isPersona = Value(isPersona);
  static Insertable<Character> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<String>? description,
    Expression<String>? firstMessage,
    Expression<String>? personalitySummary,
    Expression<String>? scenario,
    Expression<String>? exampleDialogue,
    Expression<String>? author,
    Expression<String>? photoPath,
    Expression<String>? bannerPath,
    Expression<bool>? isPersona,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (description != null) 'description': description,
      if (firstMessage != null) 'first_message': firstMessage,
      if (personalitySummary != null) 'personality_summary': personalitySummary,
      if (scenario != null) 'scenario': scenario,
      if (exampleDialogue != null) 'example_dialogue': exampleDialogue,
      if (author != null) 'author': author,
      if (photoPath != null) 'photo_path': photoPath,
      if (bannerPath != null) 'banner_path': bannerPath,
      if (isPersona != null) 'is_persona': isPersona,
    });
  }

  CharactersCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<String?>? description,
    Value<String?>? firstMessage,
    Value<String?>? personalitySummary,
    Value<String?>? scenario,
    Value<String?>? exampleDialogue,
    Value<String?>? author,
    Value<String?>? photoPath,
    Value<String?>? bannerPath,
    Value<bool>? isPersona,
  }) {
    return CharactersCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      firstMessage: firstMessage ?? this.firstMessage,
      personalitySummary: personalitySummary ?? this.personalitySummary,
      scenario: scenario ?? this.scenario,
      exampleDialogue: exampleDialogue ?? this.exampleDialogue,
      author: author ?? this.author,
      photoPath: photoPath ?? this.photoPath,
      bannerPath: bannerPath ?? this.bannerPath,
      isPersona: isPersona ?? this.isPersona,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (firstMessage.present) {
      map['first_message'] = Variable<String>(firstMessage.value);
    }
    if (personalitySummary.present) {
      map['personality_summary'] = Variable<String>(personalitySummary.value);
    }
    if (scenario.present) {
      map['scenario'] = Variable<String>(scenario.value);
    }
    if (exampleDialogue.present) {
      map['example_dialogue'] = Variable<String>(exampleDialogue.value);
    }
    if (author.present) {
      map['author'] = Variable<String>(author.value);
    }
    if (photoPath.present) {
      map['photo_path'] = Variable<String>(photoPath.value);
    }
    if (bannerPath.present) {
      map['banner_path'] = Variable<String>(bannerPath.value);
    }
    if (isPersona.present) {
      map['is_persona'] = Variable<bool>(isPersona.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CharactersCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('description: $description, ')
          ..write('firstMessage: $firstMessage, ')
          ..write('personalitySummary: $personalitySummary, ')
          ..write('scenario: $scenario, ')
          ..write('exampleDialogue: $exampleDialogue, ')
          ..write('author: $author, ')
          ..write('photoPath: $photoPath, ')
          ..write('bannerPath: $bannerPath, ')
          ..write('isPersona: $isPersona')
          ..write(')'))
        .toString();
  }
}

class $VisualNovelScenariosTable extends VisualNovelScenarios
    with TableInfo<$VisualNovelScenariosTable, VisualNovelScenarioModel> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $VisualNovelScenariosTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _characterIdMeta = const VerificationMeta(
    'characterId',
  );
  @override
  late final GeneratedColumn<int> characterId = GeneratedColumn<int>(
    'character_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES characters (id) ON DELETE CASCADE',
    ),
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
  static const VerificationMeta _scenarioSummaryMeta = const VerificationMeta(
    'scenarioSummary',
  );
  @override
  late final GeneratedColumn<String> scenarioSummary = GeneratedColumn<String>(
    'scenario_summary',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _backgroundImgPathMeta = const VerificationMeta(
    'backgroundImgPath',
  );
  @override
  late final GeneratedColumn<String> backgroundImgPath =
      GeneratedColumn<String>(
        'background_img_path',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _startingExpressionSheetMeta =
      const VerificationMeta('startingExpressionSheet');
  @override
  late final GeneratedColumn<int> startingExpressionSheet =
      GeneratedColumn<int>(
        'starting_expression_sheet',
        aliasedName,
        false,
        type: DriftSqlType.int,
        requiredDuringInsert: false,
        defaultValue: const Constant(1),
      );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    characterId,
    content,
    scenarioSummary,
    backgroundImgPath,
    startingExpressionSheet,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'visual_novel_scenarios';
  @override
  VerificationContext validateIntegrity(
    Insertable<VisualNovelScenarioModel> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('character_id')) {
      context.handle(
        _characterIdMeta,
        characterId.isAcceptableOrUnknown(
          data['character_id']!,
          _characterIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_characterIdMeta);
    }
    if (data.containsKey('content')) {
      context.handle(
        _contentMeta,
        content.isAcceptableOrUnknown(data['content']!, _contentMeta),
      );
    } else if (isInserting) {
      context.missing(_contentMeta);
    }
    if (data.containsKey('scenario_summary')) {
      context.handle(
        _scenarioSummaryMeta,
        scenarioSummary.isAcceptableOrUnknown(
          data['scenario_summary']!,
          _scenarioSummaryMeta,
        ),
      );
    }
    if (data.containsKey('background_img_path')) {
      context.handle(
        _backgroundImgPathMeta,
        backgroundImgPath.isAcceptableOrUnknown(
          data['background_img_path']!,
          _backgroundImgPathMeta,
        ),
      );
    }
    if (data.containsKey('starting_expression_sheet')) {
      context.handle(
        _startingExpressionSheetMeta,
        startingExpressionSheet.isAcceptableOrUnknown(
          data['starting_expression_sheet']!,
          _startingExpressionSheetMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  VisualNovelScenarioModel map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return VisualNovelScenarioModel(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      characterId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}character_id'],
      )!,
      content: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}content'],
      )!,
      scenarioSummary: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}scenario_summary'],
      ),
      backgroundImgPath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}background_img_path'],
      ),
      startingExpressionSheet: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}starting_expression_sheet'],
      )!,
    );
  }

  @override
  $VisualNovelScenariosTable createAlias(String alias) {
    return $VisualNovelScenariosTable(attachedDatabase, alias);
  }
}

class VisualNovelScenariosCompanion
    extends UpdateCompanion<VisualNovelScenarioModel> {
  final Value<int> id;
  final Value<int> characterId;
  final Value<String> content;
  final Value<String?> scenarioSummary;
  final Value<String?> backgroundImgPath;
  final Value<int> startingExpressionSheet;
  const VisualNovelScenariosCompanion({
    this.id = const Value.absent(),
    this.characterId = const Value.absent(),
    this.content = const Value.absent(),
    this.scenarioSummary = const Value.absent(),
    this.backgroundImgPath = const Value.absent(),
    this.startingExpressionSheet = const Value.absent(),
  });
  VisualNovelScenariosCompanion.insert({
    this.id = const Value.absent(),
    required int characterId,
    required String content,
    this.scenarioSummary = const Value.absent(),
    this.backgroundImgPath = const Value.absent(),
    this.startingExpressionSheet = const Value.absent(),
  }) : characterId = Value(characterId),
       content = Value(content);
  static Insertable<VisualNovelScenarioModel> custom({
    Expression<int>? id,
    Expression<int>? characterId,
    Expression<String>? content,
    Expression<String>? scenarioSummary,
    Expression<String>? backgroundImgPath,
    Expression<int>? startingExpressionSheet,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (characterId != null) 'character_id': characterId,
      if (content != null) 'content': content,
      if (scenarioSummary != null) 'scenario_summary': scenarioSummary,
      if (backgroundImgPath != null) 'background_img_path': backgroundImgPath,
      if (startingExpressionSheet != null)
        'starting_expression_sheet': startingExpressionSheet,
    });
  }

  VisualNovelScenariosCompanion copyWith({
    Value<int>? id,
    Value<int>? characterId,
    Value<String>? content,
    Value<String?>? scenarioSummary,
    Value<String?>? backgroundImgPath,
    Value<int>? startingExpressionSheet,
  }) {
    return VisualNovelScenariosCompanion(
      id: id ?? this.id,
      characterId: characterId ?? this.characterId,
      content: content ?? this.content,
      scenarioSummary: scenarioSummary ?? this.scenarioSummary,
      backgroundImgPath: backgroundImgPath ?? this.backgroundImgPath,
      startingExpressionSheet:
          startingExpressionSheet ?? this.startingExpressionSheet,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (characterId.present) {
      map['character_id'] = Variable<int>(characterId.value);
    }
    if (content.present) {
      map['content'] = Variable<String>(content.value);
    }
    if (scenarioSummary.present) {
      map['scenario_summary'] = Variable<String>(scenarioSummary.value);
    }
    if (backgroundImgPath.present) {
      map['background_img_path'] = Variable<String>(backgroundImgPath.value);
    }
    if (startingExpressionSheet.present) {
      map['starting_expression_sheet'] = Variable<int>(
        startingExpressionSheet.value,
      );
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('VisualNovelScenariosCompanion(')
          ..write('id: $id, ')
          ..write('characterId: $characterId, ')
          ..write('content: $content, ')
          ..write('scenarioSummary: $scenarioSummary, ')
          ..write('backgroundImgPath: $backgroundImgPath, ')
          ..write('startingExpressionSheet: $startingExpressionSheet')
          ..write(')'))
        .toString();
  }
}

class $ChatsTable extends Chats with TableInfo<$ChatsTable, Chat> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ChatsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _typeMeta = const VerificationMeta('type');
  @override
  late final GeneratedColumn<String> type = GeneratedColumn<String>(
    'type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _groupIdMeta = const VerificationMeta(
    'groupId',
  );
  @override
  late final GeneratedColumn<int> groupId = GeneratedColumn<int>(
    'group_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _vnScenarioIdMeta = const VerificationMeta(
    'vnScenarioId',
  );
  @override
  late final GeneratedColumn<int> vnScenarioId = GeneratedColumn<int>(
    'vn_scenario_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES visual_novel_scenarios (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _lastMessageMeta = const VerificationMeta(
    'lastMessage',
  );
  @override
  late final GeneratedColumn<DateTime> lastMessage = GeneratedColumn<DateTime>(
    'last_message',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _selectedExpressionSheetMeta =
      const VerificationMeta('selectedExpressionSheet');
  @override
  late final GeneratedColumn<int> selectedExpressionSheet =
      GeneratedColumn<int>(
        'selected_expression_sheet',
        aliasedName,
        true,
        type: DriftSqlType.int,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _selectedGroupExpressionSheetCharacter1Meta =
      const VerificationMeta('selectedGroupExpressionSheetCharacter1');
  @override
  late final GeneratedColumn<int> selectedGroupExpressionSheetCharacter1 =
      GeneratedColumn<int>(
        'selected_group_expression_sheet_character1',
        aliasedName,
        true,
        type: DriftSqlType.int,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _selectedGroupExpressionSheetCharacter2Meta =
      const VerificationMeta('selectedGroupExpressionSheetCharacter2');
  @override
  late final GeneratedColumn<int> selectedGroupExpressionSheetCharacter2 =
      GeneratedColumn<int>(
        'selected_group_expression_sheet_character2',
        aliasedName,
        true,
        type: DriftSqlType.int,
        requiredDuringInsert: false,
      );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    type,
    groupId,
    vnScenarioId,
    createdAt,
    lastMessage,
    selectedExpressionSheet,
    selectedGroupExpressionSheetCharacter1,
    selectedGroupExpressionSheetCharacter2,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'chats';
  @override
  VerificationContext validateIntegrity(
    Insertable<Chat> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('type')) {
      context.handle(
        _typeMeta,
        type.isAcceptableOrUnknown(data['type']!, _typeMeta),
      );
    } else if (isInserting) {
      context.missing(_typeMeta);
    }
    if (data.containsKey('group_id')) {
      context.handle(
        _groupIdMeta,
        groupId.isAcceptableOrUnknown(data['group_id']!, _groupIdMeta),
      );
    }
    if (data.containsKey('vn_scenario_id')) {
      context.handle(
        _vnScenarioIdMeta,
        vnScenarioId.isAcceptableOrUnknown(
          data['vn_scenario_id']!,
          _vnScenarioIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_vnScenarioIdMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('last_message')) {
      context.handle(
        _lastMessageMeta,
        lastMessage.isAcceptableOrUnknown(
          data['last_message']!,
          _lastMessageMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_lastMessageMeta);
    }
    if (data.containsKey('selected_expression_sheet')) {
      context.handle(
        _selectedExpressionSheetMeta,
        selectedExpressionSheet.isAcceptableOrUnknown(
          data['selected_expression_sheet']!,
          _selectedExpressionSheetMeta,
        ),
      );
    }
    if (data.containsKey('selected_group_expression_sheet_character1')) {
      context.handle(
        _selectedGroupExpressionSheetCharacter1Meta,
        selectedGroupExpressionSheetCharacter1.isAcceptableOrUnknown(
          data['selected_group_expression_sheet_character1']!,
          _selectedGroupExpressionSheetCharacter1Meta,
        ),
      );
    }
    if (data.containsKey('selected_group_expression_sheet_character2')) {
      context.handle(
        _selectedGroupExpressionSheetCharacter2Meta,
        selectedGroupExpressionSheetCharacter2.isAcceptableOrUnknown(
          data['selected_group_expression_sheet_character2']!,
          _selectedGroupExpressionSheetCharacter2Meta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Chat map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Chat(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      type: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}type'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      vnScenarioId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}vn_scenario_id'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      lastMessage: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}last_message'],
      )!,
      groupId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}group_id'],
      ),
      selectedExpressionSheet: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}selected_expression_sheet'],
      ),
      selectedGroupExpressionSheetCharacter1: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}selected_group_expression_sheet_character1'],
      ),
      selectedGroupExpressionSheetCharacter2: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}selected_group_expression_sheet_character2'],
      ),
    );
  }

  @override
  $ChatsTable createAlias(String alias) {
    return $ChatsTable(attachedDatabase, alias);
  }
}

class ChatsCompanion extends UpdateCompanion<Chat> {
  final Value<int> id;
  final Value<String> name;
  final Value<String> type;
  final Value<int?> groupId;
  final Value<int> vnScenarioId;
  final Value<DateTime> createdAt;
  final Value<DateTime> lastMessage;
  final Value<int?> selectedExpressionSheet;
  final Value<int?> selectedGroupExpressionSheetCharacter1;
  final Value<int?> selectedGroupExpressionSheetCharacter2;
  const ChatsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.type = const Value.absent(),
    this.groupId = const Value.absent(),
    this.vnScenarioId = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.lastMessage = const Value.absent(),
    this.selectedExpressionSheet = const Value.absent(),
    this.selectedGroupExpressionSheetCharacter1 = const Value.absent(),
    this.selectedGroupExpressionSheetCharacter2 = const Value.absent(),
  });
  ChatsCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    required String type,
    this.groupId = const Value.absent(),
    required int vnScenarioId,
    required DateTime createdAt,
    required DateTime lastMessage,
    this.selectedExpressionSheet = const Value.absent(),
    this.selectedGroupExpressionSheetCharacter1 = const Value.absent(),
    this.selectedGroupExpressionSheetCharacter2 = const Value.absent(),
  }) : name = Value(name),
       type = Value(type),
       vnScenarioId = Value(vnScenarioId),
       createdAt = Value(createdAt),
       lastMessage = Value(lastMessage);
  static Insertable<Chat> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<String>? type,
    Expression<int>? groupId,
    Expression<int>? vnScenarioId,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? lastMessage,
    Expression<int>? selectedExpressionSheet,
    Expression<int>? selectedGroupExpressionSheetCharacter1,
    Expression<int>? selectedGroupExpressionSheetCharacter2,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (type != null) 'type': type,
      if (groupId != null) 'group_id': groupId,
      if (vnScenarioId != null) 'vn_scenario_id': vnScenarioId,
      if (createdAt != null) 'created_at': createdAt,
      if (lastMessage != null) 'last_message': lastMessage,
      if (selectedExpressionSheet != null)
        'selected_expression_sheet': selectedExpressionSheet,
      if (selectedGroupExpressionSheetCharacter1 != null)
        'selected_group_expression_sheet_character1':
            selectedGroupExpressionSheetCharacter1,
      if (selectedGroupExpressionSheetCharacter2 != null)
        'selected_group_expression_sheet_character2':
            selectedGroupExpressionSheetCharacter2,
    });
  }

  ChatsCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<String>? type,
    Value<int?>? groupId,
    Value<int>? vnScenarioId,
    Value<DateTime>? createdAt,
    Value<DateTime>? lastMessage,
    Value<int?>? selectedExpressionSheet,
    Value<int?>? selectedGroupExpressionSheetCharacter1,
    Value<int?>? selectedGroupExpressionSheetCharacter2,
  }) {
    return ChatsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      type: type ?? this.type,
      groupId: groupId ?? this.groupId,
      vnScenarioId: vnScenarioId ?? this.vnScenarioId,
      createdAt: createdAt ?? this.createdAt,
      lastMessage: lastMessage ?? this.lastMessage,
      selectedExpressionSheet:
          selectedExpressionSheet ?? this.selectedExpressionSheet,
      selectedGroupExpressionSheetCharacter1:
          selectedGroupExpressionSheetCharacter1 ??
          this.selectedGroupExpressionSheetCharacter1,
      selectedGroupExpressionSheetCharacter2:
          selectedGroupExpressionSheetCharacter2 ??
          this.selectedGroupExpressionSheetCharacter2,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (type.present) {
      map['type'] = Variable<String>(type.value);
    }
    if (groupId.present) {
      map['group_id'] = Variable<int>(groupId.value);
    }
    if (vnScenarioId.present) {
      map['vn_scenario_id'] = Variable<int>(vnScenarioId.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (lastMessage.present) {
      map['last_message'] = Variable<DateTime>(lastMessage.value);
    }
    if (selectedExpressionSheet.present) {
      map['selected_expression_sheet'] = Variable<int>(
        selectedExpressionSheet.value,
      );
    }
    if (selectedGroupExpressionSheetCharacter1.present) {
      map['selected_group_expression_sheet_character1'] = Variable<int>(
        selectedGroupExpressionSheetCharacter1.value,
      );
    }
    if (selectedGroupExpressionSheetCharacter2.present) {
      map['selected_group_expression_sheet_character2'] = Variable<int>(
        selectedGroupExpressionSheetCharacter2.value,
      );
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ChatsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('type: $type, ')
          ..write('groupId: $groupId, ')
          ..write('vnScenarioId: $vnScenarioId, ')
          ..write('createdAt: $createdAt, ')
          ..write('lastMessage: $lastMessage, ')
          ..write('selectedExpressionSheet: $selectedExpressionSheet, ')
          ..write(
            'selectedGroupExpressionSheetCharacter1: $selectedGroupExpressionSheetCharacter1, ',
          )
          ..write(
            'selectedGroupExpressionSheetCharacter2: $selectedGroupExpressionSheetCharacter2',
          )
          ..write(')'))
        .toString();
  }
}

class $ParticipantsTable extends Participants
    with TableInfo<$ParticipantsTable, Participant> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ParticipantsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _chatIdMeta = const VerificationMeta('chatId');
  @override
  late final GeneratedColumn<int> chatId = GeneratedColumn<int>(
    'chat_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES chats (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _characterIdMeta = const VerificationMeta(
    'characterId',
  );
  @override
  late final GeneratedColumn<int> characterId = GeneratedColumn<int>(
    'character_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES characters (id) ON DELETE CASCADE',
    ),
  );
  @override
  List<GeneratedColumn> get $columns => [id, chatId, characterId];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'participants';
  @override
  VerificationContext validateIntegrity(
    Insertable<Participant> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('chat_id')) {
      context.handle(
        _chatIdMeta,
        chatId.isAcceptableOrUnknown(data['chat_id']!, _chatIdMeta),
      );
    } else if (isInserting) {
      context.missing(_chatIdMeta);
    }
    if (data.containsKey('character_id')) {
      context.handle(
        _characterIdMeta,
        characterId.isAcceptableOrUnknown(
          data['character_id']!,
          _characterIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_characterIdMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Participant map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Participant(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      chatId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}chat_id'],
      )!,
      characterId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}character_id'],
      )!,
    );
  }

  @override
  $ParticipantsTable createAlias(String alias) {
    return $ParticipantsTable(attachedDatabase, alias);
  }
}

class ParticipantsCompanion extends UpdateCompanion<Participant> {
  final Value<int> id;
  final Value<int> chatId;
  final Value<int> characterId;
  const ParticipantsCompanion({
    this.id = const Value.absent(),
    this.chatId = const Value.absent(),
    this.characterId = const Value.absent(),
  });
  ParticipantsCompanion.insert({
    this.id = const Value.absent(),
    required int chatId,
    required int characterId,
  }) : chatId = Value(chatId),
       characterId = Value(characterId);
  static Insertable<Participant> custom({
    Expression<int>? id,
    Expression<int>? chatId,
    Expression<int>? characterId,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (chatId != null) 'chat_id': chatId,
      if (characterId != null) 'character_id': characterId,
    });
  }

  ParticipantsCompanion copyWith({
    Value<int>? id,
    Value<int>? chatId,
    Value<int>? characterId,
  }) {
    return ParticipantsCompanion(
      id: id ?? this.id,
      chatId: chatId ?? this.chatId,
      characterId: characterId ?? this.characterId,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (chatId.present) {
      map['chat_id'] = Variable<int>(chatId.value);
    }
    if (characterId.present) {
      map['character_id'] = Variable<int>(characterId.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ParticipantsCompanion(')
          ..write('id: $id, ')
          ..write('chatId: $chatId, ')
          ..write('characterId: $characterId')
          ..write(')'))
        .toString();
  }
}

class $CgScenesTable extends CgScenes
    with TableInfo<$CgScenesTable, CgSceneModel> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CgScenesTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _vnScenarioIdMeta = const VerificationMeta(
    'vnScenarioId',
  );
  @override
  late final GeneratedColumn<int> vnScenarioId = GeneratedColumn<int>(
    'vn_scenario_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES visual_novel_scenarios (id) ON DELETE CASCADE',
    ),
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
  static const VerificationMeta _imagePathMeta = const VerificationMeta(
    'imagePath',
  );
  @override
  late final GeneratedColumn<String> imagePath = GeneratedColumn<String>(
    'image_path',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, vnScenarioId, name, imagePath];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'cg_scenes';
  @override
  VerificationContext validateIntegrity(
    Insertable<CgSceneModel> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('vn_scenario_id')) {
      context.handle(
        _vnScenarioIdMeta,
        vnScenarioId.isAcceptableOrUnknown(
          data['vn_scenario_id']!,
          _vnScenarioIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_vnScenarioIdMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('image_path')) {
      context.handle(
        _imagePathMeta,
        imagePath.isAcceptableOrUnknown(data['image_path']!, _imagePathMeta),
      );
    } else if (isInserting) {
      context.missing(_imagePathMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CgSceneModel map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CgSceneModel(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      vnScenarioId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}vn_scenario_id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      imagePath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}image_path'],
      )!,
    );
  }

  @override
  $CgScenesTable createAlias(String alias) {
    return $CgScenesTable(attachedDatabase, alias);
  }
}

class CgScenesCompanion extends UpdateCompanion<CgSceneModel> {
  final Value<int> id;
  final Value<int> vnScenarioId;
  final Value<String> name;
  final Value<String> imagePath;
  const CgScenesCompanion({
    this.id = const Value.absent(),
    this.vnScenarioId = const Value.absent(),
    this.name = const Value.absent(),
    this.imagePath = const Value.absent(),
  });
  CgScenesCompanion.insert({
    this.id = const Value.absent(),
    required int vnScenarioId,
    required String name,
    required String imagePath,
  }) : vnScenarioId = Value(vnScenarioId),
       name = Value(name),
       imagePath = Value(imagePath);
  static Insertable<CgSceneModel> custom({
    Expression<int>? id,
    Expression<int>? vnScenarioId,
    Expression<String>? name,
    Expression<String>? imagePath,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (vnScenarioId != null) 'vn_scenario_id': vnScenarioId,
      if (name != null) 'name': name,
      if (imagePath != null) 'image_path': imagePath,
    });
  }

  CgScenesCompanion copyWith({
    Value<int>? id,
    Value<int>? vnScenarioId,
    Value<String>? name,
    Value<String>? imagePath,
  }) {
    return CgScenesCompanion(
      id: id ?? this.id,
      vnScenarioId: vnScenarioId ?? this.vnScenarioId,
      name: name ?? this.name,
      imagePath: imagePath ?? this.imagePath,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (vnScenarioId.present) {
      map['vn_scenario_id'] = Variable<int>(vnScenarioId.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (imagePath.present) {
      map['image_path'] = Variable<String>(imagePath.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CgScenesCompanion(')
          ..write('id: $id, ')
          ..write('vnScenarioId: $vnScenarioId, ')
          ..write('name: $name, ')
          ..write('imagePath: $imagePath')
          ..write(')'))
        .toString();
  }
}

class $TagsTable extends Tags with TableInfo<$TagsTable, Tag> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TagsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, name];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'tags';
  @override
  VerificationContext validateIntegrity(
    Insertable<Tag> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Tag map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Tag(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
    );
  }

  @override
  $TagsTable createAlias(String alias) {
    return $TagsTable(attachedDatabase, alias);
  }
}

class TagsCompanion extends UpdateCompanion<Tag> {
  final Value<int> id;
  final Value<String> name;
  const TagsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
  });
  TagsCompanion.insert({this.id = const Value.absent(), required String name})
    : name = Value(name);
  static Insertable<Tag> custom({
    Expression<int>? id,
    Expression<String>? name,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
    });
  }

  TagsCompanion copyWith({Value<int>? id, Value<String>? name}) {
    return TagsCompanion(id: id ?? this.id, name: name ?? this.name);
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TagsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name')
          ..write(')'))
        .toString();
  }
}

class $CharacterTagsTable extends CharacterTags
    with TableInfo<$CharacterTagsTable, CharacterTag> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CharacterTagsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _tagIdMeta = const VerificationMeta('tagId');
  @override
  late final GeneratedColumn<int> tagId = GeneratedColumn<int>(
    'tag_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES tags (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _characterIdMeta = const VerificationMeta(
    'characterId',
  );
  @override
  late final GeneratedColumn<int> characterId = GeneratedColumn<int>(
    'character_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES characters (id) ON DELETE CASCADE',
    ),
  );
  @override
  List<GeneratedColumn> get $columns => [id, tagId, characterId];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'character_tags';
  @override
  VerificationContext validateIntegrity(
    Insertable<CharacterTag> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('tag_id')) {
      context.handle(
        _tagIdMeta,
        tagId.isAcceptableOrUnknown(data['tag_id']!, _tagIdMeta),
      );
    } else if (isInserting) {
      context.missing(_tagIdMeta);
    }
    if (data.containsKey('character_id')) {
      context.handle(
        _characterIdMeta,
        characterId.isAcceptableOrUnknown(
          data['character_id']!,
          _characterIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_characterIdMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CharacterTag map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CharacterTag(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      characterId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}character_id'],
      )!,
      tagId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}tag_id'],
      )!,
    );
  }

  @override
  $CharacterTagsTable createAlias(String alias) {
    return $CharacterTagsTable(attachedDatabase, alias);
  }
}

class CharacterTagsCompanion extends UpdateCompanion<CharacterTag> {
  final Value<int> id;
  final Value<int> tagId;
  final Value<int> characterId;
  const CharacterTagsCompanion({
    this.id = const Value.absent(),
    this.tagId = const Value.absent(),
    this.characterId = const Value.absent(),
  });
  CharacterTagsCompanion.insert({
    this.id = const Value.absent(),
    required int tagId,
    required int characterId,
  }) : tagId = Value(tagId),
       characterId = Value(characterId);
  static Insertable<CharacterTag> custom({
    Expression<int>? id,
    Expression<int>? tagId,
    Expression<int>? characterId,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (tagId != null) 'tag_id': tagId,
      if (characterId != null) 'character_id': characterId,
    });
  }

  CharacterTagsCompanion copyWith({
    Value<int>? id,
    Value<int>? tagId,
    Value<int>? characterId,
  }) {
    return CharacterTagsCompanion(
      id: id ?? this.id,
      tagId: tagId ?? this.tagId,
      characterId: characterId ?? this.characterId,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (tagId.present) {
      map['tag_id'] = Variable<int>(tagId.value);
    }
    if (characterId.present) {
      map['character_id'] = Variable<int>(characterId.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CharacterTagsCompanion(')
          ..write('id: $id, ')
          ..write('tagId: $tagId, ')
          ..write('characterId: $characterId')
          ..write(')'))
        .toString();
  }
}

class $AppSettingsTable extends AppSettings
    with TableInfo<$AppSettingsTable, AppSetting> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AppSettingsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _defaultPersonaIdMeta = const VerificationMeta(
    'defaultPersonaId',
  );
  @override
  late final GeneratedColumn<int> defaultPersonaId = GeneratedColumn<int>(
    'default_persona_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES characters (id)',
    ),
  );
  static const VerificationMeta _apiUrlMeta = const VerificationMeta('apiUrl');
  @override
  late final GeneratedColumn<String> apiUrl = GeneratedColumn<String>(
    'api_url',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _apiKeyMeta = const VerificationMeta('apiKey');
  @override
  late final GeneratedColumn<String> apiKey = GeneratedColumn<String>(
    'api_key',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _modelIdMeta = const VerificationMeta(
    'modelId',
  );
  @override
  late final GeneratedColumn<String> modelId = GeneratedColumn<String>(
    'model_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _deepseekApiKeyMeta = const VerificationMeta(
    'deepseekApiKey',
  );
  @override
  late final GeneratedColumn<String> deepseekApiKey = GeneratedColumn<String>(
    'deepseek_api_key',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _deepseekModelIdMeta = const VerificationMeta(
    'deepseekModelId',
  );
  @override
  late final GeneratedColumn<String> deepseekModelId = GeneratedColumn<String>(
    'deepseek_model_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _openrouterApiKeyMeta = const VerificationMeta(
    'openrouterApiKey',
  );
  @override
  late final GeneratedColumn<String> openrouterApiKey = GeneratedColumn<String>(
    'openrouter_api_key',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _openrouterModelIdMeta = const VerificationMeta(
    'openrouterModelId',
  );
  @override
  late final GeneratedColumn<String> openrouterModelId =
      GeneratedColumn<String>(
        'openrouter_model_id',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _openrouterProviderMeta =
      const VerificationMeta('openrouterProvider');
  @override
  late final GeneratedColumn<String> openrouterProvider =
      GeneratedColumn<String>(
        'openrouter_provider',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _customApiUrlMeta = const VerificationMeta(
    'customApiUrl',
  );
  @override
  late final GeneratedColumn<String> customApiUrl = GeneratedColumn<String>(
    'custom_api_url',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _customApiKeyMeta = const VerificationMeta(
    'customApiKey',
  );
  @override
  late final GeneratedColumn<String> customApiKey = GeneratedColumn<String>(
    'custom_api_key',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _customModelIdMeta = const VerificationMeta(
    'customModelId',
  );
  @override
  late final GeneratedColumn<String> customModelId = GeneratedColumn<String>(
    'custom_model_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _contextSizeMeta = const VerificationMeta(
    'contextSize',
  );
  @override
  late final GeneratedColumn<int> contextSize = GeneratedColumn<int>(
    'context_size',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(32000),
  );
  static const VerificationMeta _maxTokensMeta = const VerificationMeta(
    'maxTokens',
  );
  @override
  late final GeneratedColumn<int> maxTokens = GeneratedColumn<int>(
    'max_tokens',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1024),
  );
  static const VerificationMeta _temperatureMeta = const VerificationMeta(
    'temperature',
  );
  @override
  late final GeneratedColumn<double> temperature = GeneratedColumn<double>(
    'temperature',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(1.10),
  );
  static const VerificationMeta _frequencyPenaltyMeta = const VerificationMeta(
    'frequencyPenalty',
  );
  @override
  late final GeneratedColumn<double> frequencyPenalty = GeneratedColumn<double>(
    'frequency_penalty',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  static const VerificationMeta _presencePenaltyMeta = const VerificationMeta(
    'presencePenalty',
  );
  @override
  late final GeneratedColumn<double> presencePenalty = GeneratedColumn<double>(
    'presence_penalty',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  static const VerificationMeta _topKMeta = const VerificationMeta('topK');
  @override
  late final GeneratedColumn<int> topK = GeneratedColumn<int>(
    'top_k',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(40),
  );
  static const VerificationMeta _topPMeta = const VerificationMeta('topP');
  @override
  late final GeneratedColumn<double> topP = GeneratedColumn<double>(
    'top_p',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.95),
  );
  static const VerificationMeta _repetitionPenaltyMeta = const VerificationMeta(
    'repetitionPenalty',
  );
  @override
  late final GeneratedColumn<double> repetitionPenalty =
      GeneratedColumn<double>(
        'repetition_penalty',
        aliasedName,
        false,
        type: DriftSqlType.double,
        requiredDuringInsert: false,
        defaultValue: const Constant(1.10),
      );
  static const VerificationMeta _minPMeta = const VerificationMeta('minP');
  @override
  late final GeneratedColumn<double> minP = GeneratedColumn<double>(
    'min_p',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.050),
  );
  static const VerificationMeta _topAMeta = const VerificationMeta('topA');
  @override
  late final GeneratedColumn<double> topA = GeneratedColumn<double>(
    'top_a',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.000),
  );
  static const VerificationMeta _mainPromptMeta = const VerificationMeta(
    'mainPrompt',
  );
  @override
  late final GeneratedColumn<String> mainPrompt = GeneratedColumn<String>(
    'main_prompt',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _reasoningMeta = const VerificationMeta(
    'reasoning',
  );
  @override
  late final GeneratedColumn<bool> reasoning = GeneratedColumn<bool>(
    'reasoning',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("reasoning" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  late final GeneratedColumnWithTypeConverter<Color?, int> chatShieldColor =
      GeneratedColumn<int>(
        'chat_shield_color',
        aliasedName,
        true,
        type: DriftSqlType.int,
        requiredDuringInsert: false,
      ).withConverter<Color?>($AppSettingsTable.$converterchatShieldColorn);
  @override
  late final GeneratedColumnWithTypeConverter<Color?, int> chatBaseTextColor =
      GeneratedColumn<int>(
        'chat_base_text_color',
        aliasedName,
        true,
        type: DriftSqlType.int,
        requiredDuringInsert: false,
      ).withConverter<Color?>($AppSettingsTable.$converterchatBaseTextColorn);
  @override
  late final GeneratedColumnWithTypeConverter<Color?, int> chatQuoteTextColor =
      GeneratedColumn<int>(
        'chat_quote_text_color',
        aliasedName,
        true,
        type: DriftSqlType.int,
        requiredDuringInsert: false,
      ).withConverter<Color?>($AppSettingsTable.$converterchatQuoteTextColorn);
  @override
  late final GeneratedColumnWithTypeConverter<Color?, int>
  chatAsteriskTextColor = GeneratedColumn<int>(
    'chat_asterisk_text_color',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  ).withConverter<Color?>($AppSettingsTable.$converterchatAsteriskTextColorn);
  @override
  late final GeneratedColumnWithTypeConverter<Color?, int>
  chatCharacterNameColor = GeneratedColumn<int>(
    'chat_character_name_color',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  ).withConverter<Color?>($AppSettingsTable.$converterchatCharacterNameColorn);
  @override
  late final GeneratedColumnWithTypeConverter<Color?, int>
  chatPersonaNameColor = GeneratedColumn<int>(
    'chat_persona_name_color',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  ).withConverter<Color?>($AppSettingsTable.$converterchatPersonaNameColorn);
  static const VerificationMeta _chatFontSizeMeta = const VerificationMeta(
    'chatFontSize',
  );
  @override
  late final GeneratedColumn<double> chatFontSize = GeneratedColumn<double>(
    'chatFontSize',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _enableChatShieldMeta = const VerificationMeta(
    'enableChatShield',
  );
  @override
  late final GeneratedColumn<bool> enableChatShield = GeneratedColumn<bool>(
    'enable_chat_shield',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("enable_chat_shield" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _isDarkModeMeta = const VerificationMeta(
    'isDarkMode',
  );
  @override
  late final GeneratedColumn<bool> isDarkMode = GeneratedColumn<bool>(
    'is_dark_mode',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_dark_mode" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    defaultPersonaId,
    apiUrl,
    apiKey,
    modelId,
    deepseekApiKey,
    deepseekModelId,
    openrouterApiKey,
    openrouterModelId,
    openrouterProvider,
    customApiUrl,
    customApiKey,
    customModelId,
    contextSize,
    maxTokens,
    temperature,
    frequencyPenalty,
    presencePenalty,
    topK,
    topP,
    repetitionPenalty,
    minP,
    topA,
    mainPrompt,
    reasoning,
    chatShieldColor,
    chatBaseTextColor,
    chatQuoteTextColor,
    chatAsteriskTextColor,
    chatCharacterNameColor,
    chatPersonaNameColor,
    chatFontSize,
    enableChatShield,
    isDarkMode,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'app_settings';
  @override
  VerificationContext validateIntegrity(
    Insertable<AppSetting> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('default_persona_id')) {
      context.handle(
        _defaultPersonaIdMeta,
        defaultPersonaId.isAcceptableOrUnknown(
          data['default_persona_id']!,
          _defaultPersonaIdMeta,
        ),
      );
    }
    if (data.containsKey('api_url')) {
      context.handle(
        _apiUrlMeta,
        apiUrl.isAcceptableOrUnknown(data['api_url']!, _apiUrlMeta),
      );
    }
    if (data.containsKey('api_key')) {
      context.handle(
        _apiKeyMeta,
        apiKey.isAcceptableOrUnknown(data['api_key']!, _apiKeyMeta),
      );
    }
    if (data.containsKey('model_id')) {
      context.handle(
        _modelIdMeta,
        modelId.isAcceptableOrUnknown(data['model_id']!, _modelIdMeta),
      );
    }
    if (data.containsKey('deepseek_api_key')) {
      context.handle(
        _deepseekApiKeyMeta,
        deepseekApiKey.isAcceptableOrUnknown(
          data['deepseek_api_key']!,
          _deepseekApiKeyMeta,
        ),
      );
    }
    if (data.containsKey('deepseek_model_id')) {
      context.handle(
        _deepseekModelIdMeta,
        deepseekModelId.isAcceptableOrUnknown(
          data['deepseek_model_id']!,
          _deepseekModelIdMeta,
        ),
      );
    }
    if (data.containsKey('openrouter_api_key')) {
      context.handle(
        _openrouterApiKeyMeta,
        openrouterApiKey.isAcceptableOrUnknown(
          data['openrouter_api_key']!,
          _openrouterApiKeyMeta,
        ),
      );
    }
    if (data.containsKey('openrouter_model_id')) {
      context.handle(
        _openrouterModelIdMeta,
        openrouterModelId.isAcceptableOrUnknown(
          data['openrouter_model_id']!,
          _openrouterModelIdMeta,
        ),
      );
    }
    if (data.containsKey('openrouter_provider')) {
      context.handle(
        _openrouterProviderMeta,
        openrouterProvider.isAcceptableOrUnknown(
          data['openrouter_provider']!,
          _openrouterProviderMeta,
        ),
      );
    }
    if (data.containsKey('custom_api_url')) {
      context.handle(
        _customApiUrlMeta,
        customApiUrl.isAcceptableOrUnknown(
          data['custom_api_url']!,
          _customApiUrlMeta,
        ),
      );
    }
    if (data.containsKey('custom_api_key')) {
      context.handle(
        _customApiKeyMeta,
        customApiKey.isAcceptableOrUnknown(
          data['custom_api_key']!,
          _customApiKeyMeta,
        ),
      );
    }
    if (data.containsKey('custom_model_id')) {
      context.handle(
        _customModelIdMeta,
        customModelId.isAcceptableOrUnknown(
          data['custom_model_id']!,
          _customModelIdMeta,
        ),
      );
    }
    if (data.containsKey('context_size')) {
      context.handle(
        _contextSizeMeta,
        contextSize.isAcceptableOrUnknown(
          data['context_size']!,
          _contextSizeMeta,
        ),
      );
    }
    if (data.containsKey('max_tokens')) {
      context.handle(
        _maxTokensMeta,
        maxTokens.isAcceptableOrUnknown(data['max_tokens']!, _maxTokensMeta),
      );
    }
    if (data.containsKey('temperature')) {
      context.handle(
        _temperatureMeta,
        temperature.isAcceptableOrUnknown(
          data['temperature']!,
          _temperatureMeta,
        ),
      );
    }
    if (data.containsKey('frequency_penalty')) {
      context.handle(
        _frequencyPenaltyMeta,
        frequencyPenalty.isAcceptableOrUnknown(
          data['frequency_penalty']!,
          _frequencyPenaltyMeta,
        ),
      );
    }
    if (data.containsKey('presence_penalty')) {
      context.handle(
        _presencePenaltyMeta,
        presencePenalty.isAcceptableOrUnknown(
          data['presence_penalty']!,
          _presencePenaltyMeta,
        ),
      );
    }
    if (data.containsKey('top_k')) {
      context.handle(
        _topKMeta,
        topK.isAcceptableOrUnknown(data['top_k']!, _topKMeta),
      );
    }
    if (data.containsKey('top_p')) {
      context.handle(
        _topPMeta,
        topP.isAcceptableOrUnknown(data['top_p']!, _topPMeta),
      );
    }
    if (data.containsKey('repetition_penalty')) {
      context.handle(
        _repetitionPenaltyMeta,
        repetitionPenalty.isAcceptableOrUnknown(
          data['repetition_penalty']!,
          _repetitionPenaltyMeta,
        ),
      );
    }
    if (data.containsKey('min_p')) {
      context.handle(
        _minPMeta,
        minP.isAcceptableOrUnknown(data['min_p']!, _minPMeta),
      );
    }
    if (data.containsKey('top_a')) {
      context.handle(
        _topAMeta,
        topA.isAcceptableOrUnknown(data['top_a']!, _topAMeta),
      );
    }
    if (data.containsKey('main_prompt')) {
      context.handle(
        _mainPromptMeta,
        mainPrompt.isAcceptableOrUnknown(data['main_prompt']!, _mainPromptMeta),
      );
    }
    if (data.containsKey('reasoning')) {
      context.handle(
        _reasoningMeta,
        reasoning.isAcceptableOrUnknown(data['reasoning']!, _reasoningMeta),
      );
    }
    if (data.containsKey('chatFontSize')) {
      context.handle(
        _chatFontSizeMeta,
        chatFontSize.isAcceptableOrUnknown(
          data['chatFontSize']!,
          _chatFontSizeMeta,
        ),
      );
    }
    if (data.containsKey('enable_chat_shield')) {
      context.handle(
        _enableChatShieldMeta,
        enableChatShield.isAcceptableOrUnknown(
          data['enable_chat_shield']!,
          _enableChatShieldMeta,
        ),
      );
    }
    if (data.containsKey('is_dark_mode')) {
      context.handle(
        _isDarkModeMeta,
        isDarkMode.isAcceptableOrUnknown(
          data['is_dark_mode']!,
          _isDarkModeMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AppSetting map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AppSetting(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      defaultPersonaId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}default_persona_id'],
      ),
      apiUrl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}api_url'],
      ),
      apiKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}api_key'],
      ),
      modelId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}model_id'],
      ),
      deepseekApiKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}deepseek_api_key'],
      ),
      deepseekModelId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}deepseek_model_id'],
      ),
      openrouterApiKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}openrouter_api_key'],
      ),
      openrouterModelId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}openrouter_model_id'],
      ),
      openrouterProvider: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}openrouter_provider'],
      ),
      customApiUrl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}custom_api_url'],
      ),
      customApiKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}custom_api_key'],
      ),
      customModelId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}custom_model_id'],
      ),
      contextSize: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}context_size'],
      )!,
      maxTokens: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}max_tokens'],
      )!,
      temperature: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}temperature'],
      )!,
      frequencyPenalty: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}frequency_penalty'],
      )!,
      presencePenalty: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}presence_penalty'],
      )!,
      topK: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}top_k'],
      )!,
      topP: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}top_p'],
      )!,
      repetitionPenalty: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}repetition_penalty'],
      )!,
      minP: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}min_p'],
      )!,
      topA: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}top_a'],
      )!,
      mainPrompt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}main_prompt'],
      ),
      reasoning: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}reasoning'],
      )!,
      chatShieldColor: $AppSettingsTable.$converterchatShieldColorn.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.int,
          data['${effectivePrefix}chat_shield_color'],
        ),
      ),
      chatBaseTextColor: $AppSettingsTable.$converterchatBaseTextColorn.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.int,
          data['${effectivePrefix}chat_base_text_color'],
        ),
      ),
      chatQuoteTextColor: $AppSettingsTable.$converterchatQuoteTextColorn
          .fromSql(
            attachedDatabase.typeMapping.read(
              DriftSqlType.int,
              data['${effectivePrefix}chat_quote_text_color'],
            ),
          ),
      chatAsteriskTextColor: $AppSettingsTable.$converterchatAsteriskTextColorn
          .fromSql(
            attachedDatabase.typeMapping.read(
              DriftSqlType.int,
              data['${effectivePrefix}chat_asterisk_text_color'],
            ),
          ),
      chatCharacterNameColor: $AppSettingsTable
          .$converterchatCharacterNameColorn
          .fromSql(
            attachedDatabase.typeMapping.read(
              DriftSqlType.int,
              data['${effectivePrefix}chat_character_name_color'],
            ),
          ),
      chatPersonaNameColor: $AppSettingsTable.$converterchatPersonaNameColorn
          .fromSql(
            attachedDatabase.typeMapping.read(
              DriftSqlType.int,
              data['${effectivePrefix}chat_persona_name_color'],
            ),
          ),
      chatFontSize: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}chatFontSize'],
      ),
      enableChatShield: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}enable_chat_shield'],
      )!,
      isDarkMode: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_dark_mode'],
      )!,
    );
  }

  @override
  $AppSettingsTable createAlias(String alias) {
    return $AppSettingsTable(attachedDatabase, alias);
  }

  static TypeConverter<Color, int> $converterchatShieldColor =
      const ColorConverter();
  static TypeConverter<Color?, int?> $converterchatShieldColorn =
      NullAwareTypeConverter.wrap($converterchatShieldColor);
  static TypeConverter<Color, int> $converterchatBaseTextColor =
      const ColorConverter();
  static TypeConverter<Color?, int?> $converterchatBaseTextColorn =
      NullAwareTypeConverter.wrap($converterchatBaseTextColor);
  static TypeConverter<Color, int> $converterchatQuoteTextColor =
      const ColorConverter();
  static TypeConverter<Color?, int?> $converterchatQuoteTextColorn =
      NullAwareTypeConverter.wrap($converterchatQuoteTextColor);
  static TypeConverter<Color, int> $converterchatAsteriskTextColor =
      const ColorConverter();
  static TypeConverter<Color?, int?> $converterchatAsteriskTextColorn =
      NullAwareTypeConverter.wrap($converterchatAsteriskTextColor);
  static TypeConverter<Color, int> $converterchatCharacterNameColor =
      const ColorConverter();
  static TypeConverter<Color?, int?> $converterchatCharacterNameColorn =
      NullAwareTypeConverter.wrap($converterchatCharacterNameColor);
  static TypeConverter<Color, int> $converterchatPersonaNameColor =
      const ColorConverter();
  static TypeConverter<Color?, int?> $converterchatPersonaNameColorn =
      NullAwareTypeConverter.wrap($converterchatPersonaNameColor);
}

class AppSetting extends DataClass implements Insertable<AppSetting> {
  final int id;
  final int? defaultPersonaId;
  final String? apiUrl;
  final String? apiKey;
  final String? modelId;
  final String? deepseekApiKey;
  final String? deepseekModelId;
  final String? openrouterApiKey;
  final String? openrouterModelId;
  final String? openrouterProvider;
  final String? customApiUrl;
  final String? customApiKey;
  final String? customModelId;
  final int contextSize;
  final int maxTokens;
  final double temperature;
  final double frequencyPenalty;
  final double presencePenalty;
  final int topK;
  final double topP;
  final double repetitionPenalty;
  final double minP;
  final double topA;
  final String? mainPrompt;
  final bool reasoning;
  final Color? chatShieldColor;
  final Color? chatBaseTextColor;
  final Color? chatQuoteTextColor;
  final Color? chatAsteriskTextColor;
  final Color? chatCharacterNameColor;
  final Color? chatPersonaNameColor;
  final double? chatFontSize;
  final bool enableChatShield;
  final bool isDarkMode;
  const AppSetting({
    required this.id,
    this.defaultPersonaId,
    this.apiUrl,
    this.apiKey,
    this.modelId,
    this.deepseekApiKey,
    this.deepseekModelId,
    this.openrouterApiKey,
    this.openrouterModelId,
    this.openrouterProvider,
    this.customApiUrl,
    this.customApiKey,
    this.customModelId,
    required this.contextSize,
    required this.maxTokens,
    required this.temperature,
    required this.frequencyPenalty,
    required this.presencePenalty,
    required this.topK,
    required this.topP,
    required this.repetitionPenalty,
    required this.minP,
    required this.topA,
    this.mainPrompt,
    required this.reasoning,
    this.chatShieldColor,
    this.chatBaseTextColor,
    this.chatQuoteTextColor,
    this.chatAsteriskTextColor,
    this.chatCharacterNameColor,
    this.chatPersonaNameColor,
    this.chatFontSize,
    required this.enableChatShield,
    required this.isDarkMode,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    if (!nullToAbsent || defaultPersonaId != null) {
      map['default_persona_id'] = Variable<int>(defaultPersonaId);
    }
    if (!nullToAbsent || apiUrl != null) {
      map['api_url'] = Variable<String>(apiUrl);
    }
    if (!nullToAbsent || apiKey != null) {
      map['api_key'] = Variable<String>(apiKey);
    }
    if (!nullToAbsent || modelId != null) {
      map['model_id'] = Variable<String>(modelId);
    }
    if (!nullToAbsent || deepseekApiKey != null) {
      map['deepseek_api_key'] = Variable<String>(deepseekApiKey);
    }
    if (!nullToAbsent || deepseekModelId != null) {
      map['deepseek_model_id'] = Variable<String>(deepseekModelId);
    }
    if (!nullToAbsent || openrouterApiKey != null) {
      map['openrouter_api_key'] = Variable<String>(openrouterApiKey);
    }
    if (!nullToAbsent || openrouterModelId != null) {
      map['openrouter_model_id'] = Variable<String>(openrouterModelId);
    }
    if (!nullToAbsent || openrouterProvider != null) {
      map['openrouter_provider'] = Variable<String>(openrouterProvider);
    }
    if (!nullToAbsent || customApiUrl != null) {
      map['custom_api_url'] = Variable<String>(customApiUrl);
    }
    if (!nullToAbsent || customApiKey != null) {
      map['custom_api_key'] = Variable<String>(customApiKey);
    }
    if (!nullToAbsent || customModelId != null) {
      map['custom_model_id'] = Variable<String>(customModelId);
    }
    map['context_size'] = Variable<int>(contextSize);
    map['max_tokens'] = Variable<int>(maxTokens);
    map['temperature'] = Variable<double>(temperature);
    map['frequency_penalty'] = Variable<double>(frequencyPenalty);
    map['presence_penalty'] = Variable<double>(presencePenalty);
    map['top_k'] = Variable<int>(topK);
    map['top_p'] = Variable<double>(topP);
    map['repetition_penalty'] = Variable<double>(repetitionPenalty);
    map['min_p'] = Variable<double>(minP);
    map['top_a'] = Variable<double>(topA);
    if (!nullToAbsent || mainPrompt != null) {
      map['main_prompt'] = Variable<String>(mainPrompt);
    }
    map['reasoning'] = Variable<bool>(reasoning);
    if (!nullToAbsent || chatShieldColor != null) {
      map['chat_shield_color'] = Variable<int>(
        $AppSettingsTable.$converterchatShieldColorn.toSql(chatShieldColor),
      );
    }
    if (!nullToAbsent || chatBaseTextColor != null) {
      map['chat_base_text_color'] = Variable<int>(
        $AppSettingsTable.$converterchatBaseTextColorn.toSql(chatBaseTextColor),
      );
    }
    if (!nullToAbsent || chatQuoteTextColor != null) {
      map['chat_quote_text_color'] = Variable<int>(
        $AppSettingsTable.$converterchatQuoteTextColorn.toSql(
          chatQuoteTextColor,
        ),
      );
    }
    if (!nullToAbsent || chatAsteriskTextColor != null) {
      map['chat_asterisk_text_color'] = Variable<int>(
        $AppSettingsTable.$converterchatAsteriskTextColorn.toSql(
          chatAsteriskTextColor,
        ),
      );
    }
    if (!nullToAbsent || chatCharacterNameColor != null) {
      map['chat_character_name_color'] = Variable<int>(
        $AppSettingsTable.$converterchatCharacterNameColorn.toSql(
          chatCharacterNameColor,
        ),
      );
    }
    if (!nullToAbsent || chatPersonaNameColor != null) {
      map['chat_persona_name_color'] = Variable<int>(
        $AppSettingsTable.$converterchatPersonaNameColorn.toSql(
          chatPersonaNameColor,
        ),
      );
    }
    if (!nullToAbsent || chatFontSize != null) {
      map['chatFontSize'] = Variable<double>(chatFontSize);
    }
    map['enable_chat_shield'] = Variable<bool>(enableChatShield);
    map['is_dark_mode'] = Variable<bool>(isDarkMode);
    return map;
  }

  AppSettingsCompanion toCompanion(bool nullToAbsent) {
    return AppSettingsCompanion(
      id: Value(id),
      defaultPersonaId: defaultPersonaId == null && nullToAbsent
          ? const Value.absent()
          : Value(defaultPersonaId),
      apiUrl: apiUrl == null && nullToAbsent
          ? const Value.absent()
          : Value(apiUrl),
      apiKey: apiKey == null && nullToAbsent
          ? const Value.absent()
          : Value(apiKey),
      modelId: modelId == null && nullToAbsent
          ? const Value.absent()
          : Value(modelId),
      deepseekApiKey: deepseekApiKey == null && nullToAbsent
          ? const Value.absent()
          : Value(deepseekApiKey),
      deepseekModelId: deepseekModelId == null && nullToAbsent
          ? const Value.absent()
          : Value(deepseekModelId),
      openrouterApiKey: openrouterApiKey == null && nullToAbsent
          ? const Value.absent()
          : Value(openrouterApiKey),
      openrouterModelId: openrouterModelId == null && nullToAbsent
          ? const Value.absent()
          : Value(openrouterModelId),
      openrouterProvider: openrouterProvider == null && nullToAbsent
          ? const Value.absent()
          : Value(openrouterProvider),
      customApiUrl: customApiUrl == null && nullToAbsent
          ? const Value.absent()
          : Value(customApiUrl),
      customApiKey: customApiKey == null && nullToAbsent
          ? const Value.absent()
          : Value(customApiKey),
      customModelId: customModelId == null && nullToAbsent
          ? const Value.absent()
          : Value(customModelId),
      contextSize: Value(contextSize),
      maxTokens: Value(maxTokens),
      temperature: Value(temperature),
      frequencyPenalty: Value(frequencyPenalty),
      presencePenalty: Value(presencePenalty),
      topK: Value(topK),
      topP: Value(topP),
      repetitionPenalty: Value(repetitionPenalty),
      minP: Value(minP),
      topA: Value(topA),
      mainPrompt: mainPrompt == null && nullToAbsent
          ? const Value.absent()
          : Value(mainPrompt),
      reasoning: Value(reasoning),
      chatShieldColor: chatShieldColor == null && nullToAbsent
          ? const Value.absent()
          : Value(chatShieldColor),
      chatBaseTextColor: chatBaseTextColor == null && nullToAbsent
          ? const Value.absent()
          : Value(chatBaseTextColor),
      chatQuoteTextColor: chatQuoteTextColor == null && nullToAbsent
          ? const Value.absent()
          : Value(chatQuoteTextColor),
      chatAsteriskTextColor: chatAsteriskTextColor == null && nullToAbsent
          ? const Value.absent()
          : Value(chatAsteriskTextColor),
      chatCharacterNameColor: chatCharacterNameColor == null && nullToAbsent
          ? const Value.absent()
          : Value(chatCharacterNameColor),
      chatPersonaNameColor: chatPersonaNameColor == null && nullToAbsent
          ? const Value.absent()
          : Value(chatPersonaNameColor),
      chatFontSize: chatFontSize == null && nullToAbsent
          ? const Value.absent()
          : Value(chatFontSize),
      enableChatShield: Value(enableChatShield),
      isDarkMode: Value(isDarkMode),
    );
  }

  factory AppSetting.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AppSetting(
      id: serializer.fromJson<int>(json['id']),
      defaultPersonaId: serializer.fromJson<int?>(json['defaultPersonaId']),
      apiUrl: serializer.fromJson<String?>(json['apiUrl']),
      apiKey: serializer.fromJson<String?>(json['apiKey']),
      modelId: serializer.fromJson<String?>(json['modelId']),
      deepseekApiKey: serializer.fromJson<String?>(json['deepseekApiKey']),
      deepseekModelId: serializer.fromJson<String?>(json['deepseekModelId']),
      openrouterApiKey: serializer.fromJson<String?>(json['openrouterApiKey']),
      openrouterModelId: serializer.fromJson<String?>(
        json['openrouterModelId'],
      ),
      openrouterProvider: serializer.fromJson<String?>(
        json['openrouterProvider'],
      ),
      customApiUrl: serializer.fromJson<String?>(json['customApiUrl']),
      customApiKey: serializer.fromJson<String?>(json['customApiKey']),
      customModelId: serializer.fromJson<String?>(json['customModelId']),
      contextSize: serializer.fromJson<int>(json['contextSize']),
      maxTokens: serializer.fromJson<int>(json['maxTokens']),
      temperature: serializer.fromJson<double>(json['temperature']),
      frequencyPenalty: serializer.fromJson<double>(json['frequencyPenalty']),
      presencePenalty: serializer.fromJson<double>(json['presencePenalty']),
      topK: serializer.fromJson<int>(json['topK']),
      topP: serializer.fromJson<double>(json['topP']),
      repetitionPenalty: serializer.fromJson<double>(json['repetitionPenalty']),
      minP: serializer.fromJson<double>(json['minP']),
      topA: serializer.fromJson<double>(json['topA']),
      mainPrompt: serializer.fromJson<String?>(json['mainPrompt']),
      reasoning: serializer.fromJson<bool>(json['reasoning']),
      chatShieldColor: serializer.fromJson<Color?>(json['chatShieldColor']),
      chatBaseTextColor: serializer.fromJson<Color?>(json['chatBaseTextColor']),
      chatQuoteTextColor: serializer.fromJson<Color?>(
        json['chatQuoteTextColor'],
      ),
      chatAsteriskTextColor: serializer.fromJson<Color?>(
        json['chatAsteriskTextColor'],
      ),
      chatCharacterNameColor: serializer.fromJson<Color?>(
        json['chatCharacterNameColor'],
      ),
      chatPersonaNameColor: serializer.fromJson<Color?>(
        json['chatPersonaNameColor'],
      ),
      chatFontSize: serializer.fromJson<double?>(json['chatFontSize']),
      enableChatShield: serializer.fromJson<bool>(json['enableChatShield']),
      isDarkMode: serializer.fromJson<bool>(json['isDarkMode']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'defaultPersonaId': serializer.toJson<int?>(defaultPersonaId),
      'apiUrl': serializer.toJson<String?>(apiUrl),
      'apiKey': serializer.toJson<String?>(apiKey),
      'modelId': serializer.toJson<String?>(modelId),
      'deepseekApiKey': serializer.toJson<String?>(deepseekApiKey),
      'deepseekModelId': serializer.toJson<String?>(deepseekModelId),
      'openrouterApiKey': serializer.toJson<String?>(openrouterApiKey),
      'openrouterModelId': serializer.toJson<String?>(openrouterModelId),
      'openrouterProvider': serializer.toJson<String?>(openrouterProvider),
      'customApiUrl': serializer.toJson<String?>(customApiUrl),
      'customApiKey': serializer.toJson<String?>(customApiKey),
      'customModelId': serializer.toJson<String?>(customModelId),
      'contextSize': serializer.toJson<int>(contextSize),
      'maxTokens': serializer.toJson<int>(maxTokens),
      'temperature': serializer.toJson<double>(temperature),
      'frequencyPenalty': serializer.toJson<double>(frequencyPenalty),
      'presencePenalty': serializer.toJson<double>(presencePenalty),
      'topK': serializer.toJson<int>(topK),
      'topP': serializer.toJson<double>(topP),
      'repetitionPenalty': serializer.toJson<double>(repetitionPenalty),
      'minP': serializer.toJson<double>(minP),
      'topA': serializer.toJson<double>(topA),
      'mainPrompt': serializer.toJson<String?>(mainPrompt),
      'reasoning': serializer.toJson<bool>(reasoning),
      'chatShieldColor': serializer.toJson<Color?>(chatShieldColor),
      'chatBaseTextColor': serializer.toJson<Color?>(chatBaseTextColor),
      'chatQuoteTextColor': serializer.toJson<Color?>(chatQuoteTextColor),
      'chatAsteriskTextColor': serializer.toJson<Color?>(chatAsteriskTextColor),
      'chatCharacterNameColor': serializer.toJson<Color?>(
        chatCharacterNameColor,
      ),
      'chatPersonaNameColor': serializer.toJson<Color?>(chatPersonaNameColor),
      'chatFontSize': serializer.toJson<double?>(chatFontSize),
      'enableChatShield': serializer.toJson<bool>(enableChatShield),
      'isDarkMode': serializer.toJson<bool>(isDarkMode),
    };
  }

  AppSetting copyWith({
    int? id,
    Value<int?> defaultPersonaId = const Value.absent(),
    Value<String?> apiUrl = const Value.absent(),
    Value<String?> apiKey = const Value.absent(),
    Value<String?> modelId = const Value.absent(),
    Value<String?> deepseekApiKey = const Value.absent(),
    Value<String?> deepseekModelId = const Value.absent(),
    Value<String?> openrouterApiKey = const Value.absent(),
    Value<String?> openrouterModelId = const Value.absent(),
    Value<String?> openrouterProvider = const Value.absent(),
    Value<String?> customApiUrl = const Value.absent(),
    Value<String?> customApiKey = const Value.absent(),
    Value<String?> customModelId = const Value.absent(),
    int? contextSize,
    int? maxTokens,
    double? temperature,
    double? frequencyPenalty,
    double? presencePenalty,
    int? topK,
    double? topP,
    double? repetitionPenalty,
    double? minP,
    double? topA,
    Value<String?> mainPrompt = const Value.absent(),
    bool? reasoning,
    Value<Color?> chatShieldColor = const Value.absent(),
    Value<Color?> chatBaseTextColor = const Value.absent(),
    Value<Color?> chatQuoteTextColor = const Value.absent(),
    Value<Color?> chatAsteriskTextColor = const Value.absent(),
    Value<Color?> chatCharacterNameColor = const Value.absent(),
    Value<Color?> chatPersonaNameColor = const Value.absent(),
    Value<double?> chatFontSize = const Value.absent(),
    bool? enableChatShield,
    bool? isDarkMode,
  }) => AppSetting(
    id: id ?? this.id,
    defaultPersonaId: defaultPersonaId.present
        ? defaultPersonaId.value
        : this.defaultPersonaId,
    apiUrl: apiUrl.present ? apiUrl.value : this.apiUrl,
    apiKey: apiKey.present ? apiKey.value : this.apiKey,
    modelId: modelId.present ? modelId.value : this.modelId,
    deepseekApiKey: deepseekApiKey.present
        ? deepseekApiKey.value
        : this.deepseekApiKey,
    deepseekModelId: deepseekModelId.present
        ? deepseekModelId.value
        : this.deepseekModelId,
    openrouterApiKey: openrouterApiKey.present
        ? openrouterApiKey.value
        : this.openrouterApiKey,
    openrouterModelId: openrouterModelId.present
        ? openrouterModelId.value
        : this.openrouterModelId,
    openrouterProvider: openrouterProvider.present
        ? openrouterProvider.value
        : this.openrouterProvider,
    customApiUrl: customApiUrl.present ? customApiUrl.value : this.customApiUrl,
    customApiKey: customApiKey.present ? customApiKey.value : this.customApiKey,
    customModelId: customModelId.present
        ? customModelId.value
        : this.customModelId,
    contextSize: contextSize ?? this.contextSize,
    maxTokens: maxTokens ?? this.maxTokens,
    temperature: temperature ?? this.temperature,
    frequencyPenalty: frequencyPenalty ?? this.frequencyPenalty,
    presencePenalty: presencePenalty ?? this.presencePenalty,
    topK: topK ?? this.topK,
    topP: topP ?? this.topP,
    repetitionPenalty: repetitionPenalty ?? this.repetitionPenalty,
    minP: minP ?? this.minP,
    topA: topA ?? this.topA,
    mainPrompt: mainPrompt.present ? mainPrompt.value : this.mainPrompt,
    reasoning: reasoning ?? this.reasoning,
    chatShieldColor: chatShieldColor.present
        ? chatShieldColor.value
        : this.chatShieldColor,
    chatBaseTextColor: chatBaseTextColor.present
        ? chatBaseTextColor.value
        : this.chatBaseTextColor,
    chatQuoteTextColor: chatQuoteTextColor.present
        ? chatQuoteTextColor.value
        : this.chatQuoteTextColor,
    chatAsteriskTextColor: chatAsteriskTextColor.present
        ? chatAsteriskTextColor.value
        : this.chatAsteriskTextColor,
    chatCharacterNameColor: chatCharacterNameColor.present
        ? chatCharacterNameColor.value
        : this.chatCharacterNameColor,
    chatPersonaNameColor: chatPersonaNameColor.present
        ? chatPersonaNameColor.value
        : this.chatPersonaNameColor,
    chatFontSize: chatFontSize.present ? chatFontSize.value : this.chatFontSize,
    enableChatShield: enableChatShield ?? this.enableChatShield,
    isDarkMode: isDarkMode ?? this.isDarkMode,
  );
  AppSetting copyWithCompanion(AppSettingsCompanion data) {
    return AppSetting(
      id: data.id.present ? data.id.value : this.id,
      defaultPersonaId: data.defaultPersonaId.present
          ? data.defaultPersonaId.value
          : this.defaultPersonaId,
      apiUrl: data.apiUrl.present ? data.apiUrl.value : this.apiUrl,
      apiKey: data.apiKey.present ? data.apiKey.value : this.apiKey,
      modelId: data.modelId.present ? data.modelId.value : this.modelId,
      deepseekApiKey: data.deepseekApiKey.present
          ? data.deepseekApiKey.value
          : this.deepseekApiKey,
      deepseekModelId: data.deepseekModelId.present
          ? data.deepseekModelId.value
          : this.deepseekModelId,
      openrouterApiKey: data.openrouterApiKey.present
          ? data.openrouterApiKey.value
          : this.openrouterApiKey,
      openrouterModelId: data.openrouterModelId.present
          ? data.openrouterModelId.value
          : this.openrouterModelId,
      openrouterProvider: data.openrouterProvider.present
          ? data.openrouterProvider.value
          : this.openrouterProvider,
      customApiUrl: data.customApiUrl.present
          ? data.customApiUrl.value
          : this.customApiUrl,
      customApiKey: data.customApiKey.present
          ? data.customApiKey.value
          : this.customApiKey,
      customModelId: data.customModelId.present
          ? data.customModelId.value
          : this.customModelId,
      contextSize: data.contextSize.present
          ? data.contextSize.value
          : this.contextSize,
      maxTokens: data.maxTokens.present ? data.maxTokens.value : this.maxTokens,
      temperature: data.temperature.present
          ? data.temperature.value
          : this.temperature,
      frequencyPenalty: data.frequencyPenalty.present
          ? data.frequencyPenalty.value
          : this.frequencyPenalty,
      presencePenalty: data.presencePenalty.present
          ? data.presencePenalty.value
          : this.presencePenalty,
      topK: data.topK.present ? data.topK.value : this.topK,
      topP: data.topP.present ? data.topP.value : this.topP,
      repetitionPenalty: data.repetitionPenalty.present
          ? data.repetitionPenalty.value
          : this.repetitionPenalty,
      minP: data.minP.present ? data.minP.value : this.minP,
      topA: data.topA.present ? data.topA.value : this.topA,
      mainPrompt: data.mainPrompt.present
          ? data.mainPrompt.value
          : this.mainPrompt,
      reasoning: data.reasoning.present ? data.reasoning.value : this.reasoning,
      chatShieldColor: data.chatShieldColor.present
          ? data.chatShieldColor.value
          : this.chatShieldColor,
      chatBaseTextColor: data.chatBaseTextColor.present
          ? data.chatBaseTextColor.value
          : this.chatBaseTextColor,
      chatQuoteTextColor: data.chatQuoteTextColor.present
          ? data.chatQuoteTextColor.value
          : this.chatQuoteTextColor,
      chatAsteriskTextColor: data.chatAsteriskTextColor.present
          ? data.chatAsteriskTextColor.value
          : this.chatAsteriskTextColor,
      chatCharacterNameColor: data.chatCharacterNameColor.present
          ? data.chatCharacterNameColor.value
          : this.chatCharacterNameColor,
      chatPersonaNameColor: data.chatPersonaNameColor.present
          ? data.chatPersonaNameColor.value
          : this.chatPersonaNameColor,
      chatFontSize: data.chatFontSize.present
          ? data.chatFontSize.value
          : this.chatFontSize,
      enableChatShield: data.enableChatShield.present
          ? data.enableChatShield.value
          : this.enableChatShield,
      isDarkMode: data.isDarkMode.present
          ? data.isDarkMode.value
          : this.isDarkMode,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AppSetting(')
          ..write('id: $id, ')
          ..write('defaultPersonaId: $defaultPersonaId, ')
          ..write('apiUrl: $apiUrl, ')
          ..write('apiKey: $apiKey, ')
          ..write('modelId: $modelId, ')
          ..write('deepseekApiKey: $deepseekApiKey, ')
          ..write('deepseekModelId: $deepseekModelId, ')
          ..write('openrouterApiKey: $openrouterApiKey, ')
          ..write('openrouterModelId: $openrouterModelId, ')
          ..write('openrouterProvider: $openrouterProvider, ')
          ..write('customApiUrl: $customApiUrl, ')
          ..write('customApiKey: $customApiKey, ')
          ..write('customModelId: $customModelId, ')
          ..write('contextSize: $contextSize, ')
          ..write('maxTokens: $maxTokens, ')
          ..write('temperature: $temperature, ')
          ..write('frequencyPenalty: $frequencyPenalty, ')
          ..write('presencePenalty: $presencePenalty, ')
          ..write('topK: $topK, ')
          ..write('topP: $topP, ')
          ..write('repetitionPenalty: $repetitionPenalty, ')
          ..write('minP: $minP, ')
          ..write('topA: $topA, ')
          ..write('mainPrompt: $mainPrompt, ')
          ..write('reasoning: $reasoning, ')
          ..write('chatShieldColor: $chatShieldColor, ')
          ..write('chatBaseTextColor: $chatBaseTextColor, ')
          ..write('chatQuoteTextColor: $chatQuoteTextColor, ')
          ..write('chatAsteriskTextColor: $chatAsteriskTextColor, ')
          ..write('chatCharacterNameColor: $chatCharacterNameColor, ')
          ..write('chatPersonaNameColor: $chatPersonaNameColor, ')
          ..write('chatFontSize: $chatFontSize, ')
          ..write('enableChatShield: $enableChatShield, ')
          ..write('isDarkMode: $isDarkMode')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hashAll([
    id,
    defaultPersonaId,
    apiUrl,
    apiKey,
    modelId,
    deepseekApiKey,
    deepseekModelId,
    openrouterApiKey,
    openrouterModelId,
    openrouterProvider,
    customApiUrl,
    customApiKey,
    customModelId,
    contextSize,
    maxTokens,
    temperature,
    frequencyPenalty,
    presencePenalty,
    topK,
    topP,
    repetitionPenalty,
    minP,
    topA,
    mainPrompt,
    reasoning,
    chatShieldColor,
    chatBaseTextColor,
    chatQuoteTextColor,
    chatAsteriskTextColor,
    chatCharacterNameColor,
    chatPersonaNameColor,
    chatFontSize,
    enableChatShield,
    isDarkMode,
  ]);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AppSetting &&
          other.id == this.id &&
          other.defaultPersonaId == this.defaultPersonaId &&
          other.apiUrl == this.apiUrl &&
          other.apiKey == this.apiKey &&
          other.modelId == this.modelId &&
          other.deepseekApiKey == this.deepseekApiKey &&
          other.deepseekModelId == this.deepseekModelId &&
          other.openrouterApiKey == this.openrouterApiKey &&
          other.openrouterModelId == this.openrouterModelId &&
          other.openrouterProvider == this.openrouterProvider &&
          other.customApiUrl == this.customApiUrl &&
          other.customApiKey == this.customApiKey &&
          other.customModelId == this.customModelId &&
          other.contextSize == this.contextSize &&
          other.maxTokens == this.maxTokens &&
          other.temperature == this.temperature &&
          other.frequencyPenalty == this.frequencyPenalty &&
          other.presencePenalty == this.presencePenalty &&
          other.topK == this.topK &&
          other.topP == this.topP &&
          other.repetitionPenalty == this.repetitionPenalty &&
          other.minP == this.minP &&
          other.topA == this.topA &&
          other.mainPrompt == this.mainPrompt &&
          other.reasoning == this.reasoning &&
          other.chatShieldColor == this.chatShieldColor &&
          other.chatBaseTextColor == this.chatBaseTextColor &&
          other.chatQuoteTextColor == this.chatQuoteTextColor &&
          other.chatAsteriskTextColor == this.chatAsteriskTextColor &&
          other.chatCharacterNameColor == this.chatCharacterNameColor &&
          other.chatPersonaNameColor == this.chatPersonaNameColor &&
          other.chatFontSize == this.chatFontSize &&
          other.enableChatShield == this.enableChatShield &&
          other.isDarkMode == this.isDarkMode);
}

class AppSettingsCompanion extends UpdateCompanion<AppSetting> {
  final Value<int> id;
  final Value<int?> defaultPersonaId;
  final Value<String?> apiUrl;
  final Value<String?> apiKey;
  final Value<String?> modelId;
  final Value<String?> deepseekApiKey;
  final Value<String?> deepseekModelId;
  final Value<String?> openrouterApiKey;
  final Value<String?> openrouterModelId;
  final Value<String?> openrouterProvider;
  final Value<String?> customApiUrl;
  final Value<String?> customApiKey;
  final Value<String?> customModelId;
  final Value<int> contextSize;
  final Value<int> maxTokens;
  final Value<double> temperature;
  final Value<double> frequencyPenalty;
  final Value<double> presencePenalty;
  final Value<int> topK;
  final Value<double> topP;
  final Value<double> repetitionPenalty;
  final Value<double> minP;
  final Value<double> topA;
  final Value<String?> mainPrompt;
  final Value<bool> reasoning;
  final Value<Color?> chatShieldColor;
  final Value<Color?> chatBaseTextColor;
  final Value<Color?> chatQuoteTextColor;
  final Value<Color?> chatAsteriskTextColor;
  final Value<Color?> chatCharacterNameColor;
  final Value<Color?> chatPersonaNameColor;
  final Value<double?> chatFontSize;
  final Value<bool> enableChatShield;
  final Value<bool> isDarkMode;
  const AppSettingsCompanion({
    this.id = const Value.absent(),
    this.defaultPersonaId = const Value.absent(),
    this.apiUrl = const Value.absent(),
    this.apiKey = const Value.absent(),
    this.modelId = const Value.absent(),
    this.deepseekApiKey = const Value.absent(),
    this.deepseekModelId = const Value.absent(),
    this.openrouterApiKey = const Value.absent(),
    this.openrouterModelId = const Value.absent(),
    this.openrouterProvider = const Value.absent(),
    this.customApiUrl = const Value.absent(),
    this.customApiKey = const Value.absent(),
    this.customModelId = const Value.absent(),
    this.contextSize = const Value.absent(),
    this.maxTokens = const Value.absent(),
    this.temperature = const Value.absent(),
    this.frequencyPenalty = const Value.absent(),
    this.presencePenalty = const Value.absent(),
    this.topK = const Value.absent(),
    this.topP = const Value.absent(),
    this.repetitionPenalty = const Value.absent(),
    this.minP = const Value.absent(),
    this.topA = const Value.absent(),
    this.mainPrompt = const Value.absent(),
    this.reasoning = const Value.absent(),
    this.chatShieldColor = const Value.absent(),
    this.chatBaseTextColor = const Value.absent(),
    this.chatQuoteTextColor = const Value.absent(),
    this.chatAsteriskTextColor = const Value.absent(),
    this.chatCharacterNameColor = const Value.absent(),
    this.chatPersonaNameColor = const Value.absent(),
    this.chatFontSize = const Value.absent(),
    this.enableChatShield = const Value.absent(),
    this.isDarkMode = const Value.absent(),
  });
  AppSettingsCompanion.insert({
    this.id = const Value.absent(),
    this.defaultPersonaId = const Value.absent(),
    this.apiUrl = const Value.absent(),
    this.apiKey = const Value.absent(),
    this.modelId = const Value.absent(),
    this.deepseekApiKey = const Value.absent(),
    this.deepseekModelId = const Value.absent(),
    this.openrouterApiKey = const Value.absent(),
    this.openrouterModelId = const Value.absent(),
    this.openrouterProvider = const Value.absent(),
    this.customApiUrl = const Value.absent(),
    this.customApiKey = const Value.absent(),
    this.customModelId = const Value.absent(),
    this.contextSize = const Value.absent(),
    this.maxTokens = const Value.absent(),
    this.temperature = const Value.absent(),
    this.frequencyPenalty = const Value.absent(),
    this.presencePenalty = const Value.absent(),
    this.topK = const Value.absent(),
    this.topP = const Value.absent(),
    this.repetitionPenalty = const Value.absent(),
    this.minP = const Value.absent(),
    this.topA = const Value.absent(),
    this.mainPrompt = const Value.absent(),
    this.reasoning = const Value.absent(),
    this.chatShieldColor = const Value.absent(),
    this.chatBaseTextColor = const Value.absent(),
    this.chatQuoteTextColor = const Value.absent(),
    this.chatAsteriskTextColor = const Value.absent(),
    this.chatCharacterNameColor = const Value.absent(),
    this.chatPersonaNameColor = const Value.absent(),
    this.chatFontSize = const Value.absent(),
    this.enableChatShield = const Value.absent(),
    this.isDarkMode = const Value.absent(),
  });
  static Insertable<AppSetting> custom({
    Expression<int>? id,
    Expression<int>? defaultPersonaId,
    Expression<String>? apiUrl,
    Expression<String>? apiKey,
    Expression<String>? modelId,
    Expression<String>? deepseekApiKey,
    Expression<String>? deepseekModelId,
    Expression<String>? openrouterApiKey,
    Expression<String>? openrouterModelId,
    Expression<String>? openrouterProvider,
    Expression<String>? customApiUrl,
    Expression<String>? customApiKey,
    Expression<String>? customModelId,
    Expression<int>? contextSize,
    Expression<int>? maxTokens,
    Expression<double>? temperature,
    Expression<double>? frequencyPenalty,
    Expression<double>? presencePenalty,
    Expression<int>? topK,
    Expression<double>? topP,
    Expression<double>? repetitionPenalty,
    Expression<double>? minP,
    Expression<double>? topA,
    Expression<String>? mainPrompt,
    Expression<bool>? reasoning,
    Expression<int>? chatShieldColor,
    Expression<int>? chatBaseTextColor,
    Expression<int>? chatQuoteTextColor,
    Expression<int>? chatAsteriskTextColor,
    Expression<int>? chatCharacterNameColor,
    Expression<int>? chatPersonaNameColor,
    Expression<double>? chatFontSize,
    Expression<bool>? enableChatShield,
    Expression<bool>? isDarkMode,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (defaultPersonaId != null) 'default_persona_id': defaultPersonaId,
      if (apiUrl != null) 'api_url': apiUrl,
      if (apiKey != null) 'api_key': apiKey,
      if (modelId != null) 'model_id': modelId,
      if (deepseekApiKey != null) 'deepseek_api_key': deepseekApiKey,
      if (deepseekModelId != null) 'deepseek_model_id': deepseekModelId,
      if (openrouterApiKey != null) 'openrouter_api_key': openrouterApiKey,
      if (openrouterModelId != null) 'openrouter_model_id': openrouterModelId,
      if (openrouterProvider != null) 'openrouter_provider': openrouterProvider,
      if (customApiUrl != null) 'custom_api_url': customApiUrl,
      if (customApiKey != null) 'custom_api_key': customApiKey,
      if (customModelId != null) 'custom_model_id': customModelId,
      if (contextSize != null) 'context_size': contextSize,
      if (maxTokens != null) 'max_tokens': maxTokens,
      if (temperature != null) 'temperature': temperature,
      if (frequencyPenalty != null) 'frequency_penalty': frequencyPenalty,
      if (presencePenalty != null) 'presence_penalty': presencePenalty,
      if (topK != null) 'top_k': topK,
      if (topP != null) 'top_p': topP,
      if (repetitionPenalty != null) 'repetition_penalty': repetitionPenalty,
      if (minP != null) 'min_p': minP,
      if (topA != null) 'top_a': topA,
      if (mainPrompt != null) 'main_prompt': mainPrompt,
      if (reasoning != null) 'reasoning': reasoning,
      if (chatShieldColor != null) 'chat_shield_color': chatShieldColor,
      if (chatBaseTextColor != null) 'chat_base_text_color': chatBaseTextColor,
      if (chatQuoteTextColor != null)
        'chat_quote_text_color': chatQuoteTextColor,
      if (chatAsteriskTextColor != null)
        'chat_asterisk_text_color': chatAsteriskTextColor,
      if (chatCharacterNameColor != null)
        'chat_character_name_color': chatCharacterNameColor,
      if (chatPersonaNameColor != null)
        'chat_persona_name_color': chatPersonaNameColor,
      if (chatFontSize != null) 'chatFontSize': chatFontSize,
      if (enableChatShield != null) 'enable_chat_shield': enableChatShield,
      if (isDarkMode != null) 'is_dark_mode': isDarkMode,
    });
  }

  AppSettingsCompanion copyWith({
    Value<int>? id,
    Value<int?>? defaultPersonaId,
    Value<String?>? apiUrl,
    Value<String?>? apiKey,
    Value<String?>? modelId,
    Value<String?>? deepseekApiKey,
    Value<String?>? deepseekModelId,
    Value<String?>? openrouterApiKey,
    Value<String?>? openrouterModelId,
    Value<String?>? openrouterProvider,
    Value<String?>? customApiUrl,
    Value<String?>? customApiKey,
    Value<String?>? customModelId,
    Value<int>? contextSize,
    Value<int>? maxTokens,
    Value<double>? temperature,
    Value<double>? frequencyPenalty,
    Value<double>? presencePenalty,
    Value<int>? topK,
    Value<double>? topP,
    Value<double>? repetitionPenalty,
    Value<double>? minP,
    Value<double>? topA,
    Value<String?>? mainPrompt,
    Value<bool>? reasoning,
    Value<Color?>? chatShieldColor,
    Value<Color?>? chatBaseTextColor,
    Value<Color?>? chatQuoteTextColor,
    Value<Color?>? chatAsteriskTextColor,
    Value<Color?>? chatCharacterNameColor,
    Value<Color?>? chatPersonaNameColor,
    Value<double?>? chatFontSize,
    Value<bool>? enableChatShield,
    Value<bool>? isDarkMode,
  }) {
    return AppSettingsCompanion(
      id: id ?? this.id,
      defaultPersonaId: defaultPersonaId ?? this.defaultPersonaId,
      apiUrl: apiUrl ?? this.apiUrl,
      apiKey: apiKey ?? this.apiKey,
      modelId: modelId ?? this.modelId,
      deepseekApiKey: deepseekApiKey ?? this.deepseekApiKey,
      deepseekModelId: deepseekModelId ?? this.deepseekModelId,
      openrouterApiKey: openrouterApiKey ?? this.openrouterApiKey,
      openrouterModelId: openrouterModelId ?? this.openrouterModelId,
      openrouterProvider: openrouterProvider ?? this.openrouterProvider,
      customApiUrl: customApiUrl ?? this.customApiUrl,
      customApiKey: customApiKey ?? this.customApiKey,
      customModelId: customModelId ?? this.customModelId,
      contextSize: contextSize ?? this.contextSize,
      maxTokens: maxTokens ?? this.maxTokens,
      temperature: temperature ?? this.temperature,
      frequencyPenalty: frequencyPenalty ?? this.frequencyPenalty,
      presencePenalty: presencePenalty ?? this.presencePenalty,
      topK: topK ?? this.topK,
      topP: topP ?? this.topP,
      repetitionPenalty: repetitionPenalty ?? this.repetitionPenalty,
      minP: minP ?? this.minP,
      topA: topA ?? this.topA,
      mainPrompt: mainPrompt ?? this.mainPrompt,
      reasoning: reasoning ?? this.reasoning,
      chatShieldColor: chatShieldColor ?? this.chatShieldColor,
      chatBaseTextColor: chatBaseTextColor ?? this.chatBaseTextColor,
      chatQuoteTextColor: chatQuoteTextColor ?? this.chatQuoteTextColor,
      chatAsteriskTextColor:
          chatAsteriskTextColor ?? this.chatAsteriskTextColor,
      chatCharacterNameColor:
          chatCharacterNameColor ?? this.chatCharacterNameColor,
      chatPersonaNameColor: chatPersonaNameColor ?? this.chatPersonaNameColor,
      chatFontSize: chatFontSize ?? this.chatFontSize,
      enableChatShield: enableChatShield ?? this.enableChatShield,
      isDarkMode: isDarkMode ?? this.isDarkMode,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (defaultPersonaId.present) {
      map['default_persona_id'] = Variable<int>(defaultPersonaId.value);
    }
    if (apiUrl.present) {
      map['api_url'] = Variable<String>(apiUrl.value);
    }
    if (apiKey.present) {
      map['api_key'] = Variable<String>(apiKey.value);
    }
    if (modelId.present) {
      map['model_id'] = Variable<String>(modelId.value);
    }
    if (deepseekApiKey.present) {
      map['deepseek_api_key'] = Variable<String>(deepseekApiKey.value);
    }
    if (deepseekModelId.present) {
      map['deepseek_model_id'] = Variable<String>(deepseekModelId.value);
    }
    if (openrouterApiKey.present) {
      map['openrouter_api_key'] = Variable<String>(openrouterApiKey.value);
    }
    if (openrouterModelId.present) {
      map['openrouter_model_id'] = Variable<String>(openrouterModelId.value);
    }
    if (openrouterProvider.present) {
      map['openrouter_provider'] = Variable<String>(openrouterProvider.value);
    }
    if (customApiUrl.present) {
      map['custom_api_url'] = Variable<String>(customApiUrl.value);
    }
    if (customApiKey.present) {
      map['custom_api_key'] = Variable<String>(customApiKey.value);
    }
    if (customModelId.present) {
      map['custom_model_id'] = Variable<String>(customModelId.value);
    }
    if (contextSize.present) {
      map['context_size'] = Variable<int>(contextSize.value);
    }
    if (maxTokens.present) {
      map['max_tokens'] = Variable<int>(maxTokens.value);
    }
    if (temperature.present) {
      map['temperature'] = Variable<double>(temperature.value);
    }
    if (frequencyPenalty.present) {
      map['frequency_penalty'] = Variable<double>(frequencyPenalty.value);
    }
    if (presencePenalty.present) {
      map['presence_penalty'] = Variable<double>(presencePenalty.value);
    }
    if (topK.present) {
      map['top_k'] = Variable<int>(topK.value);
    }
    if (topP.present) {
      map['top_p'] = Variable<double>(topP.value);
    }
    if (repetitionPenalty.present) {
      map['repetition_penalty'] = Variable<double>(repetitionPenalty.value);
    }
    if (minP.present) {
      map['min_p'] = Variable<double>(minP.value);
    }
    if (topA.present) {
      map['top_a'] = Variable<double>(topA.value);
    }
    if (mainPrompt.present) {
      map['main_prompt'] = Variable<String>(mainPrompt.value);
    }
    if (reasoning.present) {
      map['reasoning'] = Variable<bool>(reasoning.value);
    }
    if (chatShieldColor.present) {
      map['chat_shield_color'] = Variable<int>(
        $AppSettingsTable.$converterchatShieldColorn.toSql(
          chatShieldColor.value,
        ),
      );
    }
    if (chatBaseTextColor.present) {
      map['chat_base_text_color'] = Variable<int>(
        $AppSettingsTable.$converterchatBaseTextColorn.toSql(
          chatBaseTextColor.value,
        ),
      );
    }
    if (chatQuoteTextColor.present) {
      map['chat_quote_text_color'] = Variable<int>(
        $AppSettingsTable.$converterchatQuoteTextColorn.toSql(
          chatQuoteTextColor.value,
        ),
      );
    }
    if (chatAsteriskTextColor.present) {
      map['chat_asterisk_text_color'] = Variable<int>(
        $AppSettingsTable.$converterchatAsteriskTextColorn.toSql(
          chatAsteriskTextColor.value,
        ),
      );
    }
    if (chatCharacterNameColor.present) {
      map['chat_character_name_color'] = Variable<int>(
        $AppSettingsTable.$converterchatCharacterNameColorn.toSql(
          chatCharacterNameColor.value,
        ),
      );
    }
    if (chatPersonaNameColor.present) {
      map['chat_persona_name_color'] = Variable<int>(
        $AppSettingsTable.$converterchatPersonaNameColorn.toSql(
          chatPersonaNameColor.value,
        ),
      );
    }
    if (chatFontSize.present) {
      map['chatFontSize'] = Variable<double>(chatFontSize.value);
    }
    if (enableChatShield.present) {
      map['enable_chat_shield'] = Variable<bool>(enableChatShield.value);
    }
    if (isDarkMode.present) {
      map['is_dark_mode'] = Variable<bool>(isDarkMode.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AppSettingsCompanion(')
          ..write('id: $id, ')
          ..write('defaultPersonaId: $defaultPersonaId, ')
          ..write('apiUrl: $apiUrl, ')
          ..write('apiKey: $apiKey, ')
          ..write('modelId: $modelId, ')
          ..write('deepseekApiKey: $deepseekApiKey, ')
          ..write('deepseekModelId: $deepseekModelId, ')
          ..write('openrouterApiKey: $openrouterApiKey, ')
          ..write('openrouterModelId: $openrouterModelId, ')
          ..write('openrouterProvider: $openrouterProvider, ')
          ..write('customApiUrl: $customApiUrl, ')
          ..write('customApiKey: $customApiKey, ')
          ..write('customModelId: $customModelId, ')
          ..write('contextSize: $contextSize, ')
          ..write('maxTokens: $maxTokens, ')
          ..write('temperature: $temperature, ')
          ..write('frequencyPenalty: $frequencyPenalty, ')
          ..write('presencePenalty: $presencePenalty, ')
          ..write('topK: $topK, ')
          ..write('topP: $topP, ')
          ..write('repetitionPenalty: $repetitionPenalty, ')
          ..write('minP: $minP, ')
          ..write('topA: $topA, ')
          ..write('mainPrompt: $mainPrompt, ')
          ..write('reasoning: $reasoning, ')
          ..write('chatShieldColor: $chatShieldColor, ')
          ..write('chatBaseTextColor: $chatBaseTextColor, ')
          ..write('chatQuoteTextColor: $chatQuoteTextColor, ')
          ..write('chatAsteriskTextColor: $chatAsteriskTextColor, ')
          ..write('chatCharacterNameColor: $chatCharacterNameColor, ')
          ..write('chatPersonaNameColor: $chatPersonaNameColor, ')
          ..write('chatFontSize: $chatFontSize, ')
          ..write('enableChatShield: $enableChatShield, ')
          ..write('isDarkMode: $isDarkMode')
          ..write(')'))
        .toString();
  }
}

class $CharacterExpressionsTable extends CharacterExpressions
    with TableInfo<$CharacterExpressionsTable, ExpressionModel> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CharacterExpressionsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _characterIdMeta = const VerificationMeta(
    'characterId',
  );
  @override
  late final GeneratedColumn<int> characterId = GeneratedColumn<int>(
    'character_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES characters (id) ON DELETE CASCADE',
    ),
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
  static const VerificationMeta _meaningMeta = const VerificationMeta(
    'meaning',
  );
  @override
  late final GeneratedColumn<String> meaning = GeneratedColumn<String>(
    'meaning',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sheetMeta = const VerificationMeta('sheet');
  @override
  late final GeneratedColumn<int> sheet = GeneratedColumn<int>(
    'sheet',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _expressionImgPathMeta = const VerificationMeta(
    'expressionImgPath',
  );
  @override
  late final GeneratedColumn<String> expressionImgPath =
      GeneratedColumn<String>(
        'expression_img_path',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    characterId,
    name,
    meaning,
    sheet,
    expressionImgPath,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'character_expressions';
  @override
  VerificationContext validateIntegrity(
    Insertable<ExpressionModel> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('character_id')) {
      context.handle(
        _characterIdMeta,
        characterId.isAcceptableOrUnknown(
          data['character_id']!,
          _characterIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_characterIdMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('meaning')) {
      context.handle(
        _meaningMeta,
        meaning.isAcceptableOrUnknown(data['meaning']!, _meaningMeta),
      );
    } else if (isInserting) {
      context.missing(_meaningMeta);
    }
    if (data.containsKey('sheet')) {
      context.handle(
        _sheetMeta,
        sheet.isAcceptableOrUnknown(data['sheet']!, _sheetMeta),
      );
    }
    if (data.containsKey('expression_img_path')) {
      context.handle(
        _expressionImgPathMeta,
        expressionImgPath.isAcceptableOrUnknown(
          data['expression_img_path']!,
          _expressionImgPathMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_expressionImgPathMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ExpressionModel map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ExpressionModel(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      characterId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}character_id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      meaning: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}meaning'],
      )!,
      expressionImgPath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}expression_img_path'],
      )!,
      sheet: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sheet'],
      )!,
    );
  }

  @override
  $CharacterExpressionsTable createAlias(String alias) {
    return $CharacterExpressionsTable(attachedDatabase, alias);
  }
}

class CharacterExpressionsCompanion extends UpdateCompanion<ExpressionModel> {
  final Value<int> id;
  final Value<int> characterId;
  final Value<String> name;
  final Value<String> meaning;
  final Value<int> sheet;
  final Value<String> expressionImgPath;
  const CharacterExpressionsCompanion({
    this.id = const Value.absent(),
    this.characterId = const Value.absent(),
    this.name = const Value.absent(),
    this.meaning = const Value.absent(),
    this.sheet = const Value.absent(),
    this.expressionImgPath = const Value.absent(),
  });
  CharacterExpressionsCompanion.insert({
    this.id = const Value.absent(),
    required int characterId,
    required String name,
    required String meaning,
    this.sheet = const Value.absent(),
    required String expressionImgPath,
  }) : characterId = Value(characterId),
       name = Value(name),
       meaning = Value(meaning),
       expressionImgPath = Value(expressionImgPath);
  static Insertable<ExpressionModel> custom({
    Expression<int>? id,
    Expression<int>? characterId,
    Expression<String>? name,
    Expression<String>? meaning,
    Expression<int>? sheet,
    Expression<String>? expressionImgPath,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (characterId != null) 'character_id': characterId,
      if (name != null) 'name': name,
      if (meaning != null) 'meaning': meaning,
      if (sheet != null) 'sheet': sheet,
      if (expressionImgPath != null) 'expression_img_path': expressionImgPath,
    });
  }

  CharacterExpressionsCompanion copyWith({
    Value<int>? id,
    Value<int>? characterId,
    Value<String>? name,
    Value<String>? meaning,
    Value<int>? sheet,
    Value<String>? expressionImgPath,
  }) {
    return CharacterExpressionsCompanion(
      id: id ?? this.id,
      characterId: characterId ?? this.characterId,
      name: name ?? this.name,
      meaning: meaning ?? this.meaning,
      sheet: sheet ?? this.sheet,
      expressionImgPath: expressionImgPath ?? this.expressionImgPath,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (characterId.present) {
      map['character_id'] = Variable<int>(characterId.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (meaning.present) {
      map['meaning'] = Variable<String>(meaning.value);
    }
    if (sheet.present) {
      map['sheet'] = Variable<int>(sheet.value);
    }
    if (expressionImgPath.present) {
      map['expression_img_path'] = Variable<String>(expressionImgPath.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CharacterExpressionsCompanion(')
          ..write('id: $id, ')
          ..write('characterId: $characterId, ')
          ..write('name: $name, ')
          ..write('meaning: $meaning, ')
          ..write('sheet: $sheet, ')
          ..write('expressionImgPath: $expressionImgPath')
          ..write(')'))
        .toString();
  }
}

class $VnMessagesTable extends VnMessages
    with TableInfo<$VnMessagesTable, VnMessage> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $VnMessagesTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _chatIdMeta = const VerificationMeta('chatId');
  @override
  late final GeneratedColumn<int> chatId = GeneratedColumn<int>(
    'chat_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES chats (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _senderIdMeta = const VerificationMeta(
    'senderId',
  );
  @override
  late final GeneratedColumn<int> senderId = GeneratedColumn<int>(
    'sender_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES characters (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _isPersonaMeta = const VerificationMeta(
    'isPersona',
  );
  @override
  late final GeneratedColumn<bool> isPersona = GeneratedColumn<bool>(
    'is_persona',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_persona" IN (0, 1))',
    ),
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
  static const VerificationMeta _timestampMeta = const VerificationMeta(
    'timestamp',
  );
  @override
  late final GeneratedColumn<DateTime> timestamp = GeneratedColumn<DateTime>(
    'timestamp',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _expressionMeta = const VerificationMeta(
    'expression',
  );
  @override
  late final GeneratedColumn<String> expression = GeneratedColumn<String>(
    'expression',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    chatId,
    senderId,
    isPersona,
    content,
    timestamp,
    expression,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'vn_messages';
  @override
  VerificationContext validateIntegrity(
    Insertable<VnMessage> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('chat_id')) {
      context.handle(
        _chatIdMeta,
        chatId.isAcceptableOrUnknown(data['chat_id']!, _chatIdMeta),
      );
    } else if (isInserting) {
      context.missing(_chatIdMeta);
    }
    if (data.containsKey('sender_id')) {
      context.handle(
        _senderIdMeta,
        senderId.isAcceptableOrUnknown(data['sender_id']!, _senderIdMeta),
      );
    } else if (isInserting) {
      context.missing(_senderIdMeta);
    }
    if (data.containsKey('is_persona')) {
      context.handle(
        _isPersonaMeta,
        isPersona.isAcceptableOrUnknown(data['is_persona']!, _isPersonaMeta),
      );
    } else if (isInserting) {
      context.missing(_isPersonaMeta);
    }
    if (data.containsKey('content')) {
      context.handle(
        _contentMeta,
        content.isAcceptableOrUnknown(data['content']!, _contentMeta),
      );
    } else if (isInserting) {
      context.missing(_contentMeta);
    }
    if (data.containsKey('timestamp')) {
      context.handle(
        _timestampMeta,
        timestamp.isAcceptableOrUnknown(data['timestamp']!, _timestampMeta),
      );
    } else if (isInserting) {
      context.missing(_timestampMeta);
    }
    if (data.containsKey('expression')) {
      context.handle(
        _expressionMeta,
        expression.isAcceptableOrUnknown(data['expression']!, _expressionMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  VnMessage map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return VnMessage(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      chatId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}chat_id'],
      )!,
      senderId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sender_id'],
      )!,
      isPersona: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_persona'],
      )!,
      content: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}content'],
      )!,
      timestamp: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}timestamp'],
      )!,
      expression: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}expression'],
      ),
    );
  }

  @override
  $VnMessagesTable createAlias(String alias) {
    return $VnMessagesTable(attachedDatabase, alias);
  }
}

class VnMessagesCompanion extends UpdateCompanion<VnMessage> {
  final Value<int> id;
  final Value<int> chatId;
  final Value<int> senderId;
  final Value<bool> isPersona;
  final Value<String> content;
  final Value<DateTime> timestamp;
  final Value<String?> expression;
  const VnMessagesCompanion({
    this.id = const Value.absent(),
    this.chatId = const Value.absent(),
    this.senderId = const Value.absent(),
    this.isPersona = const Value.absent(),
    this.content = const Value.absent(),
    this.timestamp = const Value.absent(),
    this.expression = const Value.absent(),
  });
  VnMessagesCompanion.insert({
    this.id = const Value.absent(),
    required int chatId,
    required int senderId,
    required bool isPersona,
    required String content,
    required DateTime timestamp,
    this.expression = const Value.absent(),
  }) : chatId = Value(chatId),
       senderId = Value(senderId),
       isPersona = Value(isPersona),
       content = Value(content),
       timestamp = Value(timestamp);
  static Insertable<VnMessage> custom({
    Expression<int>? id,
    Expression<int>? chatId,
    Expression<int>? senderId,
    Expression<bool>? isPersona,
    Expression<String>? content,
    Expression<DateTime>? timestamp,
    Expression<String>? expression,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (chatId != null) 'chat_id': chatId,
      if (senderId != null) 'sender_id': senderId,
      if (isPersona != null) 'is_persona': isPersona,
      if (content != null) 'content': content,
      if (timestamp != null) 'timestamp': timestamp,
      if (expression != null) 'expression': expression,
    });
  }

  VnMessagesCompanion copyWith({
    Value<int>? id,
    Value<int>? chatId,
    Value<int>? senderId,
    Value<bool>? isPersona,
    Value<String>? content,
    Value<DateTime>? timestamp,
    Value<String?>? expression,
  }) {
    return VnMessagesCompanion(
      id: id ?? this.id,
      chatId: chatId ?? this.chatId,
      senderId: senderId ?? this.senderId,
      isPersona: isPersona ?? this.isPersona,
      content: content ?? this.content,
      timestamp: timestamp ?? this.timestamp,
      expression: expression ?? this.expression,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (chatId.present) {
      map['chat_id'] = Variable<int>(chatId.value);
    }
    if (senderId.present) {
      map['sender_id'] = Variable<int>(senderId.value);
    }
    if (isPersona.present) {
      map['is_persona'] = Variable<bool>(isPersona.value);
    }
    if (content.present) {
      map['content'] = Variable<String>(content.value);
    }
    if (timestamp.present) {
      map['timestamp'] = Variable<DateTime>(timestamp.value);
    }
    if (expression.present) {
      map['expression'] = Variable<String>(expression.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('VnMessagesCompanion(')
          ..write('id: $id, ')
          ..write('chatId: $chatId, ')
          ..write('senderId: $senderId, ')
          ..write('isPersona: $isPersona, ')
          ..write('content: $content, ')
          ..write('timestamp: $timestamp, ')
          ..write('expression: $expression')
          ..write(')'))
        .toString();
  }
}

class $GroupsTable extends Groups with TableInfo<$GroupsTable, GroupModel> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $GroupsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _characterId1Meta = const VerificationMeta(
    'characterId1',
  );
  @override
  late final GeneratedColumn<int> characterId1 = GeneratedColumn<int>(
    'character_id1',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES characters (id)',
    ),
  );
  static const VerificationMeta _characterId2Meta = const VerificationMeta(
    'characterId2',
  );
  @override
  late final GeneratedColumn<int> characterId2 = GeneratedColumn<int>(
    'character_id2',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES characters (id)',
    ),
  );
  @override
  List<GeneratedColumn> get $columns => [id, name, characterId1, characterId2];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'groups';
  @override
  VerificationContext validateIntegrity(
    Insertable<GroupModel> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    }
    if (data.containsKey('character_id1')) {
      context.handle(
        _characterId1Meta,
        characterId1.isAcceptableOrUnknown(
          data['character_id1']!,
          _characterId1Meta,
        ),
      );
    } else if (isInserting) {
      context.missing(_characterId1Meta);
    }
    if (data.containsKey('character_id2')) {
      context.handle(
        _characterId2Meta,
        characterId2.isAcceptableOrUnknown(
          data['character_id2']!,
          _characterId2Meta,
        ),
      );
    } else if (isInserting) {
      context.missing(_characterId2Meta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  GroupModel map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return GroupModel(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      ),
      characterId1: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}character_id1'],
      )!,
      characterId2: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}character_id2'],
      )!,
    );
  }

  @override
  $GroupsTable createAlias(String alias) {
    return $GroupsTable(attachedDatabase, alias);
  }
}

class GroupsCompanion extends UpdateCompanion<GroupModel> {
  final Value<int> id;
  final Value<String?> name;
  final Value<int> characterId1;
  final Value<int> characterId2;
  const GroupsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.characterId1 = const Value.absent(),
    this.characterId2 = const Value.absent(),
  });
  GroupsCompanion.insert({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    required int characterId1,
    required int characterId2,
  }) : characterId1 = Value(characterId1),
       characterId2 = Value(characterId2);
  static Insertable<GroupModel> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<int>? characterId1,
    Expression<int>? characterId2,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (characterId1 != null) 'character_id1': characterId1,
      if (characterId2 != null) 'character_id2': characterId2,
    });
  }

  GroupsCompanion copyWith({
    Value<int>? id,
    Value<String?>? name,
    Value<int>? characterId1,
    Value<int>? characterId2,
  }) {
    return GroupsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      characterId1: characterId1 ?? this.characterId1,
      characterId2: characterId2 ?? this.characterId2,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (characterId1.present) {
      map['character_id1'] = Variable<int>(characterId1.value);
    }
    if (characterId2.present) {
      map['character_id2'] = Variable<int>(characterId2.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('GroupsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('characterId1: $characterId1, ')
          ..write('characterId2: $characterId2')
          ..write(')'))
        .toString();
  }
}

class $GroupVisualNovelScenariosTable extends GroupVisualNovelScenarios
    with
        TableInfo<
          $GroupVisualNovelScenariosTable,
          GroupVisualNovelScenarioModel
        > {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $GroupVisualNovelScenariosTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _groupIdMeta = const VerificationMeta(
    'groupId',
  );
  @override
  late final GeneratedColumn<int> groupId = GeneratedColumn<int>(
    'group_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES "groups" (id) ON DELETE CASCADE',
    ),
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
  static const VerificationMeta _scenarioSummaryMeta = const VerificationMeta(
    'scenarioSummary',
  );
  @override
  late final GeneratedColumn<String> scenarioSummary = GeneratedColumn<String>(
    'scenario_summary',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _backgroundImgPathMeta = const VerificationMeta(
    'backgroundImgPath',
  );
  @override
  late final GeneratedColumn<String> backgroundImgPath =
      GeneratedColumn<String>(
        'background_img_path',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _initialExpressionSheetMeta =
      const VerificationMeta('initialExpressionSheet');
  @override
  late final GeneratedColumn<int> initialExpressionSheet = GeneratedColumn<int>(
    'initial_expression_sheet',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    groupId,
    content,
    scenarioSummary,
    backgroundImgPath,
    initialExpressionSheet,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'group_visual_novel_scenarios';
  @override
  VerificationContext validateIntegrity(
    Insertable<GroupVisualNovelScenarioModel> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('group_id')) {
      context.handle(
        _groupIdMeta,
        groupId.isAcceptableOrUnknown(data['group_id']!, _groupIdMeta),
      );
    } else if (isInserting) {
      context.missing(_groupIdMeta);
    }
    if (data.containsKey('content')) {
      context.handle(
        _contentMeta,
        content.isAcceptableOrUnknown(data['content']!, _contentMeta),
      );
    } else if (isInserting) {
      context.missing(_contentMeta);
    }
    if (data.containsKey('scenario_summary')) {
      context.handle(
        _scenarioSummaryMeta,
        scenarioSummary.isAcceptableOrUnknown(
          data['scenario_summary']!,
          _scenarioSummaryMeta,
        ),
      );
    }
    if (data.containsKey('background_img_path')) {
      context.handle(
        _backgroundImgPathMeta,
        backgroundImgPath.isAcceptableOrUnknown(
          data['background_img_path']!,
          _backgroundImgPathMeta,
        ),
      );
    }
    if (data.containsKey('initial_expression_sheet')) {
      context.handle(
        _initialExpressionSheetMeta,
        initialExpressionSheet.isAcceptableOrUnknown(
          data['initial_expression_sheet']!,
          _initialExpressionSheetMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  GroupVisualNovelScenarioModel map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return GroupVisualNovelScenarioModel(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      groupId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}group_id'],
      )!,
      content: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}content'],
      )!,
      scenarioSummary: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}scenario_summary'],
      ),
      backgroundImgPath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}background_img_path'],
      ),
      initialExpressionSheet: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}initial_expression_sheet'],
      )!,
    );
  }

  @override
  $GroupVisualNovelScenariosTable createAlias(String alias) {
    return $GroupVisualNovelScenariosTable(attachedDatabase, alias);
  }
}

class GroupVisualNovelScenariosCompanion
    extends UpdateCompanion<GroupVisualNovelScenarioModel> {
  final Value<int> id;
  final Value<int> groupId;
  final Value<String> content;
  final Value<String?> scenarioSummary;
  final Value<String?> backgroundImgPath;
  final Value<int> initialExpressionSheet;
  const GroupVisualNovelScenariosCompanion({
    this.id = const Value.absent(),
    this.groupId = const Value.absent(),
    this.content = const Value.absent(),
    this.scenarioSummary = const Value.absent(),
    this.backgroundImgPath = const Value.absent(),
    this.initialExpressionSheet = const Value.absent(),
  });
  GroupVisualNovelScenariosCompanion.insert({
    this.id = const Value.absent(),
    required int groupId,
    required String content,
    this.scenarioSummary = const Value.absent(),
    this.backgroundImgPath = const Value.absent(),
    this.initialExpressionSheet = const Value.absent(),
  }) : groupId = Value(groupId),
       content = Value(content);
  static Insertable<GroupVisualNovelScenarioModel> custom({
    Expression<int>? id,
    Expression<int>? groupId,
    Expression<String>? content,
    Expression<String>? scenarioSummary,
    Expression<String>? backgroundImgPath,
    Expression<int>? initialExpressionSheet,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (groupId != null) 'group_id': groupId,
      if (content != null) 'content': content,
      if (scenarioSummary != null) 'scenario_summary': scenarioSummary,
      if (backgroundImgPath != null) 'background_img_path': backgroundImgPath,
      if (initialExpressionSheet != null)
        'initial_expression_sheet': initialExpressionSheet,
    });
  }

  GroupVisualNovelScenariosCompanion copyWith({
    Value<int>? id,
    Value<int>? groupId,
    Value<String>? content,
    Value<String?>? scenarioSummary,
    Value<String?>? backgroundImgPath,
    Value<int>? initialExpressionSheet,
  }) {
    return GroupVisualNovelScenariosCompanion(
      id: id ?? this.id,
      groupId: groupId ?? this.groupId,
      content: content ?? this.content,
      scenarioSummary: scenarioSummary ?? this.scenarioSummary,
      backgroundImgPath: backgroundImgPath ?? this.backgroundImgPath,
      initialExpressionSheet:
          initialExpressionSheet ?? this.initialExpressionSheet,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (groupId.present) {
      map['group_id'] = Variable<int>(groupId.value);
    }
    if (content.present) {
      map['content'] = Variable<String>(content.value);
    }
    if (scenarioSummary.present) {
      map['scenario_summary'] = Variable<String>(scenarioSummary.value);
    }
    if (backgroundImgPath.present) {
      map['background_img_path'] = Variable<String>(backgroundImgPath.value);
    }
    if (initialExpressionSheet.present) {
      map['initial_expression_sheet'] = Variable<int>(
        initialExpressionSheet.value,
      );
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('GroupVisualNovelScenariosCompanion(')
          ..write('id: $id, ')
          ..write('groupId: $groupId, ')
          ..write('content: $content, ')
          ..write('scenarioSummary: $scenarioSummary, ')
          ..write('backgroundImgPath: $backgroundImgPath, ')
          ..write('initialExpressionSheet: $initialExpressionSheet')
          ..write(')'))
        .toString();
  }
}

class $GroupExpressionsTable extends GroupExpressions
    with TableInfo<$GroupExpressionsTable, GroupExpressionModel> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $GroupExpressionsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _meaningMeta = const VerificationMeta(
    'meaning',
  );
  @override
  late final GeneratedColumn<String> meaning = GeneratedColumn<String>(
    'meaning',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _vnScenarioIdMeta = const VerificationMeta(
    'vnScenarioId',
  );
  @override
  late final GeneratedColumn<int> vnScenarioId = GeneratedColumn<int>(
    'vn_scenario_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES group_visual_novel_scenarios (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _characterIdMeta = const VerificationMeta(
    'characterId',
  );
  @override
  late final GeneratedColumn<int> characterId = GeneratedColumn<int>(
    'character_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES characters (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _nudeMeta = const VerificationMeta('nude');
  @override
  late final GeneratedColumn<bool> nude = GeneratedColumn<bool>(
    'nude',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("nude" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _sheetMeta = const VerificationMeta('sheet');
  @override
  late final GeneratedColumn<int> sheet = GeneratedColumn<int>(
    'sheet',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _expressionImgPathMeta = const VerificationMeta(
    'expressionImgPath',
  );
  @override
  late final GeneratedColumn<String> expressionImgPath =
      GeneratedColumn<String>(
        'expression_img_path',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    meaning,
    vnScenarioId,
    characterId,
    nude,
    sheet,
    expressionImgPath,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'group_expressions';
  @override
  VerificationContext validateIntegrity(
    Insertable<GroupExpressionModel> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('meaning')) {
      context.handle(
        _meaningMeta,
        meaning.isAcceptableOrUnknown(data['meaning']!, _meaningMeta),
      );
    } else if (isInserting) {
      context.missing(_meaningMeta);
    }
    if (data.containsKey('vn_scenario_id')) {
      context.handle(
        _vnScenarioIdMeta,
        vnScenarioId.isAcceptableOrUnknown(
          data['vn_scenario_id']!,
          _vnScenarioIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_vnScenarioIdMeta);
    }
    if (data.containsKey('character_id')) {
      context.handle(
        _characterIdMeta,
        characterId.isAcceptableOrUnknown(
          data['character_id']!,
          _characterIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_characterIdMeta);
    }
    if (data.containsKey('nude')) {
      context.handle(
        _nudeMeta,
        nude.isAcceptableOrUnknown(data['nude']!, _nudeMeta),
      );
    }
    if (data.containsKey('sheet')) {
      context.handle(
        _sheetMeta,
        sheet.isAcceptableOrUnknown(data['sheet']!, _sheetMeta),
      );
    }
    if (data.containsKey('expression_img_path')) {
      context.handle(
        _expressionImgPathMeta,
        expressionImgPath.isAcceptableOrUnknown(
          data['expression_img_path']!,
          _expressionImgPathMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_expressionImgPathMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  GroupExpressionModel map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return GroupExpressionModel(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      meaning: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}meaning'],
      )!,
      vnScenarioId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}vn_scenario_id'],
      )!,
      characterId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}character_id'],
      )!,
      expressionImgPath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}expression_img_path'],
      )!,
      sheet: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sheet'],
      )!,
      nude: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}nude'],
      )!,
    );
  }

  @override
  $GroupExpressionsTable createAlias(String alias) {
    return $GroupExpressionsTable(attachedDatabase, alias);
  }
}

class GroupExpressionsCompanion extends UpdateCompanion<GroupExpressionModel> {
  final Value<int> id;
  final Value<String> name;
  final Value<String> meaning;
  final Value<int> vnScenarioId;
  final Value<int> characterId;
  final Value<bool> nude;
  final Value<int> sheet;
  final Value<String> expressionImgPath;
  const GroupExpressionsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.meaning = const Value.absent(),
    this.vnScenarioId = const Value.absent(),
    this.characterId = const Value.absent(),
    this.nude = const Value.absent(),
    this.sheet = const Value.absent(),
    this.expressionImgPath = const Value.absent(),
  });
  GroupExpressionsCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    required String meaning,
    required int vnScenarioId,
    required int characterId,
    this.nude = const Value.absent(),
    this.sheet = const Value.absent(),
    required String expressionImgPath,
  }) : name = Value(name),
       meaning = Value(meaning),
       vnScenarioId = Value(vnScenarioId),
       characterId = Value(characterId),
       expressionImgPath = Value(expressionImgPath);
  static Insertable<GroupExpressionModel> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<String>? meaning,
    Expression<int>? vnScenarioId,
    Expression<int>? characterId,
    Expression<bool>? nude,
    Expression<int>? sheet,
    Expression<String>? expressionImgPath,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (meaning != null) 'meaning': meaning,
      if (vnScenarioId != null) 'vn_scenario_id': vnScenarioId,
      if (characterId != null) 'character_id': characterId,
      if (nude != null) 'nude': nude,
      if (sheet != null) 'sheet': sheet,
      if (expressionImgPath != null) 'expression_img_path': expressionImgPath,
    });
  }

  GroupExpressionsCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<String>? meaning,
    Value<int>? vnScenarioId,
    Value<int>? characterId,
    Value<bool>? nude,
    Value<int>? sheet,
    Value<String>? expressionImgPath,
  }) {
    return GroupExpressionsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      meaning: meaning ?? this.meaning,
      vnScenarioId: vnScenarioId ?? this.vnScenarioId,
      characterId: characterId ?? this.characterId,
      nude: nude ?? this.nude,
      sheet: sheet ?? this.sheet,
      expressionImgPath: expressionImgPath ?? this.expressionImgPath,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (meaning.present) {
      map['meaning'] = Variable<String>(meaning.value);
    }
    if (vnScenarioId.present) {
      map['vn_scenario_id'] = Variable<int>(vnScenarioId.value);
    }
    if (characterId.present) {
      map['character_id'] = Variable<int>(characterId.value);
    }
    if (nude.present) {
      map['nude'] = Variable<bool>(nude.value);
    }
    if (sheet.present) {
      map['sheet'] = Variable<int>(sheet.value);
    }
    if (expressionImgPath.present) {
      map['expression_img_path'] = Variable<String>(expressionImgPath.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('GroupExpressionsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('meaning: $meaning, ')
          ..write('vnScenarioId: $vnScenarioId, ')
          ..write('characterId: $characterId, ')
          ..write('nude: $nude, ')
          ..write('sheet: $sheet, ')
          ..write('expressionImgPath: $expressionImgPath')
          ..write(')'))
        .toString();
  }
}

class $VnGroupMessagesTable extends VnGroupMessages
    with TableInfo<$VnGroupMessagesTable, VnGroupMessage> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $VnGroupMessagesTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _chatIdMeta = const VerificationMeta('chatId');
  @override
  late final GeneratedColumn<int> chatId = GeneratedColumn<int>(
    'chat_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES chats (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _isPersonaMeta = const VerificationMeta(
    'isPersona',
  );
  @override
  late final GeneratedColumn<bool> isPersona = GeneratedColumn<bool>(
    'is_persona',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_persona" IN (0, 1))',
    ),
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
  static const VerificationMeta _timestampMeta = const VerificationMeta(
    'timestamp',
  );
  @override
  late final GeneratedColumn<DateTime> timestamp = GeneratedColumn<DateTime>(
    'timestamp',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _expressionMeta = const VerificationMeta(
    'expression',
  );
  @override
  late final GeneratedColumn<String> expression = GeneratedColumn<String>(
    'expression',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    chatId,
    isPersona,
    content,
    timestamp,
    expression,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'vn_group_messages';
  @override
  VerificationContext validateIntegrity(
    Insertable<VnGroupMessage> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('chat_id')) {
      context.handle(
        _chatIdMeta,
        chatId.isAcceptableOrUnknown(data['chat_id']!, _chatIdMeta),
      );
    } else if (isInserting) {
      context.missing(_chatIdMeta);
    }
    if (data.containsKey('is_persona')) {
      context.handle(
        _isPersonaMeta,
        isPersona.isAcceptableOrUnknown(data['is_persona']!, _isPersonaMeta),
      );
    } else if (isInserting) {
      context.missing(_isPersonaMeta);
    }
    if (data.containsKey('content')) {
      context.handle(
        _contentMeta,
        content.isAcceptableOrUnknown(data['content']!, _contentMeta),
      );
    } else if (isInserting) {
      context.missing(_contentMeta);
    }
    if (data.containsKey('timestamp')) {
      context.handle(
        _timestampMeta,
        timestamp.isAcceptableOrUnknown(data['timestamp']!, _timestampMeta),
      );
    } else if (isInserting) {
      context.missing(_timestampMeta);
    }
    if (data.containsKey('expression')) {
      context.handle(
        _expressionMeta,
        expression.isAcceptableOrUnknown(data['expression']!, _expressionMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  VnGroupMessage map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return VnGroupMessage(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      chatId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}chat_id'],
      )!,
      isPersona: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_persona'],
      )!,
      content: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}content'],
      )!,
      timestamp: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}timestamp'],
      )!,
      expression: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}expression'],
      ),
    );
  }

  @override
  $VnGroupMessagesTable createAlias(String alias) {
    return $VnGroupMessagesTable(attachedDatabase, alias);
  }
}

class VnGroupMessagesCompanion extends UpdateCompanion<VnGroupMessage> {
  final Value<int> id;
  final Value<int> chatId;
  final Value<bool> isPersona;
  final Value<String> content;
  final Value<DateTime> timestamp;
  final Value<String?> expression;
  const VnGroupMessagesCompanion({
    this.id = const Value.absent(),
    this.chatId = const Value.absent(),
    this.isPersona = const Value.absent(),
    this.content = const Value.absent(),
    this.timestamp = const Value.absent(),
    this.expression = const Value.absent(),
  });
  VnGroupMessagesCompanion.insert({
    this.id = const Value.absent(),
    required int chatId,
    required bool isPersona,
    required String content,
    required DateTime timestamp,
    this.expression = const Value.absent(),
  }) : chatId = Value(chatId),
       isPersona = Value(isPersona),
       content = Value(content),
       timestamp = Value(timestamp);
  static Insertable<VnGroupMessage> custom({
    Expression<int>? id,
    Expression<int>? chatId,
    Expression<bool>? isPersona,
    Expression<String>? content,
    Expression<DateTime>? timestamp,
    Expression<String>? expression,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (chatId != null) 'chat_id': chatId,
      if (isPersona != null) 'is_persona': isPersona,
      if (content != null) 'content': content,
      if (timestamp != null) 'timestamp': timestamp,
      if (expression != null) 'expression': expression,
    });
  }

  VnGroupMessagesCompanion copyWith({
    Value<int>? id,
    Value<int>? chatId,
    Value<bool>? isPersona,
    Value<String>? content,
    Value<DateTime>? timestamp,
    Value<String?>? expression,
  }) {
    return VnGroupMessagesCompanion(
      id: id ?? this.id,
      chatId: chatId ?? this.chatId,
      isPersona: isPersona ?? this.isPersona,
      content: content ?? this.content,
      timestamp: timestamp ?? this.timestamp,
      expression: expression ?? this.expression,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (chatId.present) {
      map['chat_id'] = Variable<int>(chatId.value);
    }
    if (isPersona.present) {
      map['is_persona'] = Variable<bool>(isPersona.value);
    }
    if (content.present) {
      map['content'] = Variable<String>(content.value);
    }
    if (timestamp.present) {
      map['timestamp'] = Variable<DateTime>(timestamp.value);
    }
    if (expression.present) {
      map['expression'] = Variable<String>(expression.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('VnGroupMessagesCompanion(')
          ..write('id: $id, ')
          ..write('chatId: $chatId, ')
          ..write('isPersona: $isPersona, ')
          ..write('content: $content, ')
          ..write('timestamp: $timestamp, ')
          ..write('expression: $expression')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $CharactersTable characters = $CharactersTable(this);
  late final $VisualNovelScenariosTable visualNovelScenarios =
      $VisualNovelScenariosTable(this);
  late final $ChatsTable chats = $ChatsTable(this);
  late final $ParticipantsTable participants = $ParticipantsTable(this);
  late final $CgScenesTable cgScenes = $CgScenesTable(this);
  late final $TagsTable tags = $TagsTable(this);
  late final $CharacterTagsTable characterTags = $CharacterTagsTable(this);
  late final $AppSettingsTable appSettings = $AppSettingsTable(this);
  late final $CharacterExpressionsTable characterExpressions =
      $CharacterExpressionsTable(this);
  late final $VnMessagesTable vnMessages = $VnMessagesTable(this);
  late final $GroupsTable groups = $GroupsTable(this);
  late final $GroupVisualNovelScenariosTable groupVisualNovelScenarios =
      $GroupVisualNovelScenariosTable(this);
  late final $GroupExpressionsTable groupExpressions = $GroupExpressionsTable(
    this,
  );
  late final $VnGroupMessagesTable vnGroupMessages = $VnGroupMessagesTable(
    this,
  );
  late final Index idxChatScenario = Index(
    'idx_chat_scenario',
    'CREATE INDEX idx_chat_scenario ON chats (vn_scenario_id)',
  );
  late final Index idxParticipantChat = Index(
    'idx_participant_chat',
    'CREATE INDEX idx_participant_chat ON participants (chat_id)',
  );
  late final Index idxParticipantCharacter = Index(
    'idx_participant_character',
    'CREATE INDEX idx_participant_character ON participants (character_id)',
  );
  late final Index idxVnScenarioCharacter = Index(
    'idx_vn_scenario_character',
    'CREATE INDEX idx_vn_scenario_character ON visual_novel_scenarios (character_id)',
  );
  late final Index idxCgSceneScenario = Index(
    'idx_cg_scene_scenario',
    'CREATE INDEX idx_cg_scene_scenario ON cg_scenes (vn_scenario_id)',
  );
  late final Index idxChartagTag = Index(
    'idx_chartag_tag',
    'CREATE INDEX idx_chartag_tag ON character_tags (tag_id)',
  );
  late final Index idxChartagCharacter = Index(
    'idx_chartag_character',
    'CREATE INDEX idx_chartag_character ON character_tags (character_id)',
  );
  late final Index idxDefaultpersonaCharacter = Index(
    'idx_defaultpersona_character',
    'CREATE INDEX idx_defaultpersona_character ON app_settings (default_persona_id)',
  );
  late final Index idxCharacterExpressionCharacter = Index(
    'idx_character_expression_character',
    'CREATE INDEX idx_character_expression_character ON character_expressions (character_id)',
  );
  late final Index idxCharacterExpressionSheet = Index(
    'idx_character_expression_sheet',
    'CREATE INDEX idx_character_expression_sheet ON character_expressions (character_id, sheet)',
  );
  late final Index idxVnMessageChat = Index(
    'idx_vn_message_chat',
    'CREATE INDEX idx_vn_message_chat ON vn_messages (chat_id)',
  );
  late final Index idxVnMessageSender = Index(
    'idx_vn_message_sender',
    'CREATE INDEX idx_vn_message_sender ON vn_messages (sender_id)',
  );
  late final Index idxCharacter1Character = Index(
    'idx_character1_character',
    'CREATE INDEX idx_character1_character ON "groups" (character_id1)',
  );
  late final Index idxCharacter2Character = Index(
    'idx_character2_character',
    'CREATE INDEX idx_character2_character ON "groups" (character_id2)',
  );
  late final Index idxGroupVnScenarioGroup = Index(
    'idx_group_vn_scenario_group',
    'CREATE INDEX idx_group_vn_scenario_group ON group_visual_novel_scenarios (group_id)',
  );
  late final Index idxGroupExpressionScenario = Index(
    'idx_group_expression_scenario',
    'CREATE INDEX idx_group_expression_scenario ON group_expressions (vn_scenario_id)',
  );
  late final Index idxGroupExpressionCharacter = Index(
    'idx_group_expression_character',
    'CREATE INDEX idx_group_expression_character ON group_expressions (character_id)',
  );
  late final Index idxVnGroupMessageChat = Index(
    'idx_vn_group_message_chat',
    'CREATE INDEX idx_vn_group_message_chat ON vn_group_messages (chat_id)',
  );
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    characters,
    visualNovelScenarios,
    chats,
    participants,
    cgScenes,
    tags,
    characterTags,
    appSettings,
    characterExpressions,
    vnMessages,
    groups,
    groupVisualNovelScenarios,
    groupExpressions,
    vnGroupMessages,
    idxChatScenario,
    idxParticipantChat,
    idxParticipantCharacter,
    idxVnScenarioCharacter,
    idxCgSceneScenario,
    idxChartagTag,
    idxChartagCharacter,
    idxDefaultpersonaCharacter,
    idxCharacterExpressionCharacter,
    idxCharacterExpressionSheet,
    idxVnMessageChat,
    idxVnMessageSender,
    idxCharacter1Character,
    idxCharacter2Character,
    idxGroupVnScenarioGroup,
    idxGroupExpressionScenario,
    idxGroupExpressionCharacter,
    idxVnGroupMessageChat,
  ];
  @override
  StreamQueryUpdateRules get streamUpdateRules => const StreamQueryUpdateRules([
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'characters',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('visual_novel_scenarios', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'visual_novel_scenarios',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('chats', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'chats',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('participants', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'characters',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('participants', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'visual_novel_scenarios',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('cg_scenes', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'tags',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('character_tags', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'characters',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('character_tags', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'characters',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('character_expressions', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'chats',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('vn_messages', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'characters',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('vn_messages', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'groups',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [
        TableUpdate('group_visual_novel_scenarios', kind: UpdateKind.delete),
      ],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'group_visual_novel_scenarios',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('group_expressions', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'characters',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('group_expressions', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'chats',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('vn_group_messages', kind: UpdateKind.delete)],
    ),
  ]);
}

typedef $$CharactersTableCreateCompanionBuilder =
    CharactersCompanion Function({
      Value<int> id,
      required String name,
      Value<String?> description,
      Value<String?> firstMessage,
      Value<String?> personalitySummary,
      Value<String?> scenario,
      Value<String?> exampleDialogue,
      Value<String?> author,
      Value<String?> photoPath,
      Value<String?> bannerPath,
      required bool isPersona,
    });
typedef $$CharactersTableUpdateCompanionBuilder =
    CharactersCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<String?> description,
      Value<String?> firstMessage,
      Value<String?> personalitySummary,
      Value<String?> scenario,
      Value<String?> exampleDialogue,
      Value<String?> author,
      Value<String?> photoPath,
      Value<String?> bannerPath,
      Value<bool> isPersona,
    });

final class $$CharactersTableReferences
    extends BaseReferences<_$AppDatabase, $CharactersTable, Character> {
  $$CharactersTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<
    $VisualNovelScenariosTable,
    List<VisualNovelScenarioModel>
  >
  _visualNovelScenariosRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.visualNovelScenarios,
        aliasName: $_aliasNameGenerator(
          db.characters.id,
          db.visualNovelScenarios.characterId,
        ),
      );

  $$VisualNovelScenariosTableProcessedTableManager
  get visualNovelScenariosRefs {
    final manager = $$VisualNovelScenariosTableTableManager(
      $_db,
      $_db.visualNovelScenarios,
    ).filter((f) => f.characterId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _visualNovelScenariosRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$ParticipantsTable, List<Participant>>
  _participantsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.participants,
    aliasName: $_aliasNameGenerator(
      db.characters.id,
      db.participants.characterId,
    ),
  );

  $$ParticipantsTableProcessedTableManager get participantsRefs {
    final manager = $$ParticipantsTableTableManager(
      $_db,
      $_db.participants,
    ).filter((f) => f.characterId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_participantsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$CharacterTagsTable, List<CharacterTag>>
  _characterTagsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.characterTags,
    aliasName: $_aliasNameGenerator(
      db.characters.id,
      db.characterTags.characterId,
    ),
  );

  $$CharacterTagsTableProcessedTableManager get characterTagsRefs {
    final manager = $$CharacterTagsTableTableManager(
      $_db,
      $_db.characterTags,
    ).filter((f) => f.characterId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_characterTagsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$AppSettingsTable, List<AppSetting>>
  _appSettingsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.appSettings,
    aliasName: $_aliasNameGenerator(
      db.characters.id,
      db.appSettings.defaultPersonaId,
    ),
  );

  $$AppSettingsTableProcessedTableManager get appSettingsRefs {
    final manager = $$AppSettingsTableTableManager(
      $_db,
      $_db.appSettings,
    ).filter((f) => f.defaultPersonaId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_appSettingsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$CharacterExpressionsTable, List<ExpressionModel>>
  _characterExpressionsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.characterExpressions,
        aliasName: $_aliasNameGenerator(
          db.characters.id,
          db.characterExpressions.characterId,
        ),
      );

  $$CharacterExpressionsTableProcessedTableManager
  get characterExpressionsRefs {
    final manager = $$CharacterExpressionsTableTableManager(
      $_db,
      $_db.characterExpressions,
    ).filter((f) => f.characterId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _characterExpressionsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$VnMessagesTable, List<VnMessage>>
  _vnMessagesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.vnMessages,
    aliasName: $_aliasNameGenerator(db.characters.id, db.vnMessages.senderId),
  );

  $$VnMessagesTableProcessedTableManager get vnMessagesRefs {
    final manager = $$VnMessagesTableTableManager(
      $_db,
      $_db.vnMessages,
    ).filter((f) => f.senderId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_vnMessagesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$GroupExpressionsTable, List<GroupExpressionModel>>
  _groupExpressionsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.groupExpressions,
    aliasName: $_aliasNameGenerator(
      db.characters.id,
      db.groupExpressions.characterId,
    ),
  );

  $$GroupExpressionsTableProcessedTableManager get groupExpressionsRefs {
    final manager = $$GroupExpressionsTableTableManager(
      $_db,
      $_db.groupExpressions,
    ).filter((f) => f.characterId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _groupExpressionsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$CharactersTableFilterComposer
    extends Composer<_$AppDatabase, $CharactersTable> {
  $$CharactersTableFilterComposer({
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

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get firstMessage => $composableBuilder(
    column: $table.firstMessage,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get personalitySummary => $composableBuilder(
    column: $table.personalitySummary,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get scenario => $composableBuilder(
    column: $table.scenario,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get exampleDialogue => $composableBuilder(
    column: $table.exampleDialogue,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get author => $composableBuilder(
    column: $table.author,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get photoPath => $composableBuilder(
    column: $table.photoPath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get bannerPath => $composableBuilder(
    column: $table.bannerPath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isPersona => $composableBuilder(
    column: $table.isPersona,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> visualNovelScenariosRefs(
    Expression<bool> Function($$VisualNovelScenariosTableFilterComposer f) f,
  ) {
    final $$VisualNovelScenariosTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.visualNovelScenarios,
      getReferencedColumn: (t) => t.characterId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VisualNovelScenariosTableFilterComposer(
            $db: $db,
            $table: $db.visualNovelScenarios,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> participantsRefs(
    Expression<bool> Function($$ParticipantsTableFilterComposer f) f,
  ) {
    final $$ParticipantsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.participants,
      getReferencedColumn: (t) => t.characterId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ParticipantsTableFilterComposer(
            $db: $db,
            $table: $db.participants,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> characterTagsRefs(
    Expression<bool> Function($$CharacterTagsTableFilterComposer f) f,
  ) {
    final $$CharacterTagsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.characterTags,
      getReferencedColumn: (t) => t.characterId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CharacterTagsTableFilterComposer(
            $db: $db,
            $table: $db.characterTags,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> appSettingsRefs(
    Expression<bool> Function($$AppSettingsTableFilterComposer f) f,
  ) {
    final $$AppSettingsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.appSettings,
      getReferencedColumn: (t) => t.defaultPersonaId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AppSettingsTableFilterComposer(
            $db: $db,
            $table: $db.appSettings,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> characterExpressionsRefs(
    Expression<bool> Function($$CharacterExpressionsTableFilterComposer f) f,
  ) {
    final $$CharacterExpressionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.characterExpressions,
      getReferencedColumn: (t) => t.characterId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CharacterExpressionsTableFilterComposer(
            $db: $db,
            $table: $db.characterExpressions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> vnMessagesRefs(
    Expression<bool> Function($$VnMessagesTableFilterComposer f) f,
  ) {
    final $$VnMessagesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.vnMessages,
      getReferencedColumn: (t) => t.senderId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VnMessagesTableFilterComposer(
            $db: $db,
            $table: $db.vnMessages,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> groupExpressionsRefs(
    Expression<bool> Function($$GroupExpressionsTableFilterComposer f) f,
  ) {
    final $$GroupExpressionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.groupExpressions,
      getReferencedColumn: (t) => t.characterId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$GroupExpressionsTableFilterComposer(
            $db: $db,
            $table: $db.groupExpressions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$CharactersTableOrderingComposer
    extends Composer<_$AppDatabase, $CharactersTable> {
  $$CharactersTableOrderingComposer({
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

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get firstMessage => $composableBuilder(
    column: $table.firstMessage,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get personalitySummary => $composableBuilder(
    column: $table.personalitySummary,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get scenario => $composableBuilder(
    column: $table.scenario,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get exampleDialogue => $composableBuilder(
    column: $table.exampleDialogue,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get author => $composableBuilder(
    column: $table.author,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get photoPath => $composableBuilder(
    column: $table.photoPath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get bannerPath => $composableBuilder(
    column: $table.bannerPath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isPersona => $composableBuilder(
    column: $table.isPersona,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CharactersTableAnnotationComposer
    extends Composer<_$AppDatabase, $CharactersTable> {
  $$CharactersTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumn<String> get firstMessage => $composableBuilder(
    column: $table.firstMessage,
    builder: (column) => column,
  );

  GeneratedColumn<String> get personalitySummary => $composableBuilder(
    column: $table.personalitySummary,
    builder: (column) => column,
  );

  GeneratedColumn<String> get scenario =>
      $composableBuilder(column: $table.scenario, builder: (column) => column);

  GeneratedColumn<String> get exampleDialogue => $composableBuilder(
    column: $table.exampleDialogue,
    builder: (column) => column,
  );

  GeneratedColumn<String> get author =>
      $composableBuilder(column: $table.author, builder: (column) => column);

  GeneratedColumn<String> get photoPath =>
      $composableBuilder(column: $table.photoPath, builder: (column) => column);

  GeneratedColumn<String> get bannerPath => $composableBuilder(
    column: $table.bannerPath,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isPersona =>
      $composableBuilder(column: $table.isPersona, builder: (column) => column);

  Expression<T> visualNovelScenariosRefs<T extends Object>(
    Expression<T> Function($$VisualNovelScenariosTableAnnotationComposer a) f,
  ) {
    final $$VisualNovelScenariosTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.visualNovelScenarios,
          getReferencedColumn: (t) => t.characterId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$VisualNovelScenariosTableAnnotationComposer(
                $db: $db,
                $table: $db.visualNovelScenarios,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> participantsRefs<T extends Object>(
    Expression<T> Function($$ParticipantsTableAnnotationComposer a) f,
  ) {
    final $$ParticipantsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.participants,
      getReferencedColumn: (t) => t.characterId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ParticipantsTableAnnotationComposer(
            $db: $db,
            $table: $db.participants,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> characterTagsRefs<T extends Object>(
    Expression<T> Function($$CharacterTagsTableAnnotationComposer a) f,
  ) {
    final $$CharacterTagsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.characterTags,
      getReferencedColumn: (t) => t.characterId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CharacterTagsTableAnnotationComposer(
            $db: $db,
            $table: $db.characterTags,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> appSettingsRefs<T extends Object>(
    Expression<T> Function($$AppSettingsTableAnnotationComposer a) f,
  ) {
    final $$AppSettingsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.appSettings,
      getReferencedColumn: (t) => t.defaultPersonaId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AppSettingsTableAnnotationComposer(
            $db: $db,
            $table: $db.appSettings,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> characterExpressionsRefs<T extends Object>(
    Expression<T> Function($$CharacterExpressionsTableAnnotationComposer a) f,
  ) {
    final $$CharacterExpressionsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.characterExpressions,
          getReferencedColumn: (t) => t.characterId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$CharacterExpressionsTableAnnotationComposer(
                $db: $db,
                $table: $db.characterExpressions,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> vnMessagesRefs<T extends Object>(
    Expression<T> Function($$VnMessagesTableAnnotationComposer a) f,
  ) {
    final $$VnMessagesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.vnMessages,
      getReferencedColumn: (t) => t.senderId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VnMessagesTableAnnotationComposer(
            $db: $db,
            $table: $db.vnMessages,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> groupExpressionsRefs<T extends Object>(
    Expression<T> Function($$GroupExpressionsTableAnnotationComposer a) f,
  ) {
    final $$GroupExpressionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.groupExpressions,
      getReferencedColumn: (t) => t.characterId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$GroupExpressionsTableAnnotationComposer(
            $db: $db,
            $table: $db.groupExpressions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$CharactersTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CharactersTable,
          Character,
          $$CharactersTableFilterComposer,
          $$CharactersTableOrderingComposer,
          $$CharactersTableAnnotationComposer,
          $$CharactersTableCreateCompanionBuilder,
          $$CharactersTableUpdateCompanionBuilder,
          (Character, $$CharactersTableReferences),
          Character,
          PrefetchHooks Function({
            bool visualNovelScenariosRefs,
            bool participantsRefs,
            bool characterTagsRefs,
            bool appSettingsRefs,
            bool characterExpressionsRefs,
            bool vnMessagesRefs,
            bool groupExpressionsRefs,
          })
        > {
  $$CharactersTableTableManager(_$AppDatabase db, $CharactersTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CharactersTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CharactersTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CharactersTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String?> description = const Value.absent(),
                Value<String?> firstMessage = const Value.absent(),
                Value<String?> personalitySummary = const Value.absent(),
                Value<String?> scenario = const Value.absent(),
                Value<String?> exampleDialogue = const Value.absent(),
                Value<String?> author = const Value.absent(),
                Value<String?> photoPath = const Value.absent(),
                Value<String?> bannerPath = const Value.absent(),
                Value<bool> isPersona = const Value.absent(),
              }) => CharactersCompanion(
                id: id,
                name: name,
                description: description,
                firstMessage: firstMessage,
                personalitySummary: personalitySummary,
                scenario: scenario,
                exampleDialogue: exampleDialogue,
                author: author,
                photoPath: photoPath,
                bannerPath: bannerPath,
                isPersona: isPersona,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                Value<String?> description = const Value.absent(),
                Value<String?> firstMessage = const Value.absent(),
                Value<String?> personalitySummary = const Value.absent(),
                Value<String?> scenario = const Value.absent(),
                Value<String?> exampleDialogue = const Value.absent(),
                Value<String?> author = const Value.absent(),
                Value<String?> photoPath = const Value.absent(),
                Value<String?> bannerPath = const Value.absent(),
                required bool isPersona,
              }) => CharactersCompanion.insert(
                id: id,
                name: name,
                description: description,
                firstMessage: firstMessage,
                personalitySummary: personalitySummary,
                scenario: scenario,
                exampleDialogue: exampleDialogue,
                author: author,
                photoPath: photoPath,
                bannerPath: bannerPath,
                isPersona: isPersona,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$CharactersTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                visualNovelScenariosRefs = false,
                participantsRefs = false,
                characterTagsRefs = false,
                appSettingsRefs = false,
                characterExpressionsRefs = false,
                vnMessagesRefs = false,
                groupExpressionsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (visualNovelScenariosRefs) db.visualNovelScenarios,
                    if (participantsRefs) db.participants,
                    if (characterTagsRefs) db.characterTags,
                    if (appSettingsRefs) db.appSettings,
                    if (characterExpressionsRefs) db.characterExpressions,
                    if (vnMessagesRefs) db.vnMessages,
                    if (groupExpressionsRefs) db.groupExpressions,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (visualNovelScenariosRefs)
                        await $_getPrefetchedData<
                          Character,
                          $CharactersTable,
                          VisualNovelScenarioModel
                        >(
                          currentTable: table,
                          referencedTable: $$CharactersTableReferences
                              ._visualNovelScenariosRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$CharactersTableReferences(
                                db,
                                table,
                                p0,
                              ).visualNovelScenariosRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.characterId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (participantsRefs)
                        await $_getPrefetchedData<
                          Character,
                          $CharactersTable,
                          Participant
                        >(
                          currentTable: table,
                          referencedTable: $$CharactersTableReferences
                              ._participantsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$CharactersTableReferences(
                                db,
                                table,
                                p0,
                              ).participantsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.characterId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (characterTagsRefs)
                        await $_getPrefetchedData<
                          Character,
                          $CharactersTable,
                          CharacterTag
                        >(
                          currentTable: table,
                          referencedTable: $$CharactersTableReferences
                              ._characterTagsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$CharactersTableReferences(
                                db,
                                table,
                                p0,
                              ).characterTagsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.characterId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (appSettingsRefs)
                        await $_getPrefetchedData<
                          Character,
                          $CharactersTable,
                          AppSetting
                        >(
                          currentTable: table,
                          referencedTable: $$CharactersTableReferences
                              ._appSettingsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$CharactersTableReferences(
                                db,
                                table,
                                p0,
                              ).appSettingsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.defaultPersonaId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (characterExpressionsRefs)
                        await $_getPrefetchedData<
                          Character,
                          $CharactersTable,
                          ExpressionModel
                        >(
                          currentTable: table,
                          referencedTable: $$CharactersTableReferences
                              ._characterExpressionsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$CharactersTableReferences(
                                db,
                                table,
                                p0,
                              ).characterExpressionsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.characterId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (vnMessagesRefs)
                        await $_getPrefetchedData<
                          Character,
                          $CharactersTable,
                          VnMessage
                        >(
                          currentTable: table,
                          referencedTable: $$CharactersTableReferences
                              ._vnMessagesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$CharactersTableReferences(
                                db,
                                table,
                                p0,
                              ).vnMessagesRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.senderId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (groupExpressionsRefs)
                        await $_getPrefetchedData<
                          Character,
                          $CharactersTable,
                          GroupExpressionModel
                        >(
                          currentTable: table,
                          referencedTable: $$CharactersTableReferences
                              ._groupExpressionsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$CharactersTableReferences(
                                db,
                                table,
                                p0,
                              ).groupExpressionsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.characterId == item.id,
                              ),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$CharactersTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CharactersTable,
      Character,
      $$CharactersTableFilterComposer,
      $$CharactersTableOrderingComposer,
      $$CharactersTableAnnotationComposer,
      $$CharactersTableCreateCompanionBuilder,
      $$CharactersTableUpdateCompanionBuilder,
      (Character, $$CharactersTableReferences),
      Character,
      PrefetchHooks Function({
        bool visualNovelScenariosRefs,
        bool participantsRefs,
        bool characterTagsRefs,
        bool appSettingsRefs,
        bool characterExpressionsRefs,
        bool vnMessagesRefs,
        bool groupExpressionsRefs,
      })
    >;
typedef $$VisualNovelScenariosTableCreateCompanionBuilder =
    VisualNovelScenariosCompanion Function({
      Value<int> id,
      required int characterId,
      required String content,
      Value<String?> scenarioSummary,
      Value<String?> backgroundImgPath,
      Value<int> startingExpressionSheet,
    });
typedef $$VisualNovelScenariosTableUpdateCompanionBuilder =
    VisualNovelScenariosCompanion Function({
      Value<int> id,
      Value<int> characterId,
      Value<String> content,
      Value<String?> scenarioSummary,
      Value<String?> backgroundImgPath,
      Value<int> startingExpressionSheet,
    });

final class $$VisualNovelScenariosTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $VisualNovelScenariosTable,
          VisualNovelScenarioModel
        > {
  $$VisualNovelScenariosTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $CharactersTable _characterIdTable(_$AppDatabase db) =>
      db.characters.createAlias(
        $_aliasNameGenerator(
          db.visualNovelScenarios.characterId,
          db.characters.id,
        ),
      );

  $$CharactersTableProcessedTableManager get characterId {
    final $_column = $_itemColumn<int>('character_id')!;

    final manager = $$CharactersTableTableManager(
      $_db,
      $_db.characters,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_characterIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$ChatsTable, List<Chat>> _chatsRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.chats,
    aliasName: $_aliasNameGenerator(
      db.visualNovelScenarios.id,
      db.chats.vnScenarioId,
    ),
  );

  $$ChatsTableProcessedTableManager get chatsRefs {
    final manager = $$ChatsTableTableManager(
      $_db,
      $_db.chats,
    ).filter((f) => f.vnScenarioId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_chatsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$CgScenesTable, List<CgSceneModel>>
  _cgScenesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.cgScenes,
    aliasName: $_aliasNameGenerator(
      db.visualNovelScenarios.id,
      db.cgScenes.vnScenarioId,
    ),
  );

  $$CgScenesTableProcessedTableManager get cgScenesRefs {
    final manager = $$CgScenesTableTableManager(
      $_db,
      $_db.cgScenes,
    ).filter((f) => f.vnScenarioId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_cgScenesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$VisualNovelScenariosTableFilterComposer
    extends Composer<_$AppDatabase, $VisualNovelScenariosTable> {
  $$VisualNovelScenariosTableFilterComposer({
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

  ColumnFilters<String> get content => $composableBuilder(
    column: $table.content,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get scenarioSummary => $composableBuilder(
    column: $table.scenarioSummary,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get backgroundImgPath => $composableBuilder(
    column: $table.backgroundImgPath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get startingExpressionSheet => $composableBuilder(
    column: $table.startingExpressionSheet,
    builder: (column) => ColumnFilters(column),
  );

  $$CharactersTableFilterComposer get characterId {
    final $$CharactersTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.characterId,
      referencedTable: $db.characters,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CharactersTableFilterComposer(
            $db: $db,
            $table: $db.characters,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> chatsRefs(
    Expression<bool> Function($$ChatsTableFilterComposer f) f,
  ) {
    final $$ChatsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.chats,
      getReferencedColumn: (t) => t.vnScenarioId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ChatsTableFilterComposer(
            $db: $db,
            $table: $db.chats,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> cgScenesRefs(
    Expression<bool> Function($$CgScenesTableFilterComposer f) f,
  ) {
    final $$CgScenesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.cgScenes,
      getReferencedColumn: (t) => t.vnScenarioId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CgScenesTableFilterComposer(
            $db: $db,
            $table: $db.cgScenes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$VisualNovelScenariosTableOrderingComposer
    extends Composer<_$AppDatabase, $VisualNovelScenariosTable> {
  $$VisualNovelScenariosTableOrderingComposer({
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

  ColumnOrderings<String> get content => $composableBuilder(
    column: $table.content,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get scenarioSummary => $composableBuilder(
    column: $table.scenarioSummary,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get backgroundImgPath => $composableBuilder(
    column: $table.backgroundImgPath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get startingExpressionSheet => $composableBuilder(
    column: $table.startingExpressionSheet,
    builder: (column) => ColumnOrderings(column),
  );

  $$CharactersTableOrderingComposer get characterId {
    final $$CharactersTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.characterId,
      referencedTable: $db.characters,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CharactersTableOrderingComposer(
            $db: $db,
            $table: $db.characters,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$VisualNovelScenariosTableAnnotationComposer
    extends Composer<_$AppDatabase, $VisualNovelScenariosTable> {
  $$VisualNovelScenariosTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get content =>
      $composableBuilder(column: $table.content, builder: (column) => column);

  GeneratedColumn<String> get scenarioSummary => $composableBuilder(
    column: $table.scenarioSummary,
    builder: (column) => column,
  );

  GeneratedColumn<String> get backgroundImgPath => $composableBuilder(
    column: $table.backgroundImgPath,
    builder: (column) => column,
  );

  GeneratedColumn<int> get startingExpressionSheet => $composableBuilder(
    column: $table.startingExpressionSheet,
    builder: (column) => column,
  );

  $$CharactersTableAnnotationComposer get characterId {
    final $$CharactersTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.characterId,
      referencedTable: $db.characters,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CharactersTableAnnotationComposer(
            $db: $db,
            $table: $db.characters,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> chatsRefs<T extends Object>(
    Expression<T> Function($$ChatsTableAnnotationComposer a) f,
  ) {
    final $$ChatsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.chats,
      getReferencedColumn: (t) => t.vnScenarioId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ChatsTableAnnotationComposer(
            $db: $db,
            $table: $db.chats,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> cgScenesRefs<T extends Object>(
    Expression<T> Function($$CgScenesTableAnnotationComposer a) f,
  ) {
    final $$CgScenesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.cgScenes,
      getReferencedColumn: (t) => t.vnScenarioId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CgScenesTableAnnotationComposer(
            $db: $db,
            $table: $db.cgScenes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$VisualNovelScenariosTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $VisualNovelScenariosTable,
          VisualNovelScenarioModel,
          $$VisualNovelScenariosTableFilterComposer,
          $$VisualNovelScenariosTableOrderingComposer,
          $$VisualNovelScenariosTableAnnotationComposer,
          $$VisualNovelScenariosTableCreateCompanionBuilder,
          $$VisualNovelScenariosTableUpdateCompanionBuilder,
          (VisualNovelScenarioModel, $$VisualNovelScenariosTableReferences),
          VisualNovelScenarioModel,
          PrefetchHooks Function({
            bool characterId,
            bool chatsRefs,
            bool cgScenesRefs,
          })
        > {
  $$VisualNovelScenariosTableTableManager(
    _$AppDatabase db,
    $VisualNovelScenariosTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$VisualNovelScenariosTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$VisualNovelScenariosTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$VisualNovelScenariosTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> characterId = const Value.absent(),
                Value<String> content = const Value.absent(),
                Value<String?> scenarioSummary = const Value.absent(),
                Value<String?> backgroundImgPath = const Value.absent(),
                Value<int> startingExpressionSheet = const Value.absent(),
              }) => VisualNovelScenariosCompanion(
                id: id,
                characterId: characterId,
                content: content,
                scenarioSummary: scenarioSummary,
                backgroundImgPath: backgroundImgPath,
                startingExpressionSheet: startingExpressionSheet,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int characterId,
                required String content,
                Value<String?> scenarioSummary = const Value.absent(),
                Value<String?> backgroundImgPath = const Value.absent(),
                Value<int> startingExpressionSheet = const Value.absent(),
              }) => VisualNovelScenariosCompanion.insert(
                id: id,
                characterId: characterId,
                content: content,
                scenarioSummary: scenarioSummary,
                backgroundImgPath: backgroundImgPath,
                startingExpressionSheet: startingExpressionSheet,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$VisualNovelScenariosTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({characterId = false, chatsRefs = false, cgScenesRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (chatsRefs) db.chats,
                    if (cgScenesRefs) db.cgScenes,
                  ],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (characterId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.characterId,
                                    referencedTable:
                                        $$VisualNovelScenariosTableReferences
                                            ._characterIdTable(db),
                                    referencedColumn:
                                        $$VisualNovelScenariosTableReferences
                                            ._characterIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (chatsRefs)
                        await $_getPrefetchedData<
                          VisualNovelScenarioModel,
                          $VisualNovelScenariosTable,
                          Chat
                        >(
                          currentTable: table,
                          referencedTable: $$VisualNovelScenariosTableReferences
                              ._chatsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$VisualNovelScenariosTableReferences(
                                db,
                                table,
                                p0,
                              ).chatsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.vnScenarioId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (cgScenesRefs)
                        await $_getPrefetchedData<
                          VisualNovelScenarioModel,
                          $VisualNovelScenariosTable,
                          CgSceneModel
                        >(
                          currentTable: table,
                          referencedTable: $$VisualNovelScenariosTableReferences
                              ._cgScenesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$VisualNovelScenariosTableReferences(
                                db,
                                table,
                                p0,
                              ).cgScenesRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.vnScenarioId == item.id,
                              ),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$VisualNovelScenariosTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $VisualNovelScenariosTable,
      VisualNovelScenarioModel,
      $$VisualNovelScenariosTableFilterComposer,
      $$VisualNovelScenariosTableOrderingComposer,
      $$VisualNovelScenariosTableAnnotationComposer,
      $$VisualNovelScenariosTableCreateCompanionBuilder,
      $$VisualNovelScenariosTableUpdateCompanionBuilder,
      (VisualNovelScenarioModel, $$VisualNovelScenariosTableReferences),
      VisualNovelScenarioModel,
      PrefetchHooks Function({
        bool characterId,
        bool chatsRefs,
        bool cgScenesRefs,
      })
    >;
typedef $$ChatsTableCreateCompanionBuilder =
    ChatsCompanion Function({
      Value<int> id,
      required String name,
      required String type,
      Value<int?> groupId,
      required int vnScenarioId,
      required DateTime createdAt,
      required DateTime lastMessage,
      Value<int?> selectedExpressionSheet,
      Value<int?> selectedGroupExpressionSheetCharacter1,
      Value<int?> selectedGroupExpressionSheetCharacter2,
    });
typedef $$ChatsTableUpdateCompanionBuilder =
    ChatsCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<String> type,
      Value<int?> groupId,
      Value<int> vnScenarioId,
      Value<DateTime> createdAt,
      Value<DateTime> lastMessage,
      Value<int?> selectedExpressionSheet,
      Value<int?> selectedGroupExpressionSheetCharacter1,
      Value<int?> selectedGroupExpressionSheetCharacter2,
    });

final class $$ChatsTableReferences
    extends BaseReferences<_$AppDatabase, $ChatsTable, Chat> {
  $$ChatsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $VisualNovelScenariosTable _vnScenarioIdTable(_$AppDatabase db) =>
      db.visualNovelScenarios.createAlias(
        $_aliasNameGenerator(db.chats.vnScenarioId, db.visualNovelScenarios.id),
      );

  $$VisualNovelScenariosTableProcessedTableManager get vnScenarioId {
    final $_column = $_itemColumn<int>('vn_scenario_id')!;

    final manager = $$VisualNovelScenariosTableTableManager(
      $_db,
      $_db.visualNovelScenarios,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_vnScenarioIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$ParticipantsTable, List<Participant>>
  _participantsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.participants,
    aliasName: $_aliasNameGenerator(db.chats.id, db.participants.chatId),
  );

  $$ParticipantsTableProcessedTableManager get participantsRefs {
    final manager = $$ParticipantsTableTableManager(
      $_db,
      $_db.participants,
    ).filter((f) => f.chatId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_participantsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$VnMessagesTable, List<VnMessage>>
  _vnMessagesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.vnMessages,
    aliasName: $_aliasNameGenerator(db.chats.id, db.vnMessages.chatId),
  );

  $$VnMessagesTableProcessedTableManager get vnMessagesRefs {
    final manager = $$VnMessagesTableTableManager(
      $_db,
      $_db.vnMessages,
    ).filter((f) => f.chatId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_vnMessagesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$VnGroupMessagesTable, List<VnGroupMessage>>
  _vnGroupMessagesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.vnGroupMessages,
    aliasName: $_aliasNameGenerator(db.chats.id, db.vnGroupMessages.chatId),
  );

  $$VnGroupMessagesTableProcessedTableManager get vnGroupMessagesRefs {
    final manager = $$VnGroupMessagesTableTableManager(
      $_db,
      $_db.vnGroupMessages,
    ).filter((f) => f.chatId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _vnGroupMessagesRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$ChatsTableFilterComposer extends Composer<_$AppDatabase, $ChatsTable> {
  $$ChatsTableFilterComposer({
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

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get groupId => $composableBuilder(
    column: $table.groupId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get lastMessage => $composableBuilder(
    column: $table.lastMessage,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get selectedExpressionSheet => $composableBuilder(
    column: $table.selectedExpressionSheet,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get selectedGroupExpressionSheetCharacter1 =>
      $composableBuilder(
        column: $table.selectedGroupExpressionSheetCharacter1,
        builder: (column) => ColumnFilters(column),
      );

  ColumnFilters<int> get selectedGroupExpressionSheetCharacter2 =>
      $composableBuilder(
        column: $table.selectedGroupExpressionSheetCharacter2,
        builder: (column) => ColumnFilters(column),
      );

  $$VisualNovelScenariosTableFilterComposer get vnScenarioId {
    final $$VisualNovelScenariosTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.vnScenarioId,
      referencedTable: $db.visualNovelScenarios,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VisualNovelScenariosTableFilterComposer(
            $db: $db,
            $table: $db.visualNovelScenarios,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> participantsRefs(
    Expression<bool> Function($$ParticipantsTableFilterComposer f) f,
  ) {
    final $$ParticipantsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.participants,
      getReferencedColumn: (t) => t.chatId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ParticipantsTableFilterComposer(
            $db: $db,
            $table: $db.participants,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> vnMessagesRefs(
    Expression<bool> Function($$VnMessagesTableFilterComposer f) f,
  ) {
    final $$VnMessagesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.vnMessages,
      getReferencedColumn: (t) => t.chatId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VnMessagesTableFilterComposer(
            $db: $db,
            $table: $db.vnMessages,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> vnGroupMessagesRefs(
    Expression<bool> Function($$VnGroupMessagesTableFilterComposer f) f,
  ) {
    final $$VnGroupMessagesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.vnGroupMessages,
      getReferencedColumn: (t) => t.chatId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VnGroupMessagesTableFilterComposer(
            $db: $db,
            $table: $db.vnGroupMessages,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ChatsTableOrderingComposer
    extends Composer<_$AppDatabase, $ChatsTable> {
  $$ChatsTableOrderingComposer({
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

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get groupId => $composableBuilder(
    column: $table.groupId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get lastMessage => $composableBuilder(
    column: $table.lastMessage,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get selectedExpressionSheet => $composableBuilder(
    column: $table.selectedExpressionSheet,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get selectedGroupExpressionSheetCharacter1 =>
      $composableBuilder(
        column: $table.selectedGroupExpressionSheetCharacter1,
        builder: (column) => ColumnOrderings(column),
      );

  ColumnOrderings<int> get selectedGroupExpressionSheetCharacter2 =>
      $composableBuilder(
        column: $table.selectedGroupExpressionSheetCharacter2,
        builder: (column) => ColumnOrderings(column),
      );

  $$VisualNovelScenariosTableOrderingComposer get vnScenarioId {
    final $$VisualNovelScenariosTableOrderingComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.vnScenarioId,
          referencedTable: $db.visualNovelScenarios,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$VisualNovelScenariosTableOrderingComposer(
                $db: $db,
                $table: $db.visualNovelScenarios,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$ChatsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ChatsTable> {
  $$ChatsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get type =>
      $composableBuilder(column: $table.type, builder: (column) => column);

  GeneratedColumn<int> get groupId =>
      $composableBuilder(column: $table.groupId, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get lastMessage => $composableBuilder(
    column: $table.lastMessage,
    builder: (column) => column,
  );

  GeneratedColumn<int> get selectedExpressionSheet => $composableBuilder(
    column: $table.selectedExpressionSheet,
    builder: (column) => column,
  );

  GeneratedColumn<int> get selectedGroupExpressionSheetCharacter1 =>
      $composableBuilder(
        column: $table.selectedGroupExpressionSheetCharacter1,
        builder: (column) => column,
      );

  GeneratedColumn<int> get selectedGroupExpressionSheetCharacter2 =>
      $composableBuilder(
        column: $table.selectedGroupExpressionSheetCharacter2,
        builder: (column) => column,
      );

  $$VisualNovelScenariosTableAnnotationComposer get vnScenarioId {
    final $$VisualNovelScenariosTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.vnScenarioId,
          referencedTable: $db.visualNovelScenarios,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$VisualNovelScenariosTableAnnotationComposer(
                $db: $db,
                $table: $db.visualNovelScenarios,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }

  Expression<T> participantsRefs<T extends Object>(
    Expression<T> Function($$ParticipantsTableAnnotationComposer a) f,
  ) {
    final $$ParticipantsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.participants,
      getReferencedColumn: (t) => t.chatId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ParticipantsTableAnnotationComposer(
            $db: $db,
            $table: $db.participants,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> vnMessagesRefs<T extends Object>(
    Expression<T> Function($$VnMessagesTableAnnotationComposer a) f,
  ) {
    final $$VnMessagesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.vnMessages,
      getReferencedColumn: (t) => t.chatId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VnMessagesTableAnnotationComposer(
            $db: $db,
            $table: $db.vnMessages,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> vnGroupMessagesRefs<T extends Object>(
    Expression<T> Function($$VnGroupMessagesTableAnnotationComposer a) f,
  ) {
    final $$VnGroupMessagesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.vnGroupMessages,
      getReferencedColumn: (t) => t.chatId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VnGroupMessagesTableAnnotationComposer(
            $db: $db,
            $table: $db.vnGroupMessages,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ChatsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ChatsTable,
          Chat,
          $$ChatsTableFilterComposer,
          $$ChatsTableOrderingComposer,
          $$ChatsTableAnnotationComposer,
          $$ChatsTableCreateCompanionBuilder,
          $$ChatsTableUpdateCompanionBuilder,
          (Chat, $$ChatsTableReferences),
          Chat,
          PrefetchHooks Function({
            bool vnScenarioId,
            bool participantsRefs,
            bool vnMessagesRefs,
            bool vnGroupMessagesRefs,
          })
        > {
  $$ChatsTableTableManager(_$AppDatabase db, $ChatsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ChatsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ChatsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ChatsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> type = const Value.absent(),
                Value<int?> groupId = const Value.absent(),
                Value<int> vnScenarioId = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> lastMessage = const Value.absent(),
                Value<int?> selectedExpressionSheet = const Value.absent(),
                Value<int?> selectedGroupExpressionSheetCharacter1 =
                    const Value.absent(),
                Value<int?> selectedGroupExpressionSheetCharacter2 =
                    const Value.absent(),
              }) => ChatsCompanion(
                id: id,
                name: name,
                type: type,
                groupId: groupId,
                vnScenarioId: vnScenarioId,
                createdAt: createdAt,
                lastMessage: lastMessage,
                selectedExpressionSheet: selectedExpressionSheet,
                selectedGroupExpressionSheetCharacter1:
                    selectedGroupExpressionSheetCharacter1,
                selectedGroupExpressionSheetCharacter2:
                    selectedGroupExpressionSheetCharacter2,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                required String type,
                Value<int?> groupId = const Value.absent(),
                required int vnScenarioId,
                required DateTime createdAt,
                required DateTime lastMessage,
                Value<int?> selectedExpressionSheet = const Value.absent(),
                Value<int?> selectedGroupExpressionSheetCharacter1 =
                    const Value.absent(),
                Value<int?> selectedGroupExpressionSheetCharacter2 =
                    const Value.absent(),
              }) => ChatsCompanion.insert(
                id: id,
                name: name,
                type: type,
                groupId: groupId,
                vnScenarioId: vnScenarioId,
                createdAt: createdAt,
                lastMessage: lastMessage,
                selectedExpressionSheet: selectedExpressionSheet,
                selectedGroupExpressionSheetCharacter1:
                    selectedGroupExpressionSheetCharacter1,
                selectedGroupExpressionSheetCharacter2:
                    selectedGroupExpressionSheetCharacter2,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) =>
                    (e.readTable(table), $$ChatsTableReferences(db, table, e)),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                vnScenarioId = false,
                participantsRefs = false,
                vnMessagesRefs = false,
                vnGroupMessagesRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (participantsRefs) db.participants,
                    if (vnMessagesRefs) db.vnMessages,
                    if (vnGroupMessagesRefs) db.vnGroupMessages,
                  ],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (vnScenarioId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.vnScenarioId,
                                    referencedTable: $$ChatsTableReferences
                                        ._vnScenarioIdTable(db),
                                    referencedColumn: $$ChatsTableReferences
                                        ._vnScenarioIdTable(db)
                                        .id,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (participantsRefs)
                        await $_getPrefetchedData<
                          Chat,
                          $ChatsTable,
                          Participant
                        >(
                          currentTable: table,
                          referencedTable: $$ChatsTableReferences
                              ._participantsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ChatsTableReferences(
                                db,
                                table,
                                p0,
                              ).participantsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.chatId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (vnMessagesRefs)
                        await $_getPrefetchedData<Chat, $ChatsTable, VnMessage>(
                          currentTable: table,
                          referencedTable: $$ChatsTableReferences
                              ._vnMessagesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ChatsTableReferences(
                                db,
                                table,
                                p0,
                              ).vnMessagesRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.chatId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (vnGroupMessagesRefs)
                        await $_getPrefetchedData<
                          Chat,
                          $ChatsTable,
                          VnGroupMessage
                        >(
                          currentTable: table,
                          referencedTable: $$ChatsTableReferences
                              ._vnGroupMessagesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ChatsTableReferences(
                                db,
                                table,
                                p0,
                              ).vnGroupMessagesRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.chatId == item.id,
                              ),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$ChatsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ChatsTable,
      Chat,
      $$ChatsTableFilterComposer,
      $$ChatsTableOrderingComposer,
      $$ChatsTableAnnotationComposer,
      $$ChatsTableCreateCompanionBuilder,
      $$ChatsTableUpdateCompanionBuilder,
      (Chat, $$ChatsTableReferences),
      Chat,
      PrefetchHooks Function({
        bool vnScenarioId,
        bool participantsRefs,
        bool vnMessagesRefs,
        bool vnGroupMessagesRefs,
      })
    >;
typedef $$ParticipantsTableCreateCompanionBuilder =
    ParticipantsCompanion Function({
      Value<int> id,
      required int chatId,
      required int characterId,
    });
typedef $$ParticipantsTableUpdateCompanionBuilder =
    ParticipantsCompanion Function({
      Value<int> id,
      Value<int> chatId,
      Value<int> characterId,
    });

final class $$ParticipantsTableReferences
    extends BaseReferences<_$AppDatabase, $ParticipantsTable, Participant> {
  $$ParticipantsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $ChatsTable _chatIdTable(_$AppDatabase db) => db.chats.createAlias(
    $_aliasNameGenerator(db.participants.chatId, db.chats.id),
  );

  $$ChatsTableProcessedTableManager get chatId {
    final $_column = $_itemColumn<int>('chat_id')!;

    final manager = $$ChatsTableTableManager(
      $_db,
      $_db.chats,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_chatIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $CharactersTable _characterIdTable(_$AppDatabase db) =>
      db.characters.createAlias(
        $_aliasNameGenerator(db.participants.characterId, db.characters.id),
      );

  $$CharactersTableProcessedTableManager get characterId {
    final $_column = $_itemColumn<int>('character_id')!;

    final manager = $$CharactersTableTableManager(
      $_db,
      $_db.characters,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_characterIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$ParticipantsTableFilterComposer
    extends Composer<_$AppDatabase, $ParticipantsTable> {
  $$ParticipantsTableFilterComposer({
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

  $$ChatsTableFilterComposer get chatId {
    final $$ChatsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.chatId,
      referencedTable: $db.chats,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ChatsTableFilterComposer(
            $db: $db,
            $table: $db.chats,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$CharactersTableFilterComposer get characterId {
    final $$CharactersTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.characterId,
      referencedTable: $db.characters,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CharactersTableFilterComposer(
            $db: $db,
            $table: $db.characters,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ParticipantsTableOrderingComposer
    extends Composer<_$AppDatabase, $ParticipantsTable> {
  $$ParticipantsTableOrderingComposer({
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

  $$ChatsTableOrderingComposer get chatId {
    final $$ChatsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.chatId,
      referencedTable: $db.chats,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ChatsTableOrderingComposer(
            $db: $db,
            $table: $db.chats,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$CharactersTableOrderingComposer get characterId {
    final $$CharactersTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.characterId,
      referencedTable: $db.characters,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CharactersTableOrderingComposer(
            $db: $db,
            $table: $db.characters,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ParticipantsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ParticipantsTable> {
  $$ParticipantsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  $$ChatsTableAnnotationComposer get chatId {
    final $$ChatsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.chatId,
      referencedTable: $db.chats,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ChatsTableAnnotationComposer(
            $db: $db,
            $table: $db.chats,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$CharactersTableAnnotationComposer get characterId {
    final $$CharactersTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.characterId,
      referencedTable: $db.characters,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CharactersTableAnnotationComposer(
            $db: $db,
            $table: $db.characters,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ParticipantsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ParticipantsTable,
          Participant,
          $$ParticipantsTableFilterComposer,
          $$ParticipantsTableOrderingComposer,
          $$ParticipantsTableAnnotationComposer,
          $$ParticipantsTableCreateCompanionBuilder,
          $$ParticipantsTableUpdateCompanionBuilder,
          (Participant, $$ParticipantsTableReferences),
          Participant,
          PrefetchHooks Function({bool chatId, bool characterId})
        > {
  $$ParticipantsTableTableManager(_$AppDatabase db, $ParticipantsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ParticipantsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ParticipantsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ParticipantsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> chatId = const Value.absent(),
                Value<int> characterId = const Value.absent(),
              }) => ParticipantsCompanion(
                id: id,
                chatId: chatId,
                characterId: characterId,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int chatId,
                required int characterId,
              }) => ParticipantsCompanion.insert(
                id: id,
                chatId: chatId,
                characterId: characterId,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$ParticipantsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({chatId = false, characterId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (chatId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.chatId,
                                referencedTable: $$ParticipantsTableReferences
                                    ._chatIdTable(db),
                                referencedColumn: $$ParticipantsTableReferences
                                    ._chatIdTable(db)
                                    .id,
                              )
                              as T;
                    }
                    if (characterId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.characterId,
                                referencedTable: $$ParticipantsTableReferences
                                    ._characterIdTable(db),
                                referencedColumn: $$ParticipantsTableReferences
                                    ._characterIdTable(db)
                                    .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$ParticipantsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ParticipantsTable,
      Participant,
      $$ParticipantsTableFilterComposer,
      $$ParticipantsTableOrderingComposer,
      $$ParticipantsTableAnnotationComposer,
      $$ParticipantsTableCreateCompanionBuilder,
      $$ParticipantsTableUpdateCompanionBuilder,
      (Participant, $$ParticipantsTableReferences),
      Participant,
      PrefetchHooks Function({bool chatId, bool characterId})
    >;
typedef $$CgScenesTableCreateCompanionBuilder =
    CgScenesCompanion Function({
      Value<int> id,
      required int vnScenarioId,
      required String name,
      required String imagePath,
    });
typedef $$CgScenesTableUpdateCompanionBuilder =
    CgScenesCompanion Function({
      Value<int> id,
      Value<int> vnScenarioId,
      Value<String> name,
      Value<String> imagePath,
    });

final class $$CgScenesTableReferences
    extends BaseReferences<_$AppDatabase, $CgScenesTable, CgSceneModel> {
  $$CgScenesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $VisualNovelScenariosTable _vnScenarioIdTable(_$AppDatabase db) =>
      db.visualNovelScenarios.createAlias(
        $_aliasNameGenerator(
          db.cgScenes.vnScenarioId,
          db.visualNovelScenarios.id,
        ),
      );

  $$VisualNovelScenariosTableProcessedTableManager get vnScenarioId {
    final $_column = $_itemColumn<int>('vn_scenario_id')!;

    final manager = $$VisualNovelScenariosTableTableManager(
      $_db,
      $_db.visualNovelScenarios,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_vnScenarioIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$CgScenesTableFilterComposer
    extends Composer<_$AppDatabase, $CgScenesTable> {
  $$CgScenesTableFilterComposer({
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

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get imagePath => $composableBuilder(
    column: $table.imagePath,
    builder: (column) => ColumnFilters(column),
  );

  $$VisualNovelScenariosTableFilterComposer get vnScenarioId {
    final $$VisualNovelScenariosTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.vnScenarioId,
      referencedTable: $db.visualNovelScenarios,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VisualNovelScenariosTableFilterComposer(
            $db: $db,
            $table: $db.visualNovelScenarios,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CgScenesTableOrderingComposer
    extends Composer<_$AppDatabase, $CgScenesTable> {
  $$CgScenesTableOrderingComposer({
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

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get imagePath => $composableBuilder(
    column: $table.imagePath,
    builder: (column) => ColumnOrderings(column),
  );

  $$VisualNovelScenariosTableOrderingComposer get vnScenarioId {
    final $$VisualNovelScenariosTableOrderingComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.vnScenarioId,
          referencedTable: $db.visualNovelScenarios,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$VisualNovelScenariosTableOrderingComposer(
                $db: $db,
                $table: $db.visualNovelScenarios,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$CgScenesTableAnnotationComposer
    extends Composer<_$AppDatabase, $CgScenesTable> {
  $$CgScenesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get imagePath =>
      $composableBuilder(column: $table.imagePath, builder: (column) => column);

  $$VisualNovelScenariosTableAnnotationComposer get vnScenarioId {
    final $$VisualNovelScenariosTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.vnScenarioId,
          referencedTable: $db.visualNovelScenarios,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$VisualNovelScenariosTableAnnotationComposer(
                $db: $db,
                $table: $db.visualNovelScenarios,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$CgScenesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CgScenesTable,
          CgSceneModel,
          $$CgScenesTableFilterComposer,
          $$CgScenesTableOrderingComposer,
          $$CgScenesTableAnnotationComposer,
          $$CgScenesTableCreateCompanionBuilder,
          $$CgScenesTableUpdateCompanionBuilder,
          (CgSceneModel, $$CgScenesTableReferences),
          CgSceneModel,
          PrefetchHooks Function({bool vnScenarioId})
        > {
  $$CgScenesTableTableManager(_$AppDatabase db, $CgScenesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CgScenesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CgScenesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CgScenesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> vnScenarioId = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> imagePath = const Value.absent(),
              }) => CgScenesCompanion(
                id: id,
                vnScenarioId: vnScenarioId,
                name: name,
                imagePath: imagePath,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int vnScenarioId,
                required String name,
                required String imagePath,
              }) => CgScenesCompanion.insert(
                id: id,
                vnScenarioId: vnScenarioId,
                name: name,
                imagePath: imagePath,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$CgScenesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({vnScenarioId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (vnScenarioId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.vnScenarioId,
                                referencedTable: $$CgScenesTableReferences
                                    ._vnScenarioIdTable(db),
                                referencedColumn: $$CgScenesTableReferences
                                    ._vnScenarioIdTable(db)
                                    .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$CgScenesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CgScenesTable,
      CgSceneModel,
      $$CgScenesTableFilterComposer,
      $$CgScenesTableOrderingComposer,
      $$CgScenesTableAnnotationComposer,
      $$CgScenesTableCreateCompanionBuilder,
      $$CgScenesTableUpdateCompanionBuilder,
      (CgSceneModel, $$CgScenesTableReferences),
      CgSceneModel,
      PrefetchHooks Function({bool vnScenarioId})
    >;
typedef $$TagsTableCreateCompanionBuilder =
    TagsCompanion Function({Value<int> id, required String name});
typedef $$TagsTableUpdateCompanionBuilder =
    TagsCompanion Function({Value<int> id, Value<String> name});

final class $$TagsTableReferences
    extends BaseReferences<_$AppDatabase, $TagsTable, Tag> {
  $$TagsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$CharacterTagsTable, List<CharacterTag>>
  _characterTagsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.characterTags,
    aliasName: $_aliasNameGenerator(db.tags.id, db.characterTags.tagId),
  );

  $$CharacterTagsTableProcessedTableManager get characterTagsRefs {
    final manager = $$CharacterTagsTableTableManager(
      $_db,
      $_db.characterTags,
    ).filter((f) => f.tagId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_characterTagsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$TagsTableFilterComposer extends Composer<_$AppDatabase, $TagsTable> {
  $$TagsTableFilterComposer({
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

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> characterTagsRefs(
    Expression<bool> Function($$CharacterTagsTableFilterComposer f) f,
  ) {
    final $$CharacterTagsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.characterTags,
      getReferencedColumn: (t) => t.tagId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CharacterTagsTableFilterComposer(
            $db: $db,
            $table: $db.characterTags,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$TagsTableOrderingComposer extends Composer<_$AppDatabase, $TagsTable> {
  $$TagsTableOrderingComposer({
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

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$TagsTableAnnotationComposer
    extends Composer<_$AppDatabase, $TagsTable> {
  $$TagsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  Expression<T> characterTagsRefs<T extends Object>(
    Expression<T> Function($$CharacterTagsTableAnnotationComposer a) f,
  ) {
    final $$CharacterTagsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.characterTags,
      getReferencedColumn: (t) => t.tagId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CharacterTagsTableAnnotationComposer(
            $db: $db,
            $table: $db.characterTags,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$TagsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $TagsTable,
          Tag,
          $$TagsTableFilterComposer,
          $$TagsTableOrderingComposer,
          $$TagsTableAnnotationComposer,
          $$TagsTableCreateCompanionBuilder,
          $$TagsTableUpdateCompanionBuilder,
          (Tag, $$TagsTableReferences),
          Tag,
          PrefetchHooks Function({bool characterTagsRefs})
        > {
  $$TagsTableTableManager(_$AppDatabase db, $TagsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TagsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TagsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TagsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
              }) => TagsCompanion(id: id, name: name),
          createCompanionCallback:
              ({Value<int> id = const Value.absent(), required String name}) =>
                  TagsCompanion.insert(id: id, name: name),
          withReferenceMapper: (p0) => p0
              .map(
                (e) =>
                    (e.readTable(table), $$TagsTableReferences(db, table, e)),
              )
              .toList(),
          prefetchHooksCallback: ({characterTagsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (characterTagsRefs) db.characterTags,
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (characterTagsRefs)
                    await $_getPrefetchedData<Tag, $TagsTable, CharacterTag>(
                      currentTable: table,
                      referencedTable: $$TagsTableReferences
                          ._characterTagsRefsTable(db),
                      managerFromTypedResult: (p0) => $$TagsTableReferences(
                        db,
                        table,
                        p0,
                      ).characterTagsRefs,
                      referencedItemsForCurrentItem: (item, referencedItems) =>
                          referencedItems.where((e) => e.tagId == item.id),
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$TagsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $TagsTable,
      Tag,
      $$TagsTableFilterComposer,
      $$TagsTableOrderingComposer,
      $$TagsTableAnnotationComposer,
      $$TagsTableCreateCompanionBuilder,
      $$TagsTableUpdateCompanionBuilder,
      (Tag, $$TagsTableReferences),
      Tag,
      PrefetchHooks Function({bool characterTagsRefs})
    >;
typedef $$CharacterTagsTableCreateCompanionBuilder =
    CharacterTagsCompanion Function({
      Value<int> id,
      required int tagId,
      required int characterId,
    });
typedef $$CharacterTagsTableUpdateCompanionBuilder =
    CharacterTagsCompanion Function({
      Value<int> id,
      Value<int> tagId,
      Value<int> characterId,
    });

final class $$CharacterTagsTableReferences
    extends BaseReferences<_$AppDatabase, $CharacterTagsTable, CharacterTag> {
  $$CharacterTagsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $TagsTable _tagIdTable(_$AppDatabase db) => db.tags.createAlias(
    $_aliasNameGenerator(db.characterTags.tagId, db.tags.id),
  );

  $$TagsTableProcessedTableManager get tagId {
    final $_column = $_itemColumn<int>('tag_id')!;

    final manager = $$TagsTableTableManager(
      $_db,
      $_db.tags,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_tagIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $CharactersTable _characterIdTable(_$AppDatabase db) =>
      db.characters.createAlias(
        $_aliasNameGenerator(db.characterTags.characterId, db.characters.id),
      );

  $$CharactersTableProcessedTableManager get characterId {
    final $_column = $_itemColumn<int>('character_id')!;

    final manager = $$CharactersTableTableManager(
      $_db,
      $_db.characters,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_characterIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$CharacterTagsTableFilterComposer
    extends Composer<_$AppDatabase, $CharacterTagsTable> {
  $$CharacterTagsTableFilterComposer({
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

  $$TagsTableFilterComposer get tagId {
    final $$TagsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.tagId,
      referencedTable: $db.tags,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TagsTableFilterComposer(
            $db: $db,
            $table: $db.tags,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$CharactersTableFilterComposer get characterId {
    final $$CharactersTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.characterId,
      referencedTable: $db.characters,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CharactersTableFilterComposer(
            $db: $db,
            $table: $db.characters,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CharacterTagsTableOrderingComposer
    extends Composer<_$AppDatabase, $CharacterTagsTable> {
  $$CharacterTagsTableOrderingComposer({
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

  $$TagsTableOrderingComposer get tagId {
    final $$TagsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.tagId,
      referencedTable: $db.tags,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TagsTableOrderingComposer(
            $db: $db,
            $table: $db.tags,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$CharactersTableOrderingComposer get characterId {
    final $$CharactersTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.characterId,
      referencedTable: $db.characters,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CharactersTableOrderingComposer(
            $db: $db,
            $table: $db.characters,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CharacterTagsTableAnnotationComposer
    extends Composer<_$AppDatabase, $CharacterTagsTable> {
  $$CharacterTagsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  $$TagsTableAnnotationComposer get tagId {
    final $$TagsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.tagId,
      referencedTable: $db.tags,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TagsTableAnnotationComposer(
            $db: $db,
            $table: $db.tags,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$CharactersTableAnnotationComposer get characterId {
    final $$CharactersTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.characterId,
      referencedTable: $db.characters,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CharactersTableAnnotationComposer(
            $db: $db,
            $table: $db.characters,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CharacterTagsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CharacterTagsTable,
          CharacterTag,
          $$CharacterTagsTableFilterComposer,
          $$CharacterTagsTableOrderingComposer,
          $$CharacterTagsTableAnnotationComposer,
          $$CharacterTagsTableCreateCompanionBuilder,
          $$CharacterTagsTableUpdateCompanionBuilder,
          (CharacterTag, $$CharacterTagsTableReferences),
          CharacterTag,
          PrefetchHooks Function({bool tagId, bool characterId})
        > {
  $$CharacterTagsTableTableManager(_$AppDatabase db, $CharacterTagsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CharacterTagsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CharacterTagsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CharacterTagsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> tagId = const Value.absent(),
                Value<int> characterId = const Value.absent(),
              }) => CharacterTagsCompanion(
                id: id,
                tagId: tagId,
                characterId: characterId,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int tagId,
                required int characterId,
              }) => CharacterTagsCompanion.insert(
                id: id,
                tagId: tagId,
                characterId: characterId,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$CharacterTagsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({tagId = false, characterId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (tagId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.tagId,
                                referencedTable: $$CharacterTagsTableReferences
                                    ._tagIdTable(db),
                                referencedColumn: $$CharacterTagsTableReferences
                                    ._tagIdTable(db)
                                    .id,
                              )
                              as T;
                    }
                    if (characterId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.characterId,
                                referencedTable: $$CharacterTagsTableReferences
                                    ._characterIdTable(db),
                                referencedColumn: $$CharacterTagsTableReferences
                                    ._characterIdTable(db)
                                    .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$CharacterTagsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CharacterTagsTable,
      CharacterTag,
      $$CharacterTagsTableFilterComposer,
      $$CharacterTagsTableOrderingComposer,
      $$CharacterTagsTableAnnotationComposer,
      $$CharacterTagsTableCreateCompanionBuilder,
      $$CharacterTagsTableUpdateCompanionBuilder,
      (CharacterTag, $$CharacterTagsTableReferences),
      CharacterTag,
      PrefetchHooks Function({bool tagId, bool characterId})
    >;
typedef $$AppSettingsTableCreateCompanionBuilder =
    AppSettingsCompanion Function({
      Value<int> id,
      Value<int?> defaultPersonaId,
      Value<String?> apiUrl,
      Value<String?> apiKey,
      Value<String?> modelId,
      Value<String?> deepseekApiKey,
      Value<String?> deepseekModelId,
      Value<String?> openrouterApiKey,
      Value<String?> openrouterModelId,
      Value<String?> openrouterProvider,
      Value<String?> customApiUrl,
      Value<String?> customApiKey,
      Value<String?> customModelId,
      Value<int> contextSize,
      Value<int> maxTokens,
      Value<double> temperature,
      Value<double> frequencyPenalty,
      Value<double> presencePenalty,
      Value<int> topK,
      Value<double> topP,
      Value<double> repetitionPenalty,
      Value<double> minP,
      Value<double> topA,
      Value<String?> mainPrompt,
      Value<bool> reasoning,
      Value<Color?> chatShieldColor,
      Value<Color?> chatBaseTextColor,
      Value<Color?> chatQuoteTextColor,
      Value<Color?> chatAsteriskTextColor,
      Value<Color?> chatCharacterNameColor,
      Value<Color?> chatPersonaNameColor,
      Value<double?> chatFontSize,
      Value<bool> enableChatShield,
      Value<bool> isDarkMode,
    });
typedef $$AppSettingsTableUpdateCompanionBuilder =
    AppSettingsCompanion Function({
      Value<int> id,
      Value<int?> defaultPersonaId,
      Value<String?> apiUrl,
      Value<String?> apiKey,
      Value<String?> modelId,
      Value<String?> deepseekApiKey,
      Value<String?> deepseekModelId,
      Value<String?> openrouterApiKey,
      Value<String?> openrouterModelId,
      Value<String?> openrouterProvider,
      Value<String?> customApiUrl,
      Value<String?> customApiKey,
      Value<String?> customModelId,
      Value<int> contextSize,
      Value<int> maxTokens,
      Value<double> temperature,
      Value<double> frequencyPenalty,
      Value<double> presencePenalty,
      Value<int> topK,
      Value<double> topP,
      Value<double> repetitionPenalty,
      Value<double> minP,
      Value<double> topA,
      Value<String?> mainPrompt,
      Value<bool> reasoning,
      Value<Color?> chatShieldColor,
      Value<Color?> chatBaseTextColor,
      Value<Color?> chatQuoteTextColor,
      Value<Color?> chatAsteriskTextColor,
      Value<Color?> chatCharacterNameColor,
      Value<Color?> chatPersonaNameColor,
      Value<double?> chatFontSize,
      Value<bool> enableChatShield,
      Value<bool> isDarkMode,
    });

final class $$AppSettingsTableReferences
    extends BaseReferences<_$AppDatabase, $AppSettingsTable, AppSetting> {
  $$AppSettingsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $CharactersTable _defaultPersonaIdTable(_$AppDatabase db) =>
      db.characters.createAlias(
        $_aliasNameGenerator(db.appSettings.defaultPersonaId, db.characters.id),
      );

  $$CharactersTableProcessedTableManager? get defaultPersonaId {
    final $_column = $_itemColumn<int>('default_persona_id');
    if ($_column == null) return null;
    final manager = $$CharactersTableTableManager(
      $_db,
      $_db.characters,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_defaultPersonaIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$AppSettingsTableFilterComposer
    extends Composer<_$AppDatabase, $AppSettingsTable> {
  $$AppSettingsTableFilterComposer({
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

  ColumnFilters<String> get apiUrl => $composableBuilder(
    column: $table.apiUrl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get apiKey => $composableBuilder(
    column: $table.apiKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get modelId => $composableBuilder(
    column: $table.modelId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get deepseekApiKey => $composableBuilder(
    column: $table.deepseekApiKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get deepseekModelId => $composableBuilder(
    column: $table.deepseekModelId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get openrouterApiKey => $composableBuilder(
    column: $table.openrouterApiKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get openrouterModelId => $composableBuilder(
    column: $table.openrouterModelId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get openrouterProvider => $composableBuilder(
    column: $table.openrouterProvider,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get customApiUrl => $composableBuilder(
    column: $table.customApiUrl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get customApiKey => $composableBuilder(
    column: $table.customApiKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get customModelId => $composableBuilder(
    column: $table.customModelId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get contextSize => $composableBuilder(
    column: $table.contextSize,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get maxTokens => $composableBuilder(
    column: $table.maxTokens,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get temperature => $composableBuilder(
    column: $table.temperature,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get frequencyPenalty => $composableBuilder(
    column: $table.frequencyPenalty,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get presencePenalty => $composableBuilder(
    column: $table.presencePenalty,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get topK => $composableBuilder(
    column: $table.topK,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get topP => $composableBuilder(
    column: $table.topP,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get repetitionPenalty => $composableBuilder(
    column: $table.repetitionPenalty,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get minP => $composableBuilder(
    column: $table.minP,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get topA => $composableBuilder(
    column: $table.topA,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get mainPrompt => $composableBuilder(
    column: $table.mainPrompt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get reasoning => $composableBuilder(
    column: $table.reasoning,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<Color?, Color, int> get chatShieldColor =>
      $composableBuilder(
        column: $table.chatShieldColor,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnWithTypeConverterFilters<Color?, Color, int> get chatBaseTextColor =>
      $composableBuilder(
        column: $table.chatBaseTextColor,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnWithTypeConverterFilters<Color?, Color, int> get chatQuoteTextColor =>
      $composableBuilder(
        column: $table.chatQuoteTextColor,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnWithTypeConverterFilters<Color?, Color, int>
  get chatAsteriskTextColor => $composableBuilder(
    column: $table.chatAsteriskTextColor,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnWithTypeConverterFilters<Color?, Color, int>
  get chatCharacterNameColor => $composableBuilder(
    column: $table.chatCharacterNameColor,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnWithTypeConverterFilters<Color?, Color, int> get chatPersonaNameColor =>
      $composableBuilder(
        column: $table.chatPersonaNameColor,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<double> get chatFontSize => $composableBuilder(
    column: $table.chatFontSize,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get enableChatShield => $composableBuilder(
    column: $table.enableChatShield,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isDarkMode => $composableBuilder(
    column: $table.isDarkMode,
    builder: (column) => ColumnFilters(column),
  );

  $$CharactersTableFilterComposer get defaultPersonaId {
    final $$CharactersTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.defaultPersonaId,
      referencedTable: $db.characters,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CharactersTableFilterComposer(
            $db: $db,
            $table: $db.characters,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$AppSettingsTableOrderingComposer
    extends Composer<_$AppDatabase, $AppSettingsTable> {
  $$AppSettingsTableOrderingComposer({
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

  ColumnOrderings<String> get apiUrl => $composableBuilder(
    column: $table.apiUrl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get apiKey => $composableBuilder(
    column: $table.apiKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get modelId => $composableBuilder(
    column: $table.modelId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get deepseekApiKey => $composableBuilder(
    column: $table.deepseekApiKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get deepseekModelId => $composableBuilder(
    column: $table.deepseekModelId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get openrouterApiKey => $composableBuilder(
    column: $table.openrouterApiKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get openrouterModelId => $composableBuilder(
    column: $table.openrouterModelId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get openrouterProvider => $composableBuilder(
    column: $table.openrouterProvider,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get customApiUrl => $composableBuilder(
    column: $table.customApiUrl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get customApiKey => $composableBuilder(
    column: $table.customApiKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get customModelId => $composableBuilder(
    column: $table.customModelId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get contextSize => $composableBuilder(
    column: $table.contextSize,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get maxTokens => $composableBuilder(
    column: $table.maxTokens,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get temperature => $composableBuilder(
    column: $table.temperature,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get frequencyPenalty => $composableBuilder(
    column: $table.frequencyPenalty,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get presencePenalty => $composableBuilder(
    column: $table.presencePenalty,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get topK => $composableBuilder(
    column: $table.topK,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get topP => $composableBuilder(
    column: $table.topP,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get repetitionPenalty => $composableBuilder(
    column: $table.repetitionPenalty,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get minP => $composableBuilder(
    column: $table.minP,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get topA => $composableBuilder(
    column: $table.topA,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get mainPrompt => $composableBuilder(
    column: $table.mainPrompt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get reasoning => $composableBuilder(
    column: $table.reasoning,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get chatShieldColor => $composableBuilder(
    column: $table.chatShieldColor,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get chatBaseTextColor => $composableBuilder(
    column: $table.chatBaseTextColor,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get chatQuoteTextColor => $composableBuilder(
    column: $table.chatQuoteTextColor,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get chatAsteriskTextColor => $composableBuilder(
    column: $table.chatAsteriskTextColor,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get chatCharacterNameColor => $composableBuilder(
    column: $table.chatCharacterNameColor,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get chatPersonaNameColor => $composableBuilder(
    column: $table.chatPersonaNameColor,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get chatFontSize => $composableBuilder(
    column: $table.chatFontSize,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get enableChatShield => $composableBuilder(
    column: $table.enableChatShield,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isDarkMode => $composableBuilder(
    column: $table.isDarkMode,
    builder: (column) => ColumnOrderings(column),
  );

  $$CharactersTableOrderingComposer get defaultPersonaId {
    final $$CharactersTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.defaultPersonaId,
      referencedTable: $db.characters,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CharactersTableOrderingComposer(
            $db: $db,
            $table: $db.characters,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$AppSettingsTableAnnotationComposer
    extends Composer<_$AppDatabase, $AppSettingsTable> {
  $$AppSettingsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get apiUrl =>
      $composableBuilder(column: $table.apiUrl, builder: (column) => column);

  GeneratedColumn<String> get apiKey =>
      $composableBuilder(column: $table.apiKey, builder: (column) => column);

  GeneratedColumn<String> get modelId =>
      $composableBuilder(column: $table.modelId, builder: (column) => column);

  GeneratedColumn<String> get deepseekApiKey => $composableBuilder(
    column: $table.deepseekApiKey,
    builder: (column) => column,
  );

  GeneratedColumn<String> get deepseekModelId => $composableBuilder(
    column: $table.deepseekModelId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get openrouterApiKey => $composableBuilder(
    column: $table.openrouterApiKey,
    builder: (column) => column,
  );

  GeneratedColumn<String> get openrouterModelId => $composableBuilder(
    column: $table.openrouterModelId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get openrouterProvider => $composableBuilder(
    column: $table.openrouterProvider,
    builder: (column) => column,
  );

  GeneratedColumn<String> get customApiUrl => $composableBuilder(
    column: $table.customApiUrl,
    builder: (column) => column,
  );

  GeneratedColumn<String> get customApiKey => $composableBuilder(
    column: $table.customApiKey,
    builder: (column) => column,
  );

  GeneratedColumn<String> get customModelId => $composableBuilder(
    column: $table.customModelId,
    builder: (column) => column,
  );

  GeneratedColumn<int> get contextSize => $composableBuilder(
    column: $table.contextSize,
    builder: (column) => column,
  );

  GeneratedColumn<int> get maxTokens =>
      $composableBuilder(column: $table.maxTokens, builder: (column) => column);

  GeneratedColumn<double> get temperature => $composableBuilder(
    column: $table.temperature,
    builder: (column) => column,
  );

  GeneratedColumn<double> get frequencyPenalty => $composableBuilder(
    column: $table.frequencyPenalty,
    builder: (column) => column,
  );

  GeneratedColumn<double> get presencePenalty => $composableBuilder(
    column: $table.presencePenalty,
    builder: (column) => column,
  );

  GeneratedColumn<int> get topK =>
      $composableBuilder(column: $table.topK, builder: (column) => column);

  GeneratedColumn<double> get topP =>
      $composableBuilder(column: $table.topP, builder: (column) => column);

  GeneratedColumn<double> get repetitionPenalty => $composableBuilder(
    column: $table.repetitionPenalty,
    builder: (column) => column,
  );

  GeneratedColumn<double> get minP =>
      $composableBuilder(column: $table.minP, builder: (column) => column);

  GeneratedColumn<double> get topA =>
      $composableBuilder(column: $table.topA, builder: (column) => column);

  GeneratedColumn<String> get mainPrompt => $composableBuilder(
    column: $table.mainPrompt,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get reasoning =>
      $composableBuilder(column: $table.reasoning, builder: (column) => column);

  GeneratedColumnWithTypeConverter<Color?, int> get chatShieldColor =>
      $composableBuilder(
        column: $table.chatShieldColor,
        builder: (column) => column,
      );

  GeneratedColumnWithTypeConverter<Color?, int> get chatBaseTextColor =>
      $composableBuilder(
        column: $table.chatBaseTextColor,
        builder: (column) => column,
      );

  GeneratedColumnWithTypeConverter<Color?, int> get chatQuoteTextColor =>
      $composableBuilder(
        column: $table.chatQuoteTextColor,
        builder: (column) => column,
      );

  GeneratedColumnWithTypeConverter<Color?, int> get chatAsteriskTextColor =>
      $composableBuilder(
        column: $table.chatAsteriskTextColor,
        builder: (column) => column,
      );

  GeneratedColumnWithTypeConverter<Color?, int> get chatCharacterNameColor =>
      $composableBuilder(
        column: $table.chatCharacterNameColor,
        builder: (column) => column,
      );

  GeneratedColumnWithTypeConverter<Color?, int> get chatPersonaNameColor =>
      $composableBuilder(
        column: $table.chatPersonaNameColor,
        builder: (column) => column,
      );

  GeneratedColumn<double> get chatFontSize => $composableBuilder(
    column: $table.chatFontSize,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get enableChatShield => $composableBuilder(
    column: $table.enableChatShield,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isDarkMode => $composableBuilder(
    column: $table.isDarkMode,
    builder: (column) => column,
  );

  $$CharactersTableAnnotationComposer get defaultPersonaId {
    final $$CharactersTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.defaultPersonaId,
      referencedTable: $db.characters,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CharactersTableAnnotationComposer(
            $db: $db,
            $table: $db.characters,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$AppSettingsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AppSettingsTable,
          AppSetting,
          $$AppSettingsTableFilterComposer,
          $$AppSettingsTableOrderingComposer,
          $$AppSettingsTableAnnotationComposer,
          $$AppSettingsTableCreateCompanionBuilder,
          $$AppSettingsTableUpdateCompanionBuilder,
          (AppSetting, $$AppSettingsTableReferences),
          AppSetting,
          PrefetchHooks Function({bool defaultPersonaId})
        > {
  $$AppSettingsTableTableManager(_$AppDatabase db, $AppSettingsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AppSettingsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AppSettingsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AppSettingsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int?> defaultPersonaId = const Value.absent(),
                Value<String?> apiUrl = const Value.absent(),
                Value<String?> apiKey = const Value.absent(),
                Value<String?> modelId = const Value.absent(),
                Value<String?> deepseekApiKey = const Value.absent(),
                Value<String?> deepseekModelId = const Value.absent(),
                Value<String?> openrouterApiKey = const Value.absent(),
                Value<String?> openrouterModelId = const Value.absent(),
                Value<String?> openrouterProvider = const Value.absent(),
                Value<String?> customApiUrl = const Value.absent(),
                Value<String?> customApiKey = const Value.absent(),
                Value<String?> customModelId = const Value.absent(),
                Value<int> contextSize = const Value.absent(),
                Value<int> maxTokens = const Value.absent(),
                Value<double> temperature = const Value.absent(),
                Value<double> frequencyPenalty = const Value.absent(),
                Value<double> presencePenalty = const Value.absent(),
                Value<int> topK = const Value.absent(),
                Value<double> topP = const Value.absent(),
                Value<double> repetitionPenalty = const Value.absent(),
                Value<double> minP = const Value.absent(),
                Value<double> topA = const Value.absent(),
                Value<String?> mainPrompt = const Value.absent(),
                Value<bool> reasoning = const Value.absent(),
                Value<Color?> chatShieldColor = const Value.absent(),
                Value<Color?> chatBaseTextColor = const Value.absent(),
                Value<Color?> chatQuoteTextColor = const Value.absent(),
                Value<Color?> chatAsteriskTextColor = const Value.absent(),
                Value<Color?> chatCharacterNameColor = const Value.absent(),
                Value<Color?> chatPersonaNameColor = const Value.absent(),
                Value<double?> chatFontSize = const Value.absent(),
                Value<bool> enableChatShield = const Value.absent(),
                Value<bool> isDarkMode = const Value.absent(),
              }) => AppSettingsCompanion(
                id: id,
                defaultPersonaId: defaultPersonaId,
                apiUrl: apiUrl,
                apiKey: apiKey,
                modelId: modelId,
                deepseekApiKey: deepseekApiKey,
                deepseekModelId: deepseekModelId,
                openrouterApiKey: openrouterApiKey,
                openrouterModelId: openrouterModelId,
                openrouterProvider: openrouterProvider,
                customApiUrl: customApiUrl,
                customApiKey: customApiKey,
                customModelId: customModelId,
                contextSize: contextSize,
                maxTokens: maxTokens,
                temperature: temperature,
                frequencyPenalty: frequencyPenalty,
                presencePenalty: presencePenalty,
                topK: topK,
                topP: topP,
                repetitionPenalty: repetitionPenalty,
                minP: minP,
                topA: topA,
                mainPrompt: mainPrompt,
                reasoning: reasoning,
                chatShieldColor: chatShieldColor,
                chatBaseTextColor: chatBaseTextColor,
                chatQuoteTextColor: chatQuoteTextColor,
                chatAsteriskTextColor: chatAsteriskTextColor,
                chatCharacterNameColor: chatCharacterNameColor,
                chatPersonaNameColor: chatPersonaNameColor,
                chatFontSize: chatFontSize,
                enableChatShield: enableChatShield,
                isDarkMode: isDarkMode,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int?> defaultPersonaId = const Value.absent(),
                Value<String?> apiUrl = const Value.absent(),
                Value<String?> apiKey = const Value.absent(),
                Value<String?> modelId = const Value.absent(),
                Value<String?> deepseekApiKey = const Value.absent(),
                Value<String?> deepseekModelId = const Value.absent(),
                Value<String?> openrouterApiKey = const Value.absent(),
                Value<String?> openrouterModelId = const Value.absent(),
                Value<String?> openrouterProvider = const Value.absent(),
                Value<String?> customApiUrl = const Value.absent(),
                Value<String?> customApiKey = const Value.absent(),
                Value<String?> customModelId = const Value.absent(),
                Value<int> contextSize = const Value.absent(),
                Value<int> maxTokens = const Value.absent(),
                Value<double> temperature = const Value.absent(),
                Value<double> frequencyPenalty = const Value.absent(),
                Value<double> presencePenalty = const Value.absent(),
                Value<int> topK = const Value.absent(),
                Value<double> topP = const Value.absent(),
                Value<double> repetitionPenalty = const Value.absent(),
                Value<double> minP = const Value.absent(),
                Value<double> topA = const Value.absent(),
                Value<String?> mainPrompt = const Value.absent(),
                Value<bool> reasoning = const Value.absent(),
                Value<Color?> chatShieldColor = const Value.absent(),
                Value<Color?> chatBaseTextColor = const Value.absent(),
                Value<Color?> chatQuoteTextColor = const Value.absent(),
                Value<Color?> chatAsteriskTextColor = const Value.absent(),
                Value<Color?> chatCharacterNameColor = const Value.absent(),
                Value<Color?> chatPersonaNameColor = const Value.absent(),
                Value<double?> chatFontSize = const Value.absent(),
                Value<bool> enableChatShield = const Value.absent(),
                Value<bool> isDarkMode = const Value.absent(),
              }) => AppSettingsCompanion.insert(
                id: id,
                defaultPersonaId: defaultPersonaId,
                apiUrl: apiUrl,
                apiKey: apiKey,
                modelId: modelId,
                deepseekApiKey: deepseekApiKey,
                deepseekModelId: deepseekModelId,
                openrouterApiKey: openrouterApiKey,
                openrouterModelId: openrouterModelId,
                openrouterProvider: openrouterProvider,
                customApiUrl: customApiUrl,
                customApiKey: customApiKey,
                customModelId: customModelId,
                contextSize: contextSize,
                maxTokens: maxTokens,
                temperature: temperature,
                frequencyPenalty: frequencyPenalty,
                presencePenalty: presencePenalty,
                topK: topK,
                topP: topP,
                repetitionPenalty: repetitionPenalty,
                minP: minP,
                topA: topA,
                mainPrompt: mainPrompt,
                reasoning: reasoning,
                chatShieldColor: chatShieldColor,
                chatBaseTextColor: chatBaseTextColor,
                chatQuoteTextColor: chatQuoteTextColor,
                chatAsteriskTextColor: chatAsteriskTextColor,
                chatCharacterNameColor: chatCharacterNameColor,
                chatPersonaNameColor: chatPersonaNameColor,
                chatFontSize: chatFontSize,
                enableChatShield: enableChatShield,
                isDarkMode: isDarkMode,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$AppSettingsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({defaultPersonaId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (defaultPersonaId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.defaultPersonaId,
                                referencedTable: $$AppSettingsTableReferences
                                    ._defaultPersonaIdTable(db),
                                referencedColumn: $$AppSettingsTableReferences
                                    ._defaultPersonaIdTable(db)
                                    .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$AppSettingsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AppSettingsTable,
      AppSetting,
      $$AppSettingsTableFilterComposer,
      $$AppSettingsTableOrderingComposer,
      $$AppSettingsTableAnnotationComposer,
      $$AppSettingsTableCreateCompanionBuilder,
      $$AppSettingsTableUpdateCompanionBuilder,
      (AppSetting, $$AppSettingsTableReferences),
      AppSetting,
      PrefetchHooks Function({bool defaultPersonaId})
    >;
typedef $$CharacterExpressionsTableCreateCompanionBuilder =
    CharacterExpressionsCompanion Function({
      Value<int> id,
      required int characterId,
      required String name,
      required String meaning,
      Value<int> sheet,
      required String expressionImgPath,
    });
typedef $$CharacterExpressionsTableUpdateCompanionBuilder =
    CharacterExpressionsCompanion Function({
      Value<int> id,
      Value<int> characterId,
      Value<String> name,
      Value<String> meaning,
      Value<int> sheet,
      Value<String> expressionImgPath,
    });

final class $$CharacterExpressionsTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $CharacterExpressionsTable,
          ExpressionModel
        > {
  $$CharacterExpressionsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $CharactersTable _characterIdTable(_$AppDatabase db) =>
      db.characters.createAlias(
        $_aliasNameGenerator(
          db.characterExpressions.characterId,
          db.characters.id,
        ),
      );

  $$CharactersTableProcessedTableManager get characterId {
    final $_column = $_itemColumn<int>('character_id')!;

    final manager = $$CharactersTableTableManager(
      $_db,
      $_db.characters,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_characterIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$CharacterExpressionsTableFilterComposer
    extends Composer<_$AppDatabase, $CharacterExpressionsTable> {
  $$CharacterExpressionsTableFilterComposer({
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

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get meaning => $composableBuilder(
    column: $table.meaning,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sheet => $composableBuilder(
    column: $table.sheet,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get expressionImgPath => $composableBuilder(
    column: $table.expressionImgPath,
    builder: (column) => ColumnFilters(column),
  );

  $$CharactersTableFilterComposer get characterId {
    final $$CharactersTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.characterId,
      referencedTable: $db.characters,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CharactersTableFilterComposer(
            $db: $db,
            $table: $db.characters,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CharacterExpressionsTableOrderingComposer
    extends Composer<_$AppDatabase, $CharacterExpressionsTable> {
  $$CharacterExpressionsTableOrderingComposer({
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

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get meaning => $composableBuilder(
    column: $table.meaning,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sheet => $composableBuilder(
    column: $table.sheet,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get expressionImgPath => $composableBuilder(
    column: $table.expressionImgPath,
    builder: (column) => ColumnOrderings(column),
  );

  $$CharactersTableOrderingComposer get characterId {
    final $$CharactersTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.characterId,
      referencedTable: $db.characters,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CharactersTableOrderingComposer(
            $db: $db,
            $table: $db.characters,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CharacterExpressionsTableAnnotationComposer
    extends Composer<_$AppDatabase, $CharacterExpressionsTable> {
  $$CharacterExpressionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get meaning =>
      $composableBuilder(column: $table.meaning, builder: (column) => column);

  GeneratedColumn<int> get sheet =>
      $composableBuilder(column: $table.sheet, builder: (column) => column);

  GeneratedColumn<String> get expressionImgPath => $composableBuilder(
    column: $table.expressionImgPath,
    builder: (column) => column,
  );

  $$CharactersTableAnnotationComposer get characterId {
    final $$CharactersTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.characterId,
      referencedTable: $db.characters,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CharactersTableAnnotationComposer(
            $db: $db,
            $table: $db.characters,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CharacterExpressionsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CharacterExpressionsTable,
          ExpressionModel,
          $$CharacterExpressionsTableFilterComposer,
          $$CharacterExpressionsTableOrderingComposer,
          $$CharacterExpressionsTableAnnotationComposer,
          $$CharacterExpressionsTableCreateCompanionBuilder,
          $$CharacterExpressionsTableUpdateCompanionBuilder,
          (ExpressionModel, $$CharacterExpressionsTableReferences),
          ExpressionModel,
          PrefetchHooks Function({bool characterId})
        > {
  $$CharacterExpressionsTableTableManager(
    _$AppDatabase db,
    $CharacterExpressionsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CharacterExpressionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CharacterExpressionsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$CharacterExpressionsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> characterId = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> meaning = const Value.absent(),
                Value<int> sheet = const Value.absent(),
                Value<String> expressionImgPath = const Value.absent(),
              }) => CharacterExpressionsCompanion(
                id: id,
                characterId: characterId,
                name: name,
                meaning: meaning,
                sheet: sheet,
                expressionImgPath: expressionImgPath,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int characterId,
                required String name,
                required String meaning,
                Value<int> sheet = const Value.absent(),
                required String expressionImgPath,
              }) => CharacterExpressionsCompanion.insert(
                id: id,
                characterId: characterId,
                name: name,
                meaning: meaning,
                sheet: sheet,
                expressionImgPath: expressionImgPath,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$CharacterExpressionsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({characterId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (characterId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.characterId,
                                referencedTable:
                                    $$CharacterExpressionsTableReferences
                                        ._characterIdTable(db),
                                referencedColumn:
                                    $$CharacterExpressionsTableReferences
                                        ._characterIdTable(db)
                                        .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$CharacterExpressionsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CharacterExpressionsTable,
      ExpressionModel,
      $$CharacterExpressionsTableFilterComposer,
      $$CharacterExpressionsTableOrderingComposer,
      $$CharacterExpressionsTableAnnotationComposer,
      $$CharacterExpressionsTableCreateCompanionBuilder,
      $$CharacterExpressionsTableUpdateCompanionBuilder,
      (ExpressionModel, $$CharacterExpressionsTableReferences),
      ExpressionModel,
      PrefetchHooks Function({bool characterId})
    >;
typedef $$VnMessagesTableCreateCompanionBuilder =
    VnMessagesCompanion Function({
      Value<int> id,
      required int chatId,
      required int senderId,
      required bool isPersona,
      required String content,
      required DateTime timestamp,
      Value<String?> expression,
    });
typedef $$VnMessagesTableUpdateCompanionBuilder =
    VnMessagesCompanion Function({
      Value<int> id,
      Value<int> chatId,
      Value<int> senderId,
      Value<bool> isPersona,
      Value<String> content,
      Value<DateTime> timestamp,
      Value<String?> expression,
    });

final class $$VnMessagesTableReferences
    extends BaseReferences<_$AppDatabase, $VnMessagesTable, VnMessage> {
  $$VnMessagesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $ChatsTable _chatIdTable(_$AppDatabase db) => db.chats.createAlias(
    $_aliasNameGenerator(db.vnMessages.chatId, db.chats.id),
  );

  $$ChatsTableProcessedTableManager get chatId {
    final $_column = $_itemColumn<int>('chat_id')!;

    final manager = $$ChatsTableTableManager(
      $_db,
      $_db.chats,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_chatIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $CharactersTable _senderIdTable(_$AppDatabase db) =>
      db.characters.createAlias(
        $_aliasNameGenerator(db.vnMessages.senderId, db.characters.id),
      );

  $$CharactersTableProcessedTableManager get senderId {
    final $_column = $_itemColumn<int>('sender_id')!;

    final manager = $$CharactersTableTableManager(
      $_db,
      $_db.characters,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_senderIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$VnMessagesTableFilterComposer
    extends Composer<_$AppDatabase, $VnMessagesTable> {
  $$VnMessagesTableFilterComposer({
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

  ColumnFilters<bool> get isPersona => $composableBuilder(
    column: $table.isPersona,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get content => $composableBuilder(
    column: $table.content,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get timestamp => $composableBuilder(
    column: $table.timestamp,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get expression => $composableBuilder(
    column: $table.expression,
    builder: (column) => ColumnFilters(column),
  );

  $$ChatsTableFilterComposer get chatId {
    final $$ChatsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.chatId,
      referencedTable: $db.chats,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ChatsTableFilterComposer(
            $db: $db,
            $table: $db.chats,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$CharactersTableFilterComposer get senderId {
    final $$CharactersTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.senderId,
      referencedTable: $db.characters,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CharactersTableFilterComposer(
            $db: $db,
            $table: $db.characters,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$VnMessagesTableOrderingComposer
    extends Composer<_$AppDatabase, $VnMessagesTable> {
  $$VnMessagesTableOrderingComposer({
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

  ColumnOrderings<bool> get isPersona => $composableBuilder(
    column: $table.isPersona,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get content => $composableBuilder(
    column: $table.content,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get timestamp => $composableBuilder(
    column: $table.timestamp,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get expression => $composableBuilder(
    column: $table.expression,
    builder: (column) => ColumnOrderings(column),
  );

  $$ChatsTableOrderingComposer get chatId {
    final $$ChatsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.chatId,
      referencedTable: $db.chats,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ChatsTableOrderingComposer(
            $db: $db,
            $table: $db.chats,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$CharactersTableOrderingComposer get senderId {
    final $$CharactersTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.senderId,
      referencedTable: $db.characters,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CharactersTableOrderingComposer(
            $db: $db,
            $table: $db.characters,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$VnMessagesTableAnnotationComposer
    extends Composer<_$AppDatabase, $VnMessagesTable> {
  $$VnMessagesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<bool> get isPersona =>
      $composableBuilder(column: $table.isPersona, builder: (column) => column);

  GeneratedColumn<String> get content =>
      $composableBuilder(column: $table.content, builder: (column) => column);

  GeneratedColumn<DateTime> get timestamp =>
      $composableBuilder(column: $table.timestamp, builder: (column) => column);

  GeneratedColumn<String> get expression => $composableBuilder(
    column: $table.expression,
    builder: (column) => column,
  );

  $$ChatsTableAnnotationComposer get chatId {
    final $$ChatsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.chatId,
      referencedTable: $db.chats,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ChatsTableAnnotationComposer(
            $db: $db,
            $table: $db.chats,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$CharactersTableAnnotationComposer get senderId {
    final $$CharactersTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.senderId,
      referencedTable: $db.characters,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CharactersTableAnnotationComposer(
            $db: $db,
            $table: $db.characters,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$VnMessagesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $VnMessagesTable,
          VnMessage,
          $$VnMessagesTableFilterComposer,
          $$VnMessagesTableOrderingComposer,
          $$VnMessagesTableAnnotationComposer,
          $$VnMessagesTableCreateCompanionBuilder,
          $$VnMessagesTableUpdateCompanionBuilder,
          (VnMessage, $$VnMessagesTableReferences),
          VnMessage,
          PrefetchHooks Function({bool chatId, bool senderId})
        > {
  $$VnMessagesTableTableManager(_$AppDatabase db, $VnMessagesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$VnMessagesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$VnMessagesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$VnMessagesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> chatId = const Value.absent(),
                Value<int> senderId = const Value.absent(),
                Value<bool> isPersona = const Value.absent(),
                Value<String> content = const Value.absent(),
                Value<DateTime> timestamp = const Value.absent(),
                Value<String?> expression = const Value.absent(),
              }) => VnMessagesCompanion(
                id: id,
                chatId: chatId,
                senderId: senderId,
                isPersona: isPersona,
                content: content,
                timestamp: timestamp,
                expression: expression,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int chatId,
                required int senderId,
                required bool isPersona,
                required String content,
                required DateTime timestamp,
                Value<String?> expression = const Value.absent(),
              }) => VnMessagesCompanion.insert(
                id: id,
                chatId: chatId,
                senderId: senderId,
                isPersona: isPersona,
                content: content,
                timestamp: timestamp,
                expression: expression,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$VnMessagesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({chatId = false, senderId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (chatId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.chatId,
                                referencedTable: $$VnMessagesTableReferences
                                    ._chatIdTable(db),
                                referencedColumn: $$VnMessagesTableReferences
                                    ._chatIdTable(db)
                                    .id,
                              )
                              as T;
                    }
                    if (senderId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.senderId,
                                referencedTable: $$VnMessagesTableReferences
                                    ._senderIdTable(db),
                                referencedColumn: $$VnMessagesTableReferences
                                    ._senderIdTable(db)
                                    .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$VnMessagesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $VnMessagesTable,
      VnMessage,
      $$VnMessagesTableFilterComposer,
      $$VnMessagesTableOrderingComposer,
      $$VnMessagesTableAnnotationComposer,
      $$VnMessagesTableCreateCompanionBuilder,
      $$VnMessagesTableUpdateCompanionBuilder,
      (VnMessage, $$VnMessagesTableReferences),
      VnMessage,
      PrefetchHooks Function({bool chatId, bool senderId})
    >;
typedef $$GroupsTableCreateCompanionBuilder =
    GroupsCompanion Function({
      Value<int> id,
      Value<String?> name,
      required int characterId1,
      required int characterId2,
    });
typedef $$GroupsTableUpdateCompanionBuilder =
    GroupsCompanion Function({
      Value<int> id,
      Value<String?> name,
      Value<int> characterId1,
      Value<int> characterId2,
    });

final class $$GroupsTableReferences
    extends BaseReferences<_$AppDatabase, $GroupsTable, GroupModel> {
  $$GroupsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $CharactersTable _characterId1Table(_$AppDatabase db) =>
      db.characters.createAlias(
        $_aliasNameGenerator(db.groups.characterId1, db.characters.id),
      );

  $$CharactersTableProcessedTableManager get characterId1 {
    final $_column = $_itemColumn<int>('character_id1')!;

    final manager = $$CharactersTableTableManager(
      $_db,
      $_db.characters,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_characterId1Table($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $CharactersTable _characterId2Table(_$AppDatabase db) =>
      db.characters.createAlias(
        $_aliasNameGenerator(db.groups.characterId2, db.characters.id),
      );

  $$CharactersTableProcessedTableManager get characterId2 {
    final $_column = $_itemColumn<int>('character_id2')!;

    final manager = $$CharactersTableTableManager(
      $_db,
      $_db.characters,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_characterId2Table($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<
    $GroupVisualNovelScenariosTable,
    List<GroupVisualNovelScenarioModel>
  >
  _groupVisualNovelScenariosRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.groupVisualNovelScenarios,
        aliasName: $_aliasNameGenerator(
          db.groups.id,
          db.groupVisualNovelScenarios.groupId,
        ),
      );

  $$GroupVisualNovelScenariosTableProcessedTableManager
  get groupVisualNovelScenariosRefs {
    final manager = $$GroupVisualNovelScenariosTableTableManager(
      $_db,
      $_db.groupVisualNovelScenarios,
    ).filter((f) => f.groupId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _groupVisualNovelScenariosRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$GroupsTableFilterComposer
    extends Composer<_$AppDatabase, $GroupsTable> {
  $$GroupsTableFilterComposer({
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

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  $$CharactersTableFilterComposer get characterId1 {
    final $$CharactersTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.characterId1,
      referencedTable: $db.characters,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CharactersTableFilterComposer(
            $db: $db,
            $table: $db.characters,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$CharactersTableFilterComposer get characterId2 {
    final $$CharactersTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.characterId2,
      referencedTable: $db.characters,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CharactersTableFilterComposer(
            $db: $db,
            $table: $db.characters,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> groupVisualNovelScenariosRefs(
    Expression<bool> Function($$GroupVisualNovelScenariosTableFilterComposer f)
    f,
  ) {
    final $$GroupVisualNovelScenariosTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.groupVisualNovelScenarios,
          getReferencedColumn: (t) => t.groupId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$GroupVisualNovelScenariosTableFilterComposer(
                $db: $db,
                $table: $db.groupVisualNovelScenarios,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$GroupsTableOrderingComposer
    extends Composer<_$AppDatabase, $GroupsTable> {
  $$GroupsTableOrderingComposer({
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

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  $$CharactersTableOrderingComposer get characterId1 {
    final $$CharactersTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.characterId1,
      referencedTable: $db.characters,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CharactersTableOrderingComposer(
            $db: $db,
            $table: $db.characters,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$CharactersTableOrderingComposer get characterId2 {
    final $$CharactersTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.characterId2,
      referencedTable: $db.characters,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CharactersTableOrderingComposer(
            $db: $db,
            $table: $db.characters,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$GroupsTableAnnotationComposer
    extends Composer<_$AppDatabase, $GroupsTable> {
  $$GroupsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  $$CharactersTableAnnotationComposer get characterId1 {
    final $$CharactersTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.characterId1,
      referencedTable: $db.characters,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CharactersTableAnnotationComposer(
            $db: $db,
            $table: $db.characters,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$CharactersTableAnnotationComposer get characterId2 {
    final $$CharactersTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.characterId2,
      referencedTable: $db.characters,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CharactersTableAnnotationComposer(
            $db: $db,
            $table: $db.characters,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> groupVisualNovelScenariosRefs<T extends Object>(
    Expression<T> Function($$GroupVisualNovelScenariosTableAnnotationComposer a)
    f,
  ) {
    final $$GroupVisualNovelScenariosTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.groupVisualNovelScenarios,
          getReferencedColumn: (t) => t.groupId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$GroupVisualNovelScenariosTableAnnotationComposer(
                $db: $db,
                $table: $db.groupVisualNovelScenarios,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$GroupsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $GroupsTable,
          GroupModel,
          $$GroupsTableFilterComposer,
          $$GroupsTableOrderingComposer,
          $$GroupsTableAnnotationComposer,
          $$GroupsTableCreateCompanionBuilder,
          $$GroupsTableUpdateCompanionBuilder,
          (GroupModel, $$GroupsTableReferences),
          GroupModel,
          PrefetchHooks Function({
            bool characterId1,
            bool characterId2,
            bool groupVisualNovelScenariosRefs,
          })
        > {
  $$GroupsTableTableManager(_$AppDatabase db, $GroupsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$GroupsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$GroupsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$GroupsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String?> name = const Value.absent(),
                Value<int> characterId1 = const Value.absent(),
                Value<int> characterId2 = const Value.absent(),
              }) => GroupsCompanion(
                id: id,
                name: name,
                characterId1: characterId1,
                characterId2: characterId2,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String?> name = const Value.absent(),
                required int characterId1,
                required int characterId2,
              }) => GroupsCompanion.insert(
                id: id,
                name: name,
                characterId1: characterId1,
                characterId2: characterId2,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) =>
                    (e.readTable(table), $$GroupsTableReferences(db, table, e)),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                characterId1 = false,
                characterId2 = false,
                groupVisualNovelScenariosRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (groupVisualNovelScenariosRefs)
                      db.groupVisualNovelScenarios,
                  ],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (characterId1) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.characterId1,
                                    referencedTable: $$GroupsTableReferences
                                        ._characterId1Table(db),
                                    referencedColumn: $$GroupsTableReferences
                                        ._characterId1Table(db)
                                        .id,
                                  )
                                  as T;
                        }
                        if (characterId2) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.characterId2,
                                    referencedTable: $$GroupsTableReferences
                                        ._characterId2Table(db),
                                    referencedColumn: $$GroupsTableReferences
                                        ._characterId2Table(db)
                                        .id,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (groupVisualNovelScenariosRefs)
                        await $_getPrefetchedData<
                          GroupModel,
                          $GroupsTable,
                          GroupVisualNovelScenarioModel
                        >(
                          currentTable: table,
                          referencedTable: $$GroupsTableReferences
                              ._groupVisualNovelScenariosRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$GroupsTableReferences(
                                db,
                                table,
                                p0,
                              ).groupVisualNovelScenariosRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.groupId == item.id,
                              ),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$GroupsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $GroupsTable,
      GroupModel,
      $$GroupsTableFilterComposer,
      $$GroupsTableOrderingComposer,
      $$GroupsTableAnnotationComposer,
      $$GroupsTableCreateCompanionBuilder,
      $$GroupsTableUpdateCompanionBuilder,
      (GroupModel, $$GroupsTableReferences),
      GroupModel,
      PrefetchHooks Function({
        bool characterId1,
        bool characterId2,
        bool groupVisualNovelScenariosRefs,
      })
    >;
typedef $$GroupVisualNovelScenariosTableCreateCompanionBuilder =
    GroupVisualNovelScenariosCompanion Function({
      Value<int> id,
      required int groupId,
      required String content,
      Value<String?> scenarioSummary,
      Value<String?> backgroundImgPath,
      Value<int> initialExpressionSheet,
    });
typedef $$GroupVisualNovelScenariosTableUpdateCompanionBuilder =
    GroupVisualNovelScenariosCompanion Function({
      Value<int> id,
      Value<int> groupId,
      Value<String> content,
      Value<String?> scenarioSummary,
      Value<String?> backgroundImgPath,
      Value<int> initialExpressionSheet,
    });

final class $$GroupVisualNovelScenariosTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $GroupVisualNovelScenariosTable,
          GroupVisualNovelScenarioModel
        > {
  $$GroupVisualNovelScenariosTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $GroupsTable _groupIdTable(_$AppDatabase db) => db.groups.createAlias(
    $_aliasNameGenerator(db.groupVisualNovelScenarios.groupId, db.groups.id),
  );

  $$GroupsTableProcessedTableManager get groupId {
    final $_column = $_itemColumn<int>('group_id')!;

    final manager = $$GroupsTableTableManager(
      $_db,
      $_db.groups,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_groupIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$GroupExpressionsTable, List<GroupExpressionModel>>
  _groupExpressionsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.groupExpressions,
    aliasName: $_aliasNameGenerator(
      db.groupVisualNovelScenarios.id,
      db.groupExpressions.vnScenarioId,
    ),
  );

  $$GroupExpressionsTableProcessedTableManager get groupExpressionsRefs {
    final manager = $$GroupExpressionsTableTableManager(
      $_db,
      $_db.groupExpressions,
    ).filter((f) => f.vnScenarioId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _groupExpressionsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$GroupVisualNovelScenariosTableFilterComposer
    extends Composer<_$AppDatabase, $GroupVisualNovelScenariosTable> {
  $$GroupVisualNovelScenariosTableFilterComposer({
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

  ColumnFilters<String> get content => $composableBuilder(
    column: $table.content,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get scenarioSummary => $composableBuilder(
    column: $table.scenarioSummary,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get backgroundImgPath => $composableBuilder(
    column: $table.backgroundImgPath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get initialExpressionSheet => $composableBuilder(
    column: $table.initialExpressionSheet,
    builder: (column) => ColumnFilters(column),
  );

  $$GroupsTableFilterComposer get groupId {
    final $$GroupsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.groupId,
      referencedTable: $db.groups,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$GroupsTableFilterComposer(
            $db: $db,
            $table: $db.groups,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> groupExpressionsRefs(
    Expression<bool> Function($$GroupExpressionsTableFilterComposer f) f,
  ) {
    final $$GroupExpressionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.groupExpressions,
      getReferencedColumn: (t) => t.vnScenarioId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$GroupExpressionsTableFilterComposer(
            $db: $db,
            $table: $db.groupExpressions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$GroupVisualNovelScenariosTableOrderingComposer
    extends Composer<_$AppDatabase, $GroupVisualNovelScenariosTable> {
  $$GroupVisualNovelScenariosTableOrderingComposer({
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

  ColumnOrderings<String> get content => $composableBuilder(
    column: $table.content,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get scenarioSummary => $composableBuilder(
    column: $table.scenarioSummary,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get backgroundImgPath => $composableBuilder(
    column: $table.backgroundImgPath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get initialExpressionSheet => $composableBuilder(
    column: $table.initialExpressionSheet,
    builder: (column) => ColumnOrderings(column),
  );

  $$GroupsTableOrderingComposer get groupId {
    final $$GroupsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.groupId,
      referencedTable: $db.groups,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$GroupsTableOrderingComposer(
            $db: $db,
            $table: $db.groups,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$GroupVisualNovelScenariosTableAnnotationComposer
    extends Composer<_$AppDatabase, $GroupVisualNovelScenariosTable> {
  $$GroupVisualNovelScenariosTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get content =>
      $composableBuilder(column: $table.content, builder: (column) => column);

  GeneratedColumn<String> get scenarioSummary => $composableBuilder(
    column: $table.scenarioSummary,
    builder: (column) => column,
  );

  GeneratedColumn<String> get backgroundImgPath => $composableBuilder(
    column: $table.backgroundImgPath,
    builder: (column) => column,
  );

  GeneratedColumn<int> get initialExpressionSheet => $composableBuilder(
    column: $table.initialExpressionSheet,
    builder: (column) => column,
  );

  $$GroupsTableAnnotationComposer get groupId {
    final $$GroupsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.groupId,
      referencedTable: $db.groups,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$GroupsTableAnnotationComposer(
            $db: $db,
            $table: $db.groups,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> groupExpressionsRefs<T extends Object>(
    Expression<T> Function($$GroupExpressionsTableAnnotationComposer a) f,
  ) {
    final $$GroupExpressionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.groupExpressions,
      getReferencedColumn: (t) => t.vnScenarioId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$GroupExpressionsTableAnnotationComposer(
            $db: $db,
            $table: $db.groupExpressions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$GroupVisualNovelScenariosTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $GroupVisualNovelScenariosTable,
          GroupVisualNovelScenarioModel,
          $$GroupVisualNovelScenariosTableFilterComposer,
          $$GroupVisualNovelScenariosTableOrderingComposer,
          $$GroupVisualNovelScenariosTableAnnotationComposer,
          $$GroupVisualNovelScenariosTableCreateCompanionBuilder,
          $$GroupVisualNovelScenariosTableUpdateCompanionBuilder,
          (
            GroupVisualNovelScenarioModel,
            $$GroupVisualNovelScenariosTableReferences,
          ),
          GroupVisualNovelScenarioModel,
          PrefetchHooks Function({bool groupId, bool groupExpressionsRefs})
        > {
  $$GroupVisualNovelScenariosTableTableManager(
    _$AppDatabase db,
    $GroupVisualNovelScenariosTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$GroupVisualNovelScenariosTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$GroupVisualNovelScenariosTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$GroupVisualNovelScenariosTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> groupId = const Value.absent(),
                Value<String> content = const Value.absent(),
                Value<String?> scenarioSummary = const Value.absent(),
                Value<String?> backgroundImgPath = const Value.absent(),
                Value<int> initialExpressionSheet = const Value.absent(),
              }) => GroupVisualNovelScenariosCompanion(
                id: id,
                groupId: groupId,
                content: content,
                scenarioSummary: scenarioSummary,
                backgroundImgPath: backgroundImgPath,
                initialExpressionSheet: initialExpressionSheet,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int groupId,
                required String content,
                Value<String?> scenarioSummary = const Value.absent(),
                Value<String?> backgroundImgPath = const Value.absent(),
                Value<int> initialExpressionSheet = const Value.absent(),
              }) => GroupVisualNovelScenariosCompanion.insert(
                id: id,
                groupId: groupId,
                content: content,
                scenarioSummary: scenarioSummary,
                backgroundImgPath: backgroundImgPath,
                initialExpressionSheet: initialExpressionSheet,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$GroupVisualNovelScenariosTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({groupId = false, groupExpressionsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (groupExpressionsRefs) db.groupExpressions,
              ],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (groupId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.groupId,
                                referencedTable:
                                    $$GroupVisualNovelScenariosTableReferences
                                        ._groupIdTable(db),
                                referencedColumn:
                                    $$GroupVisualNovelScenariosTableReferences
                                        ._groupIdTable(db)
                                        .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [
                  if (groupExpressionsRefs)
                    await $_getPrefetchedData<
                      GroupVisualNovelScenarioModel,
                      $GroupVisualNovelScenariosTable,
                      GroupExpressionModel
                    >(
                      currentTable: table,
                      referencedTable:
                          $$GroupVisualNovelScenariosTableReferences
                              ._groupExpressionsRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$GroupVisualNovelScenariosTableReferences(
                            db,
                            table,
                            p0,
                          ).groupExpressionsRefs,
                      referencedItemsForCurrentItem: (item, referencedItems) =>
                          referencedItems.where(
                            (e) => e.vnScenarioId == item.id,
                          ),
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$GroupVisualNovelScenariosTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $GroupVisualNovelScenariosTable,
      GroupVisualNovelScenarioModel,
      $$GroupVisualNovelScenariosTableFilterComposer,
      $$GroupVisualNovelScenariosTableOrderingComposer,
      $$GroupVisualNovelScenariosTableAnnotationComposer,
      $$GroupVisualNovelScenariosTableCreateCompanionBuilder,
      $$GroupVisualNovelScenariosTableUpdateCompanionBuilder,
      (
        GroupVisualNovelScenarioModel,
        $$GroupVisualNovelScenariosTableReferences,
      ),
      GroupVisualNovelScenarioModel,
      PrefetchHooks Function({bool groupId, bool groupExpressionsRefs})
    >;
typedef $$GroupExpressionsTableCreateCompanionBuilder =
    GroupExpressionsCompanion Function({
      Value<int> id,
      required String name,
      required String meaning,
      required int vnScenarioId,
      required int characterId,
      Value<bool> nude,
      Value<int> sheet,
      required String expressionImgPath,
    });
typedef $$GroupExpressionsTableUpdateCompanionBuilder =
    GroupExpressionsCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<String> meaning,
      Value<int> vnScenarioId,
      Value<int> characterId,
      Value<bool> nude,
      Value<int> sheet,
      Value<String> expressionImgPath,
    });

final class $$GroupExpressionsTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $GroupExpressionsTable,
          GroupExpressionModel
        > {
  $$GroupExpressionsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $GroupVisualNovelScenariosTable _vnScenarioIdTable(_$AppDatabase db) =>
      db.groupVisualNovelScenarios.createAlias(
        $_aliasNameGenerator(
          db.groupExpressions.vnScenarioId,
          db.groupVisualNovelScenarios.id,
        ),
      );

  $$GroupVisualNovelScenariosTableProcessedTableManager get vnScenarioId {
    final $_column = $_itemColumn<int>('vn_scenario_id')!;

    final manager = $$GroupVisualNovelScenariosTableTableManager(
      $_db,
      $_db.groupVisualNovelScenarios,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_vnScenarioIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $CharactersTable _characterIdTable(_$AppDatabase db) =>
      db.characters.createAlias(
        $_aliasNameGenerator(db.groupExpressions.characterId, db.characters.id),
      );

  $$CharactersTableProcessedTableManager get characterId {
    final $_column = $_itemColumn<int>('character_id')!;

    final manager = $$CharactersTableTableManager(
      $_db,
      $_db.characters,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_characterIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$GroupExpressionsTableFilterComposer
    extends Composer<_$AppDatabase, $GroupExpressionsTable> {
  $$GroupExpressionsTableFilterComposer({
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

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get meaning => $composableBuilder(
    column: $table.meaning,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get nude => $composableBuilder(
    column: $table.nude,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sheet => $composableBuilder(
    column: $table.sheet,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get expressionImgPath => $composableBuilder(
    column: $table.expressionImgPath,
    builder: (column) => ColumnFilters(column),
  );

  $$GroupVisualNovelScenariosTableFilterComposer get vnScenarioId {
    final $$GroupVisualNovelScenariosTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.vnScenarioId,
          referencedTable: $db.groupVisualNovelScenarios,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$GroupVisualNovelScenariosTableFilterComposer(
                $db: $db,
                $table: $db.groupVisualNovelScenarios,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }

  $$CharactersTableFilterComposer get characterId {
    final $$CharactersTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.characterId,
      referencedTable: $db.characters,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CharactersTableFilterComposer(
            $db: $db,
            $table: $db.characters,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$GroupExpressionsTableOrderingComposer
    extends Composer<_$AppDatabase, $GroupExpressionsTable> {
  $$GroupExpressionsTableOrderingComposer({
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

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get meaning => $composableBuilder(
    column: $table.meaning,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get nude => $composableBuilder(
    column: $table.nude,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sheet => $composableBuilder(
    column: $table.sheet,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get expressionImgPath => $composableBuilder(
    column: $table.expressionImgPath,
    builder: (column) => ColumnOrderings(column),
  );

  $$GroupVisualNovelScenariosTableOrderingComposer get vnScenarioId {
    final $$GroupVisualNovelScenariosTableOrderingComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.vnScenarioId,
          referencedTable: $db.groupVisualNovelScenarios,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$GroupVisualNovelScenariosTableOrderingComposer(
                $db: $db,
                $table: $db.groupVisualNovelScenarios,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }

  $$CharactersTableOrderingComposer get characterId {
    final $$CharactersTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.characterId,
      referencedTable: $db.characters,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CharactersTableOrderingComposer(
            $db: $db,
            $table: $db.characters,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$GroupExpressionsTableAnnotationComposer
    extends Composer<_$AppDatabase, $GroupExpressionsTable> {
  $$GroupExpressionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get meaning =>
      $composableBuilder(column: $table.meaning, builder: (column) => column);

  GeneratedColumn<bool> get nude =>
      $composableBuilder(column: $table.nude, builder: (column) => column);

  GeneratedColumn<int> get sheet =>
      $composableBuilder(column: $table.sheet, builder: (column) => column);

  GeneratedColumn<String> get expressionImgPath => $composableBuilder(
    column: $table.expressionImgPath,
    builder: (column) => column,
  );

  $$GroupVisualNovelScenariosTableAnnotationComposer get vnScenarioId {
    final $$GroupVisualNovelScenariosTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.vnScenarioId,
          referencedTable: $db.groupVisualNovelScenarios,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$GroupVisualNovelScenariosTableAnnotationComposer(
                $db: $db,
                $table: $db.groupVisualNovelScenarios,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }

  $$CharactersTableAnnotationComposer get characterId {
    final $$CharactersTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.characterId,
      referencedTable: $db.characters,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CharactersTableAnnotationComposer(
            $db: $db,
            $table: $db.characters,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$GroupExpressionsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $GroupExpressionsTable,
          GroupExpressionModel,
          $$GroupExpressionsTableFilterComposer,
          $$GroupExpressionsTableOrderingComposer,
          $$GroupExpressionsTableAnnotationComposer,
          $$GroupExpressionsTableCreateCompanionBuilder,
          $$GroupExpressionsTableUpdateCompanionBuilder,
          (GroupExpressionModel, $$GroupExpressionsTableReferences),
          GroupExpressionModel,
          PrefetchHooks Function({bool vnScenarioId, bool characterId})
        > {
  $$GroupExpressionsTableTableManager(
    _$AppDatabase db,
    $GroupExpressionsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$GroupExpressionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$GroupExpressionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$GroupExpressionsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> meaning = const Value.absent(),
                Value<int> vnScenarioId = const Value.absent(),
                Value<int> characterId = const Value.absent(),
                Value<bool> nude = const Value.absent(),
                Value<int> sheet = const Value.absent(),
                Value<String> expressionImgPath = const Value.absent(),
              }) => GroupExpressionsCompanion(
                id: id,
                name: name,
                meaning: meaning,
                vnScenarioId: vnScenarioId,
                characterId: characterId,
                nude: nude,
                sheet: sheet,
                expressionImgPath: expressionImgPath,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                required String meaning,
                required int vnScenarioId,
                required int characterId,
                Value<bool> nude = const Value.absent(),
                Value<int> sheet = const Value.absent(),
                required String expressionImgPath,
              }) => GroupExpressionsCompanion.insert(
                id: id,
                name: name,
                meaning: meaning,
                vnScenarioId: vnScenarioId,
                characterId: characterId,
                nude: nude,
                sheet: sheet,
                expressionImgPath: expressionImgPath,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$GroupExpressionsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({vnScenarioId = false, characterId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (vnScenarioId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.vnScenarioId,
                                referencedTable:
                                    $$GroupExpressionsTableReferences
                                        ._vnScenarioIdTable(db),
                                referencedColumn:
                                    $$GroupExpressionsTableReferences
                                        ._vnScenarioIdTable(db)
                                        .id,
                              )
                              as T;
                    }
                    if (characterId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.characterId,
                                referencedTable:
                                    $$GroupExpressionsTableReferences
                                        ._characterIdTable(db),
                                referencedColumn:
                                    $$GroupExpressionsTableReferences
                                        ._characterIdTable(db)
                                        .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$GroupExpressionsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $GroupExpressionsTable,
      GroupExpressionModel,
      $$GroupExpressionsTableFilterComposer,
      $$GroupExpressionsTableOrderingComposer,
      $$GroupExpressionsTableAnnotationComposer,
      $$GroupExpressionsTableCreateCompanionBuilder,
      $$GroupExpressionsTableUpdateCompanionBuilder,
      (GroupExpressionModel, $$GroupExpressionsTableReferences),
      GroupExpressionModel,
      PrefetchHooks Function({bool vnScenarioId, bool characterId})
    >;
typedef $$VnGroupMessagesTableCreateCompanionBuilder =
    VnGroupMessagesCompanion Function({
      Value<int> id,
      required int chatId,
      required bool isPersona,
      required String content,
      required DateTime timestamp,
      Value<String?> expression,
    });
typedef $$VnGroupMessagesTableUpdateCompanionBuilder =
    VnGroupMessagesCompanion Function({
      Value<int> id,
      Value<int> chatId,
      Value<bool> isPersona,
      Value<String> content,
      Value<DateTime> timestamp,
      Value<String?> expression,
    });

final class $$VnGroupMessagesTableReferences
    extends
        BaseReferences<_$AppDatabase, $VnGroupMessagesTable, VnGroupMessage> {
  $$VnGroupMessagesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $ChatsTable _chatIdTable(_$AppDatabase db) => db.chats.createAlias(
    $_aliasNameGenerator(db.vnGroupMessages.chatId, db.chats.id),
  );

  $$ChatsTableProcessedTableManager get chatId {
    final $_column = $_itemColumn<int>('chat_id')!;

    final manager = $$ChatsTableTableManager(
      $_db,
      $_db.chats,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_chatIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$VnGroupMessagesTableFilterComposer
    extends Composer<_$AppDatabase, $VnGroupMessagesTable> {
  $$VnGroupMessagesTableFilterComposer({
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

  ColumnFilters<bool> get isPersona => $composableBuilder(
    column: $table.isPersona,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get content => $composableBuilder(
    column: $table.content,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get timestamp => $composableBuilder(
    column: $table.timestamp,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get expression => $composableBuilder(
    column: $table.expression,
    builder: (column) => ColumnFilters(column),
  );

  $$ChatsTableFilterComposer get chatId {
    final $$ChatsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.chatId,
      referencedTable: $db.chats,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ChatsTableFilterComposer(
            $db: $db,
            $table: $db.chats,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$VnGroupMessagesTableOrderingComposer
    extends Composer<_$AppDatabase, $VnGroupMessagesTable> {
  $$VnGroupMessagesTableOrderingComposer({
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

  ColumnOrderings<bool> get isPersona => $composableBuilder(
    column: $table.isPersona,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get content => $composableBuilder(
    column: $table.content,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get timestamp => $composableBuilder(
    column: $table.timestamp,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get expression => $composableBuilder(
    column: $table.expression,
    builder: (column) => ColumnOrderings(column),
  );

  $$ChatsTableOrderingComposer get chatId {
    final $$ChatsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.chatId,
      referencedTable: $db.chats,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ChatsTableOrderingComposer(
            $db: $db,
            $table: $db.chats,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$VnGroupMessagesTableAnnotationComposer
    extends Composer<_$AppDatabase, $VnGroupMessagesTable> {
  $$VnGroupMessagesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<bool> get isPersona =>
      $composableBuilder(column: $table.isPersona, builder: (column) => column);

  GeneratedColumn<String> get content =>
      $composableBuilder(column: $table.content, builder: (column) => column);

  GeneratedColumn<DateTime> get timestamp =>
      $composableBuilder(column: $table.timestamp, builder: (column) => column);

  GeneratedColumn<String> get expression => $composableBuilder(
    column: $table.expression,
    builder: (column) => column,
  );

  $$ChatsTableAnnotationComposer get chatId {
    final $$ChatsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.chatId,
      referencedTable: $db.chats,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ChatsTableAnnotationComposer(
            $db: $db,
            $table: $db.chats,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$VnGroupMessagesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $VnGroupMessagesTable,
          VnGroupMessage,
          $$VnGroupMessagesTableFilterComposer,
          $$VnGroupMessagesTableOrderingComposer,
          $$VnGroupMessagesTableAnnotationComposer,
          $$VnGroupMessagesTableCreateCompanionBuilder,
          $$VnGroupMessagesTableUpdateCompanionBuilder,
          (VnGroupMessage, $$VnGroupMessagesTableReferences),
          VnGroupMessage,
          PrefetchHooks Function({bool chatId})
        > {
  $$VnGroupMessagesTableTableManager(
    _$AppDatabase db,
    $VnGroupMessagesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$VnGroupMessagesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$VnGroupMessagesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$VnGroupMessagesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> chatId = const Value.absent(),
                Value<bool> isPersona = const Value.absent(),
                Value<String> content = const Value.absent(),
                Value<DateTime> timestamp = const Value.absent(),
                Value<String?> expression = const Value.absent(),
              }) => VnGroupMessagesCompanion(
                id: id,
                chatId: chatId,
                isPersona: isPersona,
                content: content,
                timestamp: timestamp,
                expression: expression,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int chatId,
                required bool isPersona,
                required String content,
                required DateTime timestamp,
                Value<String?> expression = const Value.absent(),
              }) => VnGroupMessagesCompanion.insert(
                id: id,
                chatId: chatId,
                isPersona: isPersona,
                content: content,
                timestamp: timestamp,
                expression: expression,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$VnGroupMessagesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({chatId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (chatId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.chatId,
                                referencedTable:
                                    $$VnGroupMessagesTableReferences
                                        ._chatIdTable(db),
                                referencedColumn:
                                    $$VnGroupMessagesTableReferences
                                        ._chatIdTable(db)
                                        .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$VnGroupMessagesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $VnGroupMessagesTable,
      VnGroupMessage,
      $$VnGroupMessagesTableFilterComposer,
      $$VnGroupMessagesTableOrderingComposer,
      $$VnGroupMessagesTableAnnotationComposer,
      $$VnGroupMessagesTableCreateCompanionBuilder,
      $$VnGroupMessagesTableUpdateCompanionBuilder,
      (VnGroupMessage, $$VnGroupMessagesTableReferences),
      VnGroupMessage,
      PrefetchHooks Function({bool chatId})
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$CharactersTableTableManager get characters =>
      $$CharactersTableTableManager(_db, _db.characters);
  $$VisualNovelScenariosTableTableManager get visualNovelScenarios =>
      $$VisualNovelScenariosTableTableManager(_db, _db.visualNovelScenarios);
  $$ChatsTableTableManager get chats =>
      $$ChatsTableTableManager(_db, _db.chats);
  $$ParticipantsTableTableManager get participants =>
      $$ParticipantsTableTableManager(_db, _db.participants);
  $$CgScenesTableTableManager get cgScenes =>
      $$CgScenesTableTableManager(_db, _db.cgScenes);
  $$TagsTableTableManager get tags => $$TagsTableTableManager(_db, _db.tags);
  $$CharacterTagsTableTableManager get characterTags =>
      $$CharacterTagsTableTableManager(_db, _db.characterTags);
  $$AppSettingsTableTableManager get appSettings =>
      $$AppSettingsTableTableManager(_db, _db.appSettings);
  $$CharacterExpressionsTableTableManager get characterExpressions =>
      $$CharacterExpressionsTableTableManager(_db, _db.characterExpressions);
  $$VnMessagesTableTableManager get vnMessages =>
      $$VnMessagesTableTableManager(_db, _db.vnMessages);
  $$GroupsTableTableManager get groups =>
      $$GroupsTableTableManager(_db, _db.groups);
  $$GroupVisualNovelScenariosTableTableManager get groupVisualNovelScenarios =>
      $$GroupVisualNovelScenariosTableTableManager(
        _db,
        _db.groupVisualNovelScenarios,
      );
  $$GroupExpressionsTableTableManager get groupExpressions =>
      $$GroupExpressionsTableTableManager(_db, _db.groupExpressions);
  $$VnGroupMessagesTableTableManager get vnGroupMessages =>
      $$VnGroupMessagesTableTableManager(_db, _db.vnGroupMessages);
}
