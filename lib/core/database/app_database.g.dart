// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $GoalsTable extends Goals with TableInfo<$GoalsTable, GoalRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $GoalsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    check: () => ComparableExpr(title.length).isBetweenValues(1, 240),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _iconKeyMeta = const VerificationMeta(
    'iconKey',
  );
  @override
  late final GeneratedColumn<String> iconKey = GeneratedColumn<String>(
    'icon_key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _colorKeyMeta = const VerificationMeta(
    'colorKey',
  );
  @override
  late final GeneratedColumn<String> colorKey = GeneratedColumn<String>(
    'color_key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _targetMinutesMeta = const VerificationMeta(
    'targetMinutes',
  );
  @override
  late final GeneratedColumn<int> targetMinutes = GeneratedColumn<int>(
    'target_minutes',
    aliasedName,
    false,
    check: () => ComparableExpr(targetMinutes).isBetweenValues(1, 600),
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _repeatDaysMeta = const VerificationMeta(
    'repeatDays',
  );
  @override
  late final GeneratedColumn<int> repeatDays = GeneratedColumn<int>(
    'repeat_days',
    aliasedName,
    false,
    check: () => ComparableExpr(repeatDays).isBetweenValues(1, 127),
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<LocalDate, String> startDate =
      GeneratedColumn<String>(
        'start_date',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<LocalDate>($GoalsTable.$converterstartDate);
  @override
  late final GeneratedColumnWithTypeConverter<LocalDate?, String>
  historyThrough = GeneratedColumn<String>(
    'history_through',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  ).withConverter<LocalDate?>($GoalsTable.$converterhistoryThroughn);
  static const VerificationMeta _remindersEnabledMeta = const VerificationMeta(
    'remindersEnabled',
  );
  @override
  late final GeneratedColumn<bool> remindersEnabled = GeneratedColumn<bool>(
    'reminders_enabled',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("reminders_enabled" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _reminderStartMinutesMeta =
      const VerificationMeta('reminderStartMinutes');
  @override
  late final GeneratedColumn<int> reminderStartMinutes = GeneratedColumn<int>(
    'reminder_start_minutes',
    aliasedName,
    false,
    check: () => ComparableExpr(reminderStartMinutes).isBetweenValues(0, 1439),
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(540),
  );
  static const VerificationMeta _reminderIntensityMeta = const VerificationMeta(
    'reminderIntensity',
  );
  @override
  late final GeneratedColumn<String> reminderIntensity =
      GeneratedColumn<String>(
        'reminder_intensity',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant('normal'),
      );
  static const VerificationMeta _archivedAtMeta = const VerificationMeta(
    'archivedAt',
  );
  @override
  late final GeneratedColumn<DateTime> archivedAt = GeneratedColumn<DateTime>(
    'archived_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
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
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    title,
    iconKey,
    colorKey,
    targetMinutes,
    repeatDays,
    startDate,
    historyThrough,
    remindersEnabled,
    reminderStartMinutes,
    reminderIntensity,
    archivedAt,
    deletedAt,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'goals';
  @override
  VerificationContext validateIntegrity(
    Insertable<GoalRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('icon_key')) {
      context.handle(
        _iconKeyMeta,
        iconKey.isAcceptableOrUnknown(data['icon_key']!, _iconKeyMeta),
      );
    } else if (isInserting) {
      context.missing(_iconKeyMeta);
    }
    if (data.containsKey('color_key')) {
      context.handle(
        _colorKeyMeta,
        colorKey.isAcceptableOrUnknown(data['color_key']!, _colorKeyMeta),
      );
    } else if (isInserting) {
      context.missing(_colorKeyMeta);
    }
    if (data.containsKey('target_minutes')) {
      context.handle(
        _targetMinutesMeta,
        targetMinutes.isAcceptableOrUnknown(
          data['target_minutes']!,
          _targetMinutesMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_targetMinutesMeta);
    }
    if (data.containsKey('repeat_days')) {
      context.handle(
        _repeatDaysMeta,
        repeatDays.isAcceptableOrUnknown(data['repeat_days']!, _repeatDaysMeta),
      );
    } else if (isInserting) {
      context.missing(_repeatDaysMeta);
    }
    if (data.containsKey('reminders_enabled')) {
      context.handle(
        _remindersEnabledMeta,
        remindersEnabled.isAcceptableOrUnknown(
          data['reminders_enabled']!,
          _remindersEnabledMeta,
        ),
      );
    }
    if (data.containsKey('reminder_start_minutes')) {
      context.handle(
        _reminderStartMinutesMeta,
        reminderStartMinutes.isAcceptableOrUnknown(
          data['reminder_start_minutes']!,
          _reminderStartMinutesMeta,
        ),
      );
    }
    if (data.containsKey('reminder_intensity')) {
      context.handle(
        _reminderIntensityMeta,
        reminderIntensity.isAcceptableOrUnknown(
          data['reminder_intensity']!,
          _reminderIntensityMeta,
        ),
      );
    }
    if (data.containsKey('archived_at')) {
      context.handle(
        _archivedAtMeta,
        archivedAt.isAcceptableOrUnknown(data['archived_at']!, _archivedAtMeta),
      );
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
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
  GoalRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return GoalRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      iconKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}icon_key'],
      )!,
      colorKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}color_key'],
      )!,
      targetMinutes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}target_minutes'],
      )!,
      repeatDays: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}repeat_days'],
      )!,
      startDate: $GoalsTable.$converterstartDate.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}start_date'],
        )!,
      ),
      historyThrough: $GoalsTable.$converterhistoryThroughn.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}history_through'],
        ),
      ),
      remindersEnabled: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}reminders_enabled'],
      )!,
      reminderStartMinutes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}reminder_start_minutes'],
      )!,
      reminderIntensity: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}reminder_intensity'],
      )!,
      archivedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}archived_at'],
      ),
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}deleted_at'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $GoalsTable createAlias(String alias) {
    return $GoalsTable(attachedDatabase, alias);
  }

  static TypeConverter<LocalDate, String> $converterstartDate =
      const LocalDateConverter();
  static TypeConverter<LocalDate, String> $converterhistoryThrough =
      const LocalDateConverter();
  static TypeConverter<LocalDate?, String?> $converterhistoryThroughn =
      NullAwareTypeConverter.wrap($converterhistoryThrough);
}

class GoalRow extends DataClass implements Insertable<GoalRow> {
  final int id;

  /// Validated to 60 visible characters in Dart. The database allows 240
  /// code points because Bangla characters often span several.
  final String title;
  final String iconKey;
  final String colorKey;
  final int targetMinutes;

  /// Bit 0 is Monday … bit 6 is Sunday. At least one day is required.
  final int repeatDays;
  final LocalDate startDate;

  /// The last day whose logs have been backfilled. Null until the first run.
  final LocalDate? historyThrough;

  /// Reminders for this goal. On by default (schema v3).
  final bool remindersEnabled;

  /// Minutes after local midnight: when reminders for this goal start.
  final int reminderStartMinutes;

  /// `gentle`, `normal` or `persistent` (shown as Crazy). Never rename.
  final String reminderIntensity;
  final DateTime? archivedAt;
  final DateTime? deletedAt;
  final DateTime createdAt;
  final DateTime updatedAt;
  const GoalRow({
    required this.id,
    required this.title,
    required this.iconKey,
    required this.colorKey,
    required this.targetMinutes,
    required this.repeatDays,
    required this.startDate,
    this.historyThrough,
    required this.remindersEnabled,
    required this.reminderStartMinutes,
    required this.reminderIntensity,
    this.archivedAt,
    this.deletedAt,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['title'] = Variable<String>(title);
    map['icon_key'] = Variable<String>(iconKey);
    map['color_key'] = Variable<String>(colorKey);
    map['target_minutes'] = Variable<int>(targetMinutes);
    map['repeat_days'] = Variable<int>(repeatDays);
    {
      map['start_date'] = Variable<String>(
        $GoalsTable.$converterstartDate.toSql(startDate),
      );
    }
    if (!nullToAbsent || historyThrough != null) {
      map['history_through'] = Variable<String>(
        $GoalsTable.$converterhistoryThroughn.toSql(historyThrough),
      );
    }
    map['reminders_enabled'] = Variable<bool>(remindersEnabled);
    map['reminder_start_minutes'] = Variable<int>(reminderStartMinutes);
    map['reminder_intensity'] = Variable<String>(reminderIntensity);
    if (!nullToAbsent || archivedAt != null) {
      map['archived_at'] = Variable<DateTime>(archivedAt);
    }
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  GoalsCompanion toCompanion(bool nullToAbsent) {
    return GoalsCompanion(
      id: Value(id),
      title: Value(title),
      iconKey: Value(iconKey),
      colorKey: Value(colorKey),
      targetMinutes: Value(targetMinutes),
      repeatDays: Value(repeatDays),
      startDate: Value(startDate),
      historyThrough: historyThrough == null && nullToAbsent
          ? const Value.absent()
          : Value(historyThrough),
      remindersEnabled: Value(remindersEnabled),
      reminderStartMinutes: Value(reminderStartMinutes),
      reminderIntensity: Value(reminderIntensity),
      archivedAt: archivedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(archivedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory GoalRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return GoalRow(
      id: serializer.fromJson<int>(json['id']),
      title: serializer.fromJson<String>(json['title']),
      iconKey: serializer.fromJson<String>(json['iconKey']),
      colorKey: serializer.fromJson<String>(json['colorKey']),
      targetMinutes: serializer.fromJson<int>(json['targetMinutes']),
      repeatDays: serializer.fromJson<int>(json['repeatDays']),
      startDate: serializer.fromJson<LocalDate>(json['startDate']),
      historyThrough: serializer.fromJson<LocalDate?>(json['historyThrough']),
      remindersEnabled: serializer.fromJson<bool>(json['remindersEnabled']),
      reminderStartMinutes: serializer.fromJson<int>(
        json['reminderStartMinutes'],
      ),
      reminderIntensity: serializer.fromJson<String>(json['reminderIntensity']),
      archivedAt: serializer.fromJson<DateTime?>(json['archivedAt']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'title': serializer.toJson<String>(title),
      'iconKey': serializer.toJson<String>(iconKey),
      'colorKey': serializer.toJson<String>(colorKey),
      'targetMinutes': serializer.toJson<int>(targetMinutes),
      'repeatDays': serializer.toJson<int>(repeatDays),
      'startDate': serializer.toJson<LocalDate>(startDate),
      'historyThrough': serializer.toJson<LocalDate?>(historyThrough),
      'remindersEnabled': serializer.toJson<bool>(remindersEnabled),
      'reminderStartMinutes': serializer.toJson<int>(reminderStartMinutes),
      'reminderIntensity': serializer.toJson<String>(reminderIntensity),
      'archivedAt': serializer.toJson<DateTime?>(archivedAt),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  GoalRow copyWith({
    int? id,
    String? title,
    String? iconKey,
    String? colorKey,
    int? targetMinutes,
    int? repeatDays,
    LocalDate? startDate,
    Value<LocalDate?> historyThrough = const Value.absent(),
    bool? remindersEnabled,
    int? reminderStartMinutes,
    String? reminderIntensity,
    Value<DateTime?> archivedAt = const Value.absent(),
    Value<DateTime?> deletedAt = const Value.absent(),
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => GoalRow(
    id: id ?? this.id,
    title: title ?? this.title,
    iconKey: iconKey ?? this.iconKey,
    colorKey: colorKey ?? this.colorKey,
    targetMinutes: targetMinutes ?? this.targetMinutes,
    repeatDays: repeatDays ?? this.repeatDays,
    startDate: startDate ?? this.startDate,
    historyThrough: historyThrough.present
        ? historyThrough.value
        : this.historyThrough,
    remindersEnabled: remindersEnabled ?? this.remindersEnabled,
    reminderStartMinutes: reminderStartMinutes ?? this.reminderStartMinutes,
    reminderIntensity: reminderIntensity ?? this.reminderIntensity,
    archivedAt: archivedAt.present ? archivedAt.value : this.archivedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  GoalRow copyWithCompanion(GoalsCompanion data) {
    return GoalRow(
      id: data.id.present ? data.id.value : this.id,
      title: data.title.present ? data.title.value : this.title,
      iconKey: data.iconKey.present ? data.iconKey.value : this.iconKey,
      colorKey: data.colorKey.present ? data.colorKey.value : this.colorKey,
      targetMinutes: data.targetMinutes.present
          ? data.targetMinutes.value
          : this.targetMinutes,
      repeatDays: data.repeatDays.present
          ? data.repeatDays.value
          : this.repeatDays,
      startDate: data.startDate.present ? data.startDate.value : this.startDate,
      historyThrough: data.historyThrough.present
          ? data.historyThrough.value
          : this.historyThrough,
      remindersEnabled: data.remindersEnabled.present
          ? data.remindersEnabled.value
          : this.remindersEnabled,
      reminderStartMinutes: data.reminderStartMinutes.present
          ? data.reminderStartMinutes.value
          : this.reminderStartMinutes,
      reminderIntensity: data.reminderIntensity.present
          ? data.reminderIntensity.value
          : this.reminderIntensity,
      archivedAt: data.archivedAt.present
          ? data.archivedAt.value
          : this.archivedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('GoalRow(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('iconKey: $iconKey, ')
          ..write('colorKey: $colorKey, ')
          ..write('targetMinutes: $targetMinutes, ')
          ..write('repeatDays: $repeatDays, ')
          ..write('startDate: $startDate, ')
          ..write('historyThrough: $historyThrough, ')
          ..write('remindersEnabled: $remindersEnabled, ')
          ..write('reminderStartMinutes: $reminderStartMinutes, ')
          ..write('reminderIntensity: $reminderIntensity, ')
          ..write('archivedAt: $archivedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    title,
    iconKey,
    colorKey,
    targetMinutes,
    repeatDays,
    startDate,
    historyThrough,
    remindersEnabled,
    reminderStartMinutes,
    reminderIntensity,
    archivedAt,
    deletedAt,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is GoalRow &&
          other.id == this.id &&
          other.title == this.title &&
          other.iconKey == this.iconKey &&
          other.colorKey == this.colorKey &&
          other.targetMinutes == this.targetMinutes &&
          other.repeatDays == this.repeatDays &&
          other.startDate == this.startDate &&
          other.historyThrough == this.historyThrough &&
          other.remindersEnabled == this.remindersEnabled &&
          other.reminderStartMinutes == this.reminderStartMinutes &&
          other.reminderIntensity == this.reminderIntensity &&
          other.archivedAt == this.archivedAt &&
          other.deletedAt == this.deletedAt &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class GoalsCompanion extends UpdateCompanion<GoalRow> {
  final Value<int> id;
  final Value<String> title;
  final Value<String> iconKey;
  final Value<String> colorKey;
  final Value<int> targetMinutes;
  final Value<int> repeatDays;
  final Value<LocalDate> startDate;
  final Value<LocalDate?> historyThrough;
  final Value<bool> remindersEnabled;
  final Value<int> reminderStartMinutes;
  final Value<String> reminderIntensity;
  final Value<DateTime?> archivedAt;
  final Value<DateTime?> deletedAt;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  const GoalsCompanion({
    this.id = const Value.absent(),
    this.title = const Value.absent(),
    this.iconKey = const Value.absent(),
    this.colorKey = const Value.absent(),
    this.targetMinutes = const Value.absent(),
    this.repeatDays = const Value.absent(),
    this.startDate = const Value.absent(),
    this.historyThrough = const Value.absent(),
    this.remindersEnabled = const Value.absent(),
    this.reminderStartMinutes = const Value.absent(),
    this.reminderIntensity = const Value.absent(),
    this.archivedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  GoalsCompanion.insert({
    this.id = const Value.absent(),
    required String title,
    required String iconKey,
    required String colorKey,
    required int targetMinutes,
    required int repeatDays,
    required LocalDate startDate,
    this.historyThrough = const Value.absent(),
    this.remindersEnabled = const Value.absent(),
    this.reminderStartMinutes = const Value.absent(),
    this.reminderIntensity = const Value.absent(),
    this.archivedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : title = Value(title),
       iconKey = Value(iconKey),
       colorKey = Value(colorKey),
       targetMinutes = Value(targetMinutes),
       repeatDays = Value(repeatDays),
       startDate = Value(startDate),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<GoalRow> custom({
    Expression<int>? id,
    Expression<String>? title,
    Expression<String>? iconKey,
    Expression<String>? colorKey,
    Expression<int>? targetMinutes,
    Expression<int>? repeatDays,
    Expression<String>? startDate,
    Expression<String>? historyThrough,
    Expression<bool>? remindersEnabled,
    Expression<int>? reminderStartMinutes,
    Expression<String>? reminderIntensity,
    Expression<DateTime>? archivedAt,
    Expression<DateTime>? deletedAt,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (title != null) 'title': title,
      if (iconKey != null) 'icon_key': iconKey,
      if (colorKey != null) 'color_key': colorKey,
      if (targetMinutes != null) 'target_minutes': targetMinutes,
      if (repeatDays != null) 'repeat_days': repeatDays,
      if (startDate != null) 'start_date': startDate,
      if (historyThrough != null) 'history_through': historyThrough,
      if (remindersEnabled != null) 'reminders_enabled': remindersEnabled,
      if (reminderStartMinutes != null)
        'reminder_start_minutes': reminderStartMinutes,
      if (reminderIntensity != null) 'reminder_intensity': reminderIntensity,
      if (archivedAt != null) 'archived_at': archivedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  GoalsCompanion copyWith({
    Value<int>? id,
    Value<String>? title,
    Value<String>? iconKey,
    Value<String>? colorKey,
    Value<int>? targetMinutes,
    Value<int>? repeatDays,
    Value<LocalDate>? startDate,
    Value<LocalDate?>? historyThrough,
    Value<bool>? remindersEnabled,
    Value<int>? reminderStartMinutes,
    Value<String>? reminderIntensity,
    Value<DateTime?>? archivedAt,
    Value<DateTime?>? deletedAt,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
  }) {
    return GoalsCompanion(
      id: id ?? this.id,
      title: title ?? this.title,
      iconKey: iconKey ?? this.iconKey,
      colorKey: colorKey ?? this.colorKey,
      targetMinutes: targetMinutes ?? this.targetMinutes,
      repeatDays: repeatDays ?? this.repeatDays,
      startDate: startDate ?? this.startDate,
      historyThrough: historyThrough ?? this.historyThrough,
      remindersEnabled: remindersEnabled ?? this.remindersEnabled,
      reminderStartMinutes: reminderStartMinutes ?? this.reminderStartMinutes,
      reminderIntensity: reminderIntensity ?? this.reminderIntensity,
      archivedAt: archivedAt ?? this.archivedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (iconKey.present) {
      map['icon_key'] = Variable<String>(iconKey.value);
    }
    if (colorKey.present) {
      map['color_key'] = Variable<String>(colorKey.value);
    }
    if (targetMinutes.present) {
      map['target_minutes'] = Variable<int>(targetMinutes.value);
    }
    if (repeatDays.present) {
      map['repeat_days'] = Variable<int>(repeatDays.value);
    }
    if (startDate.present) {
      map['start_date'] = Variable<String>(
        $GoalsTable.$converterstartDate.toSql(startDate.value),
      );
    }
    if (historyThrough.present) {
      map['history_through'] = Variable<String>(
        $GoalsTable.$converterhistoryThroughn.toSql(historyThrough.value),
      );
    }
    if (remindersEnabled.present) {
      map['reminders_enabled'] = Variable<bool>(remindersEnabled.value);
    }
    if (reminderStartMinutes.present) {
      map['reminder_start_minutes'] = Variable<int>(reminderStartMinutes.value);
    }
    if (reminderIntensity.present) {
      map['reminder_intensity'] = Variable<String>(reminderIntensity.value);
    }
    if (archivedAt.present) {
      map['archived_at'] = Variable<DateTime>(archivedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('GoalsCompanion(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('iconKey: $iconKey, ')
          ..write('colorKey: $colorKey, ')
          ..write('targetMinutes: $targetMinutes, ')
          ..write('repeatDays: $repeatDays, ')
          ..write('startDate: $startDate, ')
          ..write('historyThrough: $historyThrough, ')
          ..write('remindersEnabled: $remindersEnabled, ')
          ..write('reminderStartMinutes: $reminderStartMinutes, ')
          ..write('reminderIntensity: $reminderIntensity, ')
          ..write('archivedAt: $archivedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $DailyLogsTable extends DailyLogs
    with TableInfo<$DailyLogsTable, DailyLogRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DailyLogsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _goalIdMeta = const VerificationMeta('goalId');
  @override
  late final GeneratedColumn<int> goalId = GeneratedColumn<int>(
    'goal_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES goals (id)',
    ),
  );
  @override
  late final GeneratedColumnWithTypeConverter<LocalDate, String> date =
      GeneratedColumn<String>(
        'date',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<LocalDate>($DailyLogsTable.$converterdate);
  static const VerificationMeta _targetMinutesMeta = const VerificationMeta(
    'targetMinutes',
  );
  @override
  late final GeneratedColumn<int> targetMinutes = GeneratedColumn<int>(
    'target_minutes',
    aliasedName,
    false,
    check: () => ComparableExpr(targetMinutes).isBetweenValues(1, 600),
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _completedSecondsMeta = const VerificationMeta(
    'completedSeconds',
  );
  @override
  late final GeneratedColumn<int> completedSeconds = GeneratedColumn<int>(
    'completed_seconds',
    aliasedName,
    false,
    check: () => ComparableExpr(completedSeconds).isBiggerOrEqualValue(0),
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    check: () => status.isIn(const ['pending', 'completed', 'missed']),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _completionMethodMeta = const VerificationMeta(
    'completionMethod',
  );
  @override
  late final GeneratedColumn<String> completionMethod = GeneratedColumn<String>(
    'completion_method',
    aliasedName,
    true,
    check: () => completionMethod.isIn(const ['timer', 'manual']),
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _completedAtMeta = const VerificationMeta(
    'completedAt',
  );
  @override
  late final GeneratedColumn<DateTime> completedAt = GeneratedColumn<DateTime>(
    'completed_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    goalId,
    date,
    targetMinutes,
    completedSeconds,
    status,
    completionMethod,
    completedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'daily_logs';
  @override
  VerificationContext validateIntegrity(
    Insertable<DailyLogRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('goal_id')) {
      context.handle(
        _goalIdMeta,
        goalId.isAcceptableOrUnknown(data['goal_id']!, _goalIdMeta),
      );
    } else if (isInserting) {
      context.missing(_goalIdMeta);
    }
    if (data.containsKey('target_minutes')) {
      context.handle(
        _targetMinutesMeta,
        targetMinutes.isAcceptableOrUnknown(
          data['target_minutes']!,
          _targetMinutesMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_targetMinutesMeta);
    }
    if (data.containsKey('completed_seconds')) {
      context.handle(
        _completedSecondsMeta,
        completedSeconds.isAcceptableOrUnknown(
          data['completed_seconds']!,
          _completedSecondsMeta,
        ),
      );
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    } else if (isInserting) {
      context.missing(_statusMeta);
    }
    if (data.containsKey('completion_method')) {
      context.handle(
        _completionMethodMeta,
        completionMethod.isAcceptableOrUnknown(
          data['completion_method']!,
          _completionMethodMeta,
        ),
      );
    }
    if (data.containsKey('completed_at')) {
      context.handle(
        _completedAtMeta,
        completedAt.isAcceptableOrUnknown(
          data['completed_at']!,
          _completedAtMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {goalId, date},
  ];
  @override
  DailyLogRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DailyLogRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      goalId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}goal_id'],
      )!,
      date: $DailyLogsTable.$converterdate.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}date'],
        )!,
      ),
      targetMinutes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}target_minutes'],
      )!,
      completedSeconds: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}completed_seconds'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      completionMethod: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}completion_method'],
      ),
      completedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}completed_at'],
      ),
    );
  }

  @override
  $DailyLogsTable createAlias(String alias) {
    return $DailyLogsTable(attachedDatabase, alias);
  }

  static TypeConverter<LocalDate, String> $converterdate =
      const LocalDateConverter();
}

class DailyLogRow extends DataClass implements Insertable<DailyLogRow> {
  final int id;
  final int goalId;
  final LocalDate date;

  /// The goal's target on this day, frozen when the row is created.
  final int targetMinutes;

  /// Real tracked seconds only. Manual completion never changes it.
  final int completedSeconds;
  final String status;
  final String? completionMethod;
  final DateTime? completedAt;
  const DailyLogRow({
    required this.id,
    required this.goalId,
    required this.date,
    required this.targetMinutes,
    required this.completedSeconds,
    required this.status,
    this.completionMethod,
    this.completedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['goal_id'] = Variable<int>(goalId);
    {
      map['date'] = Variable<String>(
        $DailyLogsTable.$converterdate.toSql(date),
      );
    }
    map['target_minutes'] = Variable<int>(targetMinutes);
    map['completed_seconds'] = Variable<int>(completedSeconds);
    map['status'] = Variable<String>(status);
    if (!nullToAbsent || completionMethod != null) {
      map['completion_method'] = Variable<String>(completionMethod);
    }
    if (!nullToAbsent || completedAt != null) {
      map['completed_at'] = Variable<DateTime>(completedAt);
    }
    return map;
  }

  DailyLogsCompanion toCompanion(bool nullToAbsent) {
    return DailyLogsCompanion(
      id: Value(id),
      goalId: Value(goalId),
      date: Value(date),
      targetMinutes: Value(targetMinutes),
      completedSeconds: Value(completedSeconds),
      status: Value(status),
      completionMethod: completionMethod == null && nullToAbsent
          ? const Value.absent()
          : Value(completionMethod),
      completedAt: completedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(completedAt),
    );
  }

  factory DailyLogRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DailyLogRow(
      id: serializer.fromJson<int>(json['id']),
      goalId: serializer.fromJson<int>(json['goalId']),
      date: serializer.fromJson<LocalDate>(json['date']),
      targetMinutes: serializer.fromJson<int>(json['targetMinutes']),
      completedSeconds: serializer.fromJson<int>(json['completedSeconds']),
      status: serializer.fromJson<String>(json['status']),
      completionMethod: serializer.fromJson<String?>(json['completionMethod']),
      completedAt: serializer.fromJson<DateTime?>(json['completedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'goalId': serializer.toJson<int>(goalId),
      'date': serializer.toJson<LocalDate>(date),
      'targetMinutes': serializer.toJson<int>(targetMinutes),
      'completedSeconds': serializer.toJson<int>(completedSeconds),
      'status': serializer.toJson<String>(status),
      'completionMethod': serializer.toJson<String?>(completionMethod),
      'completedAt': serializer.toJson<DateTime?>(completedAt),
    };
  }

  DailyLogRow copyWith({
    int? id,
    int? goalId,
    LocalDate? date,
    int? targetMinutes,
    int? completedSeconds,
    String? status,
    Value<String?> completionMethod = const Value.absent(),
    Value<DateTime?> completedAt = const Value.absent(),
  }) => DailyLogRow(
    id: id ?? this.id,
    goalId: goalId ?? this.goalId,
    date: date ?? this.date,
    targetMinutes: targetMinutes ?? this.targetMinutes,
    completedSeconds: completedSeconds ?? this.completedSeconds,
    status: status ?? this.status,
    completionMethod: completionMethod.present
        ? completionMethod.value
        : this.completionMethod,
    completedAt: completedAt.present ? completedAt.value : this.completedAt,
  );
  DailyLogRow copyWithCompanion(DailyLogsCompanion data) {
    return DailyLogRow(
      id: data.id.present ? data.id.value : this.id,
      goalId: data.goalId.present ? data.goalId.value : this.goalId,
      date: data.date.present ? data.date.value : this.date,
      targetMinutes: data.targetMinutes.present
          ? data.targetMinutes.value
          : this.targetMinutes,
      completedSeconds: data.completedSeconds.present
          ? data.completedSeconds.value
          : this.completedSeconds,
      status: data.status.present ? data.status.value : this.status,
      completionMethod: data.completionMethod.present
          ? data.completionMethod.value
          : this.completionMethod,
      completedAt: data.completedAt.present
          ? data.completedAt.value
          : this.completedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DailyLogRow(')
          ..write('id: $id, ')
          ..write('goalId: $goalId, ')
          ..write('date: $date, ')
          ..write('targetMinutes: $targetMinutes, ')
          ..write('completedSeconds: $completedSeconds, ')
          ..write('status: $status, ')
          ..write('completionMethod: $completionMethod, ')
          ..write('completedAt: $completedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    goalId,
    date,
    targetMinutes,
    completedSeconds,
    status,
    completionMethod,
    completedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DailyLogRow &&
          other.id == this.id &&
          other.goalId == this.goalId &&
          other.date == this.date &&
          other.targetMinutes == this.targetMinutes &&
          other.completedSeconds == this.completedSeconds &&
          other.status == this.status &&
          other.completionMethod == this.completionMethod &&
          other.completedAt == this.completedAt);
}

class DailyLogsCompanion extends UpdateCompanion<DailyLogRow> {
  final Value<int> id;
  final Value<int> goalId;
  final Value<LocalDate> date;
  final Value<int> targetMinutes;
  final Value<int> completedSeconds;
  final Value<String> status;
  final Value<String?> completionMethod;
  final Value<DateTime?> completedAt;
  const DailyLogsCompanion({
    this.id = const Value.absent(),
    this.goalId = const Value.absent(),
    this.date = const Value.absent(),
    this.targetMinutes = const Value.absent(),
    this.completedSeconds = const Value.absent(),
    this.status = const Value.absent(),
    this.completionMethod = const Value.absent(),
    this.completedAt = const Value.absent(),
  });
  DailyLogsCompanion.insert({
    this.id = const Value.absent(),
    required int goalId,
    required LocalDate date,
    required int targetMinutes,
    this.completedSeconds = const Value.absent(),
    required String status,
    this.completionMethod = const Value.absent(),
    this.completedAt = const Value.absent(),
  }) : goalId = Value(goalId),
       date = Value(date),
       targetMinutes = Value(targetMinutes),
       status = Value(status);
  static Insertable<DailyLogRow> custom({
    Expression<int>? id,
    Expression<int>? goalId,
    Expression<String>? date,
    Expression<int>? targetMinutes,
    Expression<int>? completedSeconds,
    Expression<String>? status,
    Expression<String>? completionMethod,
    Expression<DateTime>? completedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (goalId != null) 'goal_id': goalId,
      if (date != null) 'date': date,
      if (targetMinutes != null) 'target_minutes': targetMinutes,
      if (completedSeconds != null) 'completed_seconds': completedSeconds,
      if (status != null) 'status': status,
      if (completionMethod != null) 'completion_method': completionMethod,
      if (completedAt != null) 'completed_at': completedAt,
    });
  }

  DailyLogsCompanion copyWith({
    Value<int>? id,
    Value<int>? goalId,
    Value<LocalDate>? date,
    Value<int>? targetMinutes,
    Value<int>? completedSeconds,
    Value<String>? status,
    Value<String?>? completionMethod,
    Value<DateTime?>? completedAt,
  }) {
    return DailyLogsCompanion(
      id: id ?? this.id,
      goalId: goalId ?? this.goalId,
      date: date ?? this.date,
      targetMinutes: targetMinutes ?? this.targetMinutes,
      completedSeconds: completedSeconds ?? this.completedSeconds,
      status: status ?? this.status,
      completionMethod: completionMethod ?? this.completionMethod,
      completedAt: completedAt ?? this.completedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (goalId.present) {
      map['goal_id'] = Variable<int>(goalId.value);
    }
    if (date.present) {
      map['date'] = Variable<String>(
        $DailyLogsTable.$converterdate.toSql(date.value),
      );
    }
    if (targetMinutes.present) {
      map['target_minutes'] = Variable<int>(targetMinutes.value);
    }
    if (completedSeconds.present) {
      map['completed_seconds'] = Variable<int>(completedSeconds.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (completionMethod.present) {
      map['completion_method'] = Variable<String>(completionMethod.value);
    }
    if (completedAt.present) {
      map['completed_at'] = Variable<DateTime>(completedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DailyLogsCompanion(')
          ..write('id: $id, ')
          ..write('goalId: $goalId, ')
          ..write('date: $date, ')
          ..write('targetMinutes: $targetMinutes, ')
          ..write('completedSeconds: $completedSeconds, ')
          ..write('status: $status, ')
          ..write('completionMethod: $completionMethod, ')
          ..write('completedAt: $completedAt')
          ..write(')'))
        .toString();
  }
}

class $FocusSessionsTable extends FocusSessions
    with TableInfo<$FocusSessionsTable, FocusSessionRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FocusSessionsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _goalIdMeta = const VerificationMeta('goalId');
  @override
  late final GeneratedColumn<int> goalId = GeneratedColumn<int>(
    'goal_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES goals (id)',
    ),
  );
  @override
  late final GeneratedColumnWithTypeConverter<LocalDate, String> date =
      GeneratedColumn<String>(
        'date',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<LocalDate>($FocusSessionsTable.$converterdate);
  static const VerificationMeta _plannedSecondsMeta = const VerificationMeta(
    'plannedSeconds',
  );
  @override
  late final GeneratedColumn<int> plannedSeconds = GeneratedColumn<int>(
    'planned_seconds',
    aliasedName,
    false,
    check: () => ComparableExpr(plannedSeconds).isBetweenValues(1, 600 * 60),
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _accumulatedSecondsMeta =
      const VerificationMeta('accumulatedSeconds');
  @override
  late final GeneratedColumn<int> accumulatedSeconds = GeneratedColumn<int>(
    'accumulated_seconds',
    aliasedName,
    false,
    check: () => ComparableExpr(accumulatedSeconds).isBiggerOrEqualValue(0),
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _stateMeta = const VerificationMeta('state');
  @override
  late final GeneratedColumn<String> state = GeneratedColumn<String>(
    'state',
    aliasedName,
    false,
    check: () => state.isIn(const ['running', 'paused', 'completed', 'ended']),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _startedAtMeta = const VerificationMeta(
    'startedAt',
  );
  @override
  late final GeneratedColumn<DateTime> startedAt = GeneratedColumn<DateTime>(
    'started_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _lastResumedAtMeta = const VerificationMeta(
    'lastResumedAt',
  );
  @override
  late final GeneratedColumn<DateTime> lastResumedAt =
      GeneratedColumn<DateTime>(
        'last_resumed_at',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _pausedAtMeta = const VerificationMeta(
    'pausedAt',
  );
  @override
  late final GeneratedColumn<DateTime> pausedAt = GeneratedColumn<DateTime>(
    'paused_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _endedAtMeta = const VerificationMeta(
    'endedAt',
  );
  @override
  late final GeneratedColumn<DateTime> endedAt = GeneratedColumn<DateTime>(
    'ended_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    goalId,
    date,
    plannedSeconds,
    accumulatedSeconds,
    state,
    startedAt,
    lastResumedAt,
    pausedAt,
    endedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'focus_sessions';
  @override
  VerificationContext validateIntegrity(
    Insertable<FocusSessionRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('goal_id')) {
      context.handle(
        _goalIdMeta,
        goalId.isAcceptableOrUnknown(data['goal_id']!, _goalIdMeta),
      );
    } else if (isInserting) {
      context.missing(_goalIdMeta);
    }
    if (data.containsKey('planned_seconds')) {
      context.handle(
        _plannedSecondsMeta,
        plannedSeconds.isAcceptableOrUnknown(
          data['planned_seconds']!,
          _plannedSecondsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_plannedSecondsMeta);
    }
    if (data.containsKey('accumulated_seconds')) {
      context.handle(
        _accumulatedSecondsMeta,
        accumulatedSeconds.isAcceptableOrUnknown(
          data['accumulated_seconds']!,
          _accumulatedSecondsMeta,
        ),
      );
    }
    if (data.containsKey('state')) {
      context.handle(
        _stateMeta,
        state.isAcceptableOrUnknown(data['state']!, _stateMeta),
      );
    } else if (isInserting) {
      context.missing(_stateMeta);
    }
    if (data.containsKey('started_at')) {
      context.handle(
        _startedAtMeta,
        startedAt.isAcceptableOrUnknown(data['started_at']!, _startedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_startedAtMeta);
    }
    if (data.containsKey('last_resumed_at')) {
      context.handle(
        _lastResumedAtMeta,
        lastResumedAt.isAcceptableOrUnknown(
          data['last_resumed_at']!,
          _lastResumedAtMeta,
        ),
      );
    }
    if (data.containsKey('paused_at')) {
      context.handle(
        _pausedAtMeta,
        pausedAt.isAcceptableOrUnknown(data['paused_at']!, _pausedAtMeta),
      );
    }
    if (data.containsKey('ended_at')) {
      context.handle(
        _endedAtMeta,
        endedAt.isAcceptableOrUnknown(data['ended_at']!, _endedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  FocusSessionRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FocusSessionRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      goalId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}goal_id'],
      )!,
      date: $FocusSessionsTable.$converterdate.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}date'],
        )!,
      ),
      plannedSeconds: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}planned_seconds'],
      )!,
      accumulatedSeconds: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}accumulated_seconds'],
      )!,
      state: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}state'],
      )!,
      startedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}started_at'],
      )!,
      lastResumedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}last_resumed_at'],
      ),
      pausedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}paused_at'],
      ),
      endedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}ended_at'],
      ),
    );
  }

  @override
  $FocusSessionsTable createAlias(String alias) {
    return $FocusSessionsTable(attachedDatabase, alias);
  }

  static TypeConverter<LocalDate, String> $converterdate =
      const LocalDateConverter();
}

class FocusSessionRow extends DataClass implements Insertable<FocusSessionRow> {
  final int id;
  final int goalId;

  /// The day this session counts toward: the local day it started.
  final LocalDate date;

  /// What remained of the day's target when the session started.
  final int plannedSeconds;

  /// Seconds banked by earlier running stretches.
  final int accumulatedSeconds;
  final String state;
  final DateTime startedAt;

  /// Start of the current running stretch. Set only while running.
  final DateTime? lastResumedAt;

  /// When the session was paused. Set only while paused.
  final DateTime? pausedAt;

  /// When the target was reached or the session was ended.
  final DateTime? endedAt;
  const FocusSessionRow({
    required this.id,
    required this.goalId,
    required this.date,
    required this.plannedSeconds,
    required this.accumulatedSeconds,
    required this.state,
    required this.startedAt,
    this.lastResumedAt,
    this.pausedAt,
    this.endedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['goal_id'] = Variable<int>(goalId);
    {
      map['date'] = Variable<String>(
        $FocusSessionsTable.$converterdate.toSql(date),
      );
    }
    map['planned_seconds'] = Variable<int>(plannedSeconds);
    map['accumulated_seconds'] = Variable<int>(accumulatedSeconds);
    map['state'] = Variable<String>(state);
    map['started_at'] = Variable<DateTime>(startedAt);
    if (!nullToAbsent || lastResumedAt != null) {
      map['last_resumed_at'] = Variable<DateTime>(lastResumedAt);
    }
    if (!nullToAbsent || pausedAt != null) {
      map['paused_at'] = Variable<DateTime>(pausedAt);
    }
    if (!nullToAbsent || endedAt != null) {
      map['ended_at'] = Variable<DateTime>(endedAt);
    }
    return map;
  }

  FocusSessionsCompanion toCompanion(bool nullToAbsent) {
    return FocusSessionsCompanion(
      id: Value(id),
      goalId: Value(goalId),
      date: Value(date),
      plannedSeconds: Value(plannedSeconds),
      accumulatedSeconds: Value(accumulatedSeconds),
      state: Value(state),
      startedAt: Value(startedAt),
      lastResumedAt: lastResumedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(lastResumedAt),
      pausedAt: pausedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(pausedAt),
      endedAt: endedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(endedAt),
    );
  }

  factory FocusSessionRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return FocusSessionRow(
      id: serializer.fromJson<int>(json['id']),
      goalId: serializer.fromJson<int>(json['goalId']),
      date: serializer.fromJson<LocalDate>(json['date']),
      plannedSeconds: serializer.fromJson<int>(json['plannedSeconds']),
      accumulatedSeconds: serializer.fromJson<int>(json['accumulatedSeconds']),
      state: serializer.fromJson<String>(json['state']),
      startedAt: serializer.fromJson<DateTime>(json['startedAt']),
      lastResumedAt: serializer.fromJson<DateTime?>(json['lastResumedAt']),
      pausedAt: serializer.fromJson<DateTime?>(json['pausedAt']),
      endedAt: serializer.fromJson<DateTime?>(json['endedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'goalId': serializer.toJson<int>(goalId),
      'date': serializer.toJson<LocalDate>(date),
      'plannedSeconds': serializer.toJson<int>(plannedSeconds),
      'accumulatedSeconds': serializer.toJson<int>(accumulatedSeconds),
      'state': serializer.toJson<String>(state),
      'startedAt': serializer.toJson<DateTime>(startedAt),
      'lastResumedAt': serializer.toJson<DateTime?>(lastResumedAt),
      'pausedAt': serializer.toJson<DateTime?>(pausedAt),
      'endedAt': serializer.toJson<DateTime?>(endedAt),
    };
  }

  FocusSessionRow copyWith({
    int? id,
    int? goalId,
    LocalDate? date,
    int? plannedSeconds,
    int? accumulatedSeconds,
    String? state,
    DateTime? startedAt,
    Value<DateTime?> lastResumedAt = const Value.absent(),
    Value<DateTime?> pausedAt = const Value.absent(),
    Value<DateTime?> endedAt = const Value.absent(),
  }) => FocusSessionRow(
    id: id ?? this.id,
    goalId: goalId ?? this.goalId,
    date: date ?? this.date,
    plannedSeconds: plannedSeconds ?? this.plannedSeconds,
    accumulatedSeconds: accumulatedSeconds ?? this.accumulatedSeconds,
    state: state ?? this.state,
    startedAt: startedAt ?? this.startedAt,
    lastResumedAt: lastResumedAt.present
        ? lastResumedAt.value
        : this.lastResumedAt,
    pausedAt: pausedAt.present ? pausedAt.value : this.pausedAt,
    endedAt: endedAt.present ? endedAt.value : this.endedAt,
  );
  FocusSessionRow copyWithCompanion(FocusSessionsCompanion data) {
    return FocusSessionRow(
      id: data.id.present ? data.id.value : this.id,
      goalId: data.goalId.present ? data.goalId.value : this.goalId,
      date: data.date.present ? data.date.value : this.date,
      plannedSeconds: data.plannedSeconds.present
          ? data.plannedSeconds.value
          : this.plannedSeconds,
      accumulatedSeconds: data.accumulatedSeconds.present
          ? data.accumulatedSeconds.value
          : this.accumulatedSeconds,
      state: data.state.present ? data.state.value : this.state,
      startedAt: data.startedAt.present ? data.startedAt.value : this.startedAt,
      lastResumedAt: data.lastResumedAt.present
          ? data.lastResumedAt.value
          : this.lastResumedAt,
      pausedAt: data.pausedAt.present ? data.pausedAt.value : this.pausedAt,
      endedAt: data.endedAt.present ? data.endedAt.value : this.endedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('FocusSessionRow(')
          ..write('id: $id, ')
          ..write('goalId: $goalId, ')
          ..write('date: $date, ')
          ..write('plannedSeconds: $plannedSeconds, ')
          ..write('accumulatedSeconds: $accumulatedSeconds, ')
          ..write('state: $state, ')
          ..write('startedAt: $startedAt, ')
          ..write('lastResumedAt: $lastResumedAt, ')
          ..write('pausedAt: $pausedAt, ')
          ..write('endedAt: $endedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    goalId,
    date,
    plannedSeconds,
    accumulatedSeconds,
    state,
    startedAt,
    lastResumedAt,
    pausedAt,
    endedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FocusSessionRow &&
          other.id == this.id &&
          other.goalId == this.goalId &&
          other.date == this.date &&
          other.plannedSeconds == this.plannedSeconds &&
          other.accumulatedSeconds == this.accumulatedSeconds &&
          other.state == this.state &&
          other.startedAt == this.startedAt &&
          other.lastResumedAt == this.lastResumedAt &&
          other.pausedAt == this.pausedAt &&
          other.endedAt == this.endedAt);
}

class FocusSessionsCompanion extends UpdateCompanion<FocusSessionRow> {
  final Value<int> id;
  final Value<int> goalId;
  final Value<LocalDate> date;
  final Value<int> plannedSeconds;
  final Value<int> accumulatedSeconds;
  final Value<String> state;
  final Value<DateTime> startedAt;
  final Value<DateTime?> lastResumedAt;
  final Value<DateTime?> pausedAt;
  final Value<DateTime?> endedAt;
  const FocusSessionsCompanion({
    this.id = const Value.absent(),
    this.goalId = const Value.absent(),
    this.date = const Value.absent(),
    this.plannedSeconds = const Value.absent(),
    this.accumulatedSeconds = const Value.absent(),
    this.state = const Value.absent(),
    this.startedAt = const Value.absent(),
    this.lastResumedAt = const Value.absent(),
    this.pausedAt = const Value.absent(),
    this.endedAt = const Value.absent(),
  });
  FocusSessionsCompanion.insert({
    this.id = const Value.absent(),
    required int goalId,
    required LocalDate date,
    required int plannedSeconds,
    this.accumulatedSeconds = const Value.absent(),
    required String state,
    required DateTime startedAt,
    this.lastResumedAt = const Value.absent(),
    this.pausedAt = const Value.absent(),
    this.endedAt = const Value.absent(),
  }) : goalId = Value(goalId),
       date = Value(date),
       plannedSeconds = Value(plannedSeconds),
       state = Value(state),
       startedAt = Value(startedAt);
  static Insertable<FocusSessionRow> custom({
    Expression<int>? id,
    Expression<int>? goalId,
    Expression<String>? date,
    Expression<int>? plannedSeconds,
    Expression<int>? accumulatedSeconds,
    Expression<String>? state,
    Expression<DateTime>? startedAt,
    Expression<DateTime>? lastResumedAt,
    Expression<DateTime>? pausedAt,
    Expression<DateTime>? endedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (goalId != null) 'goal_id': goalId,
      if (date != null) 'date': date,
      if (plannedSeconds != null) 'planned_seconds': plannedSeconds,
      if (accumulatedSeconds != null) 'accumulated_seconds': accumulatedSeconds,
      if (state != null) 'state': state,
      if (startedAt != null) 'started_at': startedAt,
      if (lastResumedAt != null) 'last_resumed_at': lastResumedAt,
      if (pausedAt != null) 'paused_at': pausedAt,
      if (endedAt != null) 'ended_at': endedAt,
    });
  }

  FocusSessionsCompanion copyWith({
    Value<int>? id,
    Value<int>? goalId,
    Value<LocalDate>? date,
    Value<int>? plannedSeconds,
    Value<int>? accumulatedSeconds,
    Value<String>? state,
    Value<DateTime>? startedAt,
    Value<DateTime?>? lastResumedAt,
    Value<DateTime?>? pausedAt,
    Value<DateTime?>? endedAt,
  }) {
    return FocusSessionsCompanion(
      id: id ?? this.id,
      goalId: goalId ?? this.goalId,
      date: date ?? this.date,
      plannedSeconds: plannedSeconds ?? this.plannedSeconds,
      accumulatedSeconds: accumulatedSeconds ?? this.accumulatedSeconds,
      state: state ?? this.state,
      startedAt: startedAt ?? this.startedAt,
      lastResumedAt: lastResumedAt ?? this.lastResumedAt,
      pausedAt: pausedAt ?? this.pausedAt,
      endedAt: endedAt ?? this.endedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (goalId.present) {
      map['goal_id'] = Variable<int>(goalId.value);
    }
    if (date.present) {
      map['date'] = Variable<String>(
        $FocusSessionsTable.$converterdate.toSql(date.value),
      );
    }
    if (plannedSeconds.present) {
      map['planned_seconds'] = Variable<int>(plannedSeconds.value);
    }
    if (accumulatedSeconds.present) {
      map['accumulated_seconds'] = Variable<int>(accumulatedSeconds.value);
    }
    if (state.present) {
      map['state'] = Variable<String>(state.value);
    }
    if (startedAt.present) {
      map['started_at'] = Variable<DateTime>(startedAt.value);
    }
    if (lastResumedAt.present) {
      map['last_resumed_at'] = Variable<DateTime>(lastResumedAt.value);
    }
    if (pausedAt.present) {
      map['paused_at'] = Variable<DateTime>(pausedAt.value);
    }
    if (endedAt.present) {
      map['ended_at'] = Variable<DateTime>(endedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FocusSessionsCompanion(')
          ..write('id: $id, ')
          ..write('goalId: $goalId, ')
          ..write('date: $date, ')
          ..write('plannedSeconds: $plannedSeconds, ')
          ..write('accumulatedSeconds: $accumulatedSeconds, ')
          ..write('state: $state, ')
          ..write('startedAt: $startedAt, ')
          ..write('lastResumedAt: $lastResumedAt, ')
          ..write('pausedAt: $pausedAt, ')
          ..write('endedAt: $endedAt')
          ..write(')'))
        .toString();
  }
}

class $ReminderMutesTable extends ReminderMutes
    with TableInfo<$ReminderMutesTable, ReminderMuteRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ReminderMutesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _goalIdMeta = const VerificationMeta('goalId');
  @override
  late final GeneratedColumn<int> goalId = GeneratedColumn<int>(
    'goal_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES goals (id) ON DELETE CASCADE',
    ),
  );
  @override
  late final GeneratedColumnWithTypeConverter<LocalDate, String> date =
      GeneratedColumn<String>(
        'date',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<LocalDate>($ReminderMutesTable.$converterdate);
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
  @override
  List<GeneratedColumn> get $columns => [goalId, date, createdAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'reminder_mutes';
  @override
  VerificationContext validateIntegrity(
    Insertable<ReminderMuteRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('goal_id')) {
      context.handle(
        _goalIdMeta,
        goalId.isAcceptableOrUnknown(data['goal_id']!, _goalIdMeta),
      );
    } else if (isInserting) {
      context.missing(_goalIdMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {goalId, date};
  @override
  ReminderMuteRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ReminderMuteRow(
      goalId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}goal_id'],
      )!,
      date: $ReminderMutesTable.$converterdate.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}date'],
        )!,
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $ReminderMutesTable createAlias(String alias) {
    return $ReminderMutesTable(attachedDatabase, alias);
  }

  static TypeConverter<LocalDate, String> $converterdate =
      const LocalDateConverter();
}

class ReminderMuteRow extends DataClass implements Insertable<ReminderMuteRow> {
  final int goalId;

  /// The local day the mute applies to.
  final LocalDate date;
  final DateTime createdAt;
  const ReminderMuteRow({
    required this.goalId,
    required this.date,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['goal_id'] = Variable<int>(goalId);
    {
      map['date'] = Variable<String>(
        $ReminderMutesTable.$converterdate.toSql(date),
      );
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  ReminderMutesCompanion toCompanion(bool nullToAbsent) {
    return ReminderMutesCompanion(
      goalId: Value(goalId),
      date: Value(date),
      createdAt: Value(createdAt),
    );
  }

  factory ReminderMuteRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ReminderMuteRow(
      goalId: serializer.fromJson<int>(json['goalId']),
      date: serializer.fromJson<LocalDate>(json['date']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'goalId': serializer.toJson<int>(goalId),
      'date': serializer.toJson<LocalDate>(date),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  ReminderMuteRow copyWith({
    int? goalId,
    LocalDate? date,
    DateTime? createdAt,
  }) => ReminderMuteRow(
    goalId: goalId ?? this.goalId,
    date: date ?? this.date,
    createdAt: createdAt ?? this.createdAt,
  );
  ReminderMuteRow copyWithCompanion(ReminderMutesCompanion data) {
    return ReminderMuteRow(
      goalId: data.goalId.present ? data.goalId.value : this.goalId,
      date: data.date.present ? data.date.value : this.date,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ReminderMuteRow(')
          ..write('goalId: $goalId, ')
          ..write('date: $date, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(goalId, date, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ReminderMuteRow &&
          other.goalId == this.goalId &&
          other.date == this.date &&
          other.createdAt == this.createdAt);
}

class ReminderMutesCompanion extends UpdateCompanion<ReminderMuteRow> {
  final Value<int> goalId;
  final Value<LocalDate> date;
  final Value<DateTime> createdAt;
  final Value<int> rowid;
  const ReminderMutesCompanion({
    this.goalId = const Value.absent(),
    this.date = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ReminderMutesCompanion.insert({
    required int goalId,
    required LocalDate date,
    required DateTime createdAt,
    this.rowid = const Value.absent(),
  }) : goalId = Value(goalId),
       date = Value(date),
       createdAt = Value(createdAt);
  static Insertable<ReminderMuteRow> custom({
    Expression<int>? goalId,
    Expression<String>? date,
    Expression<DateTime>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (goalId != null) 'goal_id': goalId,
      if (date != null) 'date': date,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ReminderMutesCompanion copyWith({
    Value<int>? goalId,
    Value<LocalDate>? date,
    Value<DateTime>? createdAt,
    Value<int>? rowid,
  }) {
    return ReminderMutesCompanion(
      goalId: goalId ?? this.goalId,
      date: date ?? this.date,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (goalId.present) {
      map['goal_id'] = Variable<int>(goalId.value);
    }
    if (date.present) {
      map['date'] = Variable<String>(
        $ReminderMutesTable.$converterdate.toSql(date.value),
      );
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ReminderMutesCompanion(')
          ..write('goalId: $goalId, ')
          ..write('date: $date, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ReminderStateTable extends ReminderState
    with TableInfo<$ReminderStateTable, ReminderStateRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ReminderStateTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    check: () => id.equals(1),
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _masterEnabledMeta = const VerificationMeta(
    'masterEnabled',
  );
  @override
  late final GeneratedColumn<bool> masterEnabled = GeneratedColumn<bool>(
    'master_enabled',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("master_enabled" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _quietStartMeta = const VerificationMeta(
    'quietStart',
  );
  @override
  late final GeneratedColumn<int> quietStart = GeneratedColumn<int>(
    'quiet_start',
    aliasedName,
    false,
    check: () => ComparableExpr(quietStart).isBetweenValues(0, 1439),
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(22 * 60 + 30),
  );
  static const VerificationMeta _quietEndMeta = const VerificationMeta(
    'quietEnd',
  );
  @override
  late final GeneratedColumn<int> quietEnd = GeneratedColumn<int>(
    'quiet_end',
    aliasedName,
    false,
    check: () => ComparableExpr(quietEnd).isBetweenValues(0, 1439),
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(7 * 60),
  );
  static const VerificationMeta _snoozedUntilMeta = const VerificationMeta(
    'snoozedUntil',
  );
  @override
  late final GeneratedColumn<DateTime> snoozedUntil = GeneratedColumn<DateTime>(
    'snoozed_until',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _localeTagMeta = const VerificationMeta(
    'localeTag',
  );
  @override
  late final GeneratedColumn<String> localeTag = GeneratedColumn<String>(
    'locale_tag',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _fastIntervalsMeta = const VerificationMeta(
    'fastIntervals',
  );
  @override
  late final GeneratedColumn<bool> fastIntervals = GeneratedColumn<bool>(
    'fast_intervals',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("fast_intervals" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _lastPlannedAtMeta = const VerificationMeta(
    'lastPlannedAt',
  );
  @override
  late final GeneratedColumn<DateTime> lastPlannedAt =
      GeneratedColumn<DateTime>(
        'last_planned_at',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _lastActionMeta = const VerificationMeta(
    'lastAction',
  );
  @override
  late final GeneratedColumn<String> lastAction = GeneratedColumn<String>(
    'last_action',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _lastActionAtMeta = const VerificationMeta(
    'lastActionAt',
  );
  @override
  late final GeneratedColumn<DateTime> lastActionAt = GeneratedColumn<DateTime>(
    'last_action_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    masterEnabled,
    quietStart,
    quietEnd,
    snoozedUntil,
    localeTag,
    fastIntervals,
    lastPlannedAt,
    lastAction,
    lastActionAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'reminder_state';
  @override
  VerificationContext validateIntegrity(
    Insertable<ReminderStateRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('master_enabled')) {
      context.handle(
        _masterEnabledMeta,
        masterEnabled.isAcceptableOrUnknown(
          data['master_enabled']!,
          _masterEnabledMeta,
        ),
      );
    }
    if (data.containsKey('quiet_start')) {
      context.handle(
        _quietStartMeta,
        quietStart.isAcceptableOrUnknown(data['quiet_start']!, _quietStartMeta),
      );
    }
    if (data.containsKey('quiet_end')) {
      context.handle(
        _quietEndMeta,
        quietEnd.isAcceptableOrUnknown(data['quiet_end']!, _quietEndMeta),
      );
    }
    if (data.containsKey('snoozed_until')) {
      context.handle(
        _snoozedUntilMeta,
        snoozedUntil.isAcceptableOrUnknown(
          data['snoozed_until']!,
          _snoozedUntilMeta,
        ),
      );
    }
    if (data.containsKey('locale_tag')) {
      context.handle(
        _localeTagMeta,
        localeTag.isAcceptableOrUnknown(data['locale_tag']!, _localeTagMeta),
      );
    }
    if (data.containsKey('fast_intervals')) {
      context.handle(
        _fastIntervalsMeta,
        fastIntervals.isAcceptableOrUnknown(
          data['fast_intervals']!,
          _fastIntervalsMeta,
        ),
      );
    }
    if (data.containsKey('last_planned_at')) {
      context.handle(
        _lastPlannedAtMeta,
        lastPlannedAt.isAcceptableOrUnknown(
          data['last_planned_at']!,
          _lastPlannedAtMeta,
        ),
      );
    }
    if (data.containsKey('last_action')) {
      context.handle(
        _lastActionMeta,
        lastAction.isAcceptableOrUnknown(data['last_action']!, _lastActionMeta),
      );
    }
    if (data.containsKey('last_action_at')) {
      context.handle(
        _lastActionAtMeta,
        lastActionAt.isAcceptableOrUnknown(
          data['last_action_at']!,
          _lastActionAtMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ReminderStateRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ReminderStateRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      masterEnabled: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}master_enabled'],
      )!,
      quietStart: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}quiet_start'],
      )!,
      quietEnd: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}quiet_end'],
      )!,
      snoozedUntil: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}snoozed_until'],
      ),
      localeTag: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}locale_tag'],
      ),
      fastIntervals: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}fast_intervals'],
      )!,
      lastPlannedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}last_planned_at'],
      ),
      lastAction: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}last_action'],
      ),
      lastActionAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}last_action_at'],
      ),
    );
  }

  @override
  $ReminderStateTable createAlias(String alias) {
    return $ReminderStateTable(attachedDatabase, alias);
  }
}

class ReminderStateRow extends DataClass
    implements Insertable<ReminderStateRow> {
  final int id;
  final bool masterEnabled;

  /// Quiet hours, in minutes after local midnight. May cross midnight.
  final int quietStart;
  final int quietEnd;

  /// The whole stream is silent until this instant.
  final DateTime? snoozedUntil;

  /// The app language, for text rendered in the background isolate.
  final String? localeTag;

  /// Debug builds only: minutes instead of hours, for phone testing.
  final bool fastIntervals;
  final DateTime? lastPlannedAt;
  final String? lastAction;
  final DateTime? lastActionAt;
  const ReminderStateRow({
    required this.id,
    required this.masterEnabled,
    required this.quietStart,
    required this.quietEnd,
    this.snoozedUntil,
    this.localeTag,
    required this.fastIntervals,
    this.lastPlannedAt,
    this.lastAction,
    this.lastActionAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['master_enabled'] = Variable<bool>(masterEnabled);
    map['quiet_start'] = Variable<int>(quietStart);
    map['quiet_end'] = Variable<int>(quietEnd);
    if (!nullToAbsent || snoozedUntil != null) {
      map['snoozed_until'] = Variable<DateTime>(snoozedUntil);
    }
    if (!nullToAbsent || localeTag != null) {
      map['locale_tag'] = Variable<String>(localeTag);
    }
    map['fast_intervals'] = Variable<bool>(fastIntervals);
    if (!nullToAbsent || lastPlannedAt != null) {
      map['last_planned_at'] = Variable<DateTime>(lastPlannedAt);
    }
    if (!nullToAbsent || lastAction != null) {
      map['last_action'] = Variable<String>(lastAction);
    }
    if (!nullToAbsent || lastActionAt != null) {
      map['last_action_at'] = Variable<DateTime>(lastActionAt);
    }
    return map;
  }

  ReminderStateCompanion toCompanion(bool nullToAbsent) {
    return ReminderStateCompanion(
      id: Value(id),
      masterEnabled: Value(masterEnabled),
      quietStart: Value(quietStart),
      quietEnd: Value(quietEnd),
      snoozedUntil: snoozedUntil == null && nullToAbsent
          ? const Value.absent()
          : Value(snoozedUntil),
      localeTag: localeTag == null && nullToAbsent
          ? const Value.absent()
          : Value(localeTag),
      fastIntervals: Value(fastIntervals),
      lastPlannedAt: lastPlannedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(lastPlannedAt),
      lastAction: lastAction == null && nullToAbsent
          ? const Value.absent()
          : Value(lastAction),
      lastActionAt: lastActionAt == null && nullToAbsent
          ? const Value.absent()
          : Value(lastActionAt),
    );
  }

  factory ReminderStateRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ReminderStateRow(
      id: serializer.fromJson<int>(json['id']),
      masterEnabled: serializer.fromJson<bool>(json['masterEnabled']),
      quietStart: serializer.fromJson<int>(json['quietStart']),
      quietEnd: serializer.fromJson<int>(json['quietEnd']),
      snoozedUntil: serializer.fromJson<DateTime?>(json['snoozedUntil']),
      localeTag: serializer.fromJson<String?>(json['localeTag']),
      fastIntervals: serializer.fromJson<bool>(json['fastIntervals']),
      lastPlannedAt: serializer.fromJson<DateTime?>(json['lastPlannedAt']),
      lastAction: serializer.fromJson<String?>(json['lastAction']),
      lastActionAt: serializer.fromJson<DateTime?>(json['lastActionAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'masterEnabled': serializer.toJson<bool>(masterEnabled),
      'quietStart': serializer.toJson<int>(quietStart),
      'quietEnd': serializer.toJson<int>(quietEnd),
      'snoozedUntil': serializer.toJson<DateTime?>(snoozedUntil),
      'localeTag': serializer.toJson<String?>(localeTag),
      'fastIntervals': serializer.toJson<bool>(fastIntervals),
      'lastPlannedAt': serializer.toJson<DateTime?>(lastPlannedAt),
      'lastAction': serializer.toJson<String?>(lastAction),
      'lastActionAt': serializer.toJson<DateTime?>(lastActionAt),
    };
  }

  ReminderStateRow copyWith({
    int? id,
    bool? masterEnabled,
    int? quietStart,
    int? quietEnd,
    Value<DateTime?> snoozedUntil = const Value.absent(),
    Value<String?> localeTag = const Value.absent(),
    bool? fastIntervals,
    Value<DateTime?> lastPlannedAt = const Value.absent(),
    Value<String?> lastAction = const Value.absent(),
    Value<DateTime?> lastActionAt = const Value.absent(),
  }) => ReminderStateRow(
    id: id ?? this.id,
    masterEnabled: masterEnabled ?? this.masterEnabled,
    quietStart: quietStart ?? this.quietStart,
    quietEnd: quietEnd ?? this.quietEnd,
    snoozedUntil: snoozedUntil.present ? snoozedUntil.value : this.snoozedUntil,
    localeTag: localeTag.present ? localeTag.value : this.localeTag,
    fastIntervals: fastIntervals ?? this.fastIntervals,
    lastPlannedAt: lastPlannedAt.present
        ? lastPlannedAt.value
        : this.lastPlannedAt,
    lastAction: lastAction.present ? lastAction.value : this.lastAction,
    lastActionAt: lastActionAt.present ? lastActionAt.value : this.lastActionAt,
  );
  ReminderStateRow copyWithCompanion(ReminderStateCompanion data) {
    return ReminderStateRow(
      id: data.id.present ? data.id.value : this.id,
      masterEnabled: data.masterEnabled.present
          ? data.masterEnabled.value
          : this.masterEnabled,
      quietStart: data.quietStart.present
          ? data.quietStart.value
          : this.quietStart,
      quietEnd: data.quietEnd.present ? data.quietEnd.value : this.quietEnd,
      snoozedUntil: data.snoozedUntil.present
          ? data.snoozedUntil.value
          : this.snoozedUntil,
      localeTag: data.localeTag.present ? data.localeTag.value : this.localeTag,
      fastIntervals: data.fastIntervals.present
          ? data.fastIntervals.value
          : this.fastIntervals,
      lastPlannedAt: data.lastPlannedAt.present
          ? data.lastPlannedAt.value
          : this.lastPlannedAt,
      lastAction: data.lastAction.present
          ? data.lastAction.value
          : this.lastAction,
      lastActionAt: data.lastActionAt.present
          ? data.lastActionAt.value
          : this.lastActionAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ReminderStateRow(')
          ..write('id: $id, ')
          ..write('masterEnabled: $masterEnabled, ')
          ..write('quietStart: $quietStart, ')
          ..write('quietEnd: $quietEnd, ')
          ..write('snoozedUntil: $snoozedUntil, ')
          ..write('localeTag: $localeTag, ')
          ..write('fastIntervals: $fastIntervals, ')
          ..write('lastPlannedAt: $lastPlannedAt, ')
          ..write('lastAction: $lastAction, ')
          ..write('lastActionAt: $lastActionAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    masterEnabled,
    quietStart,
    quietEnd,
    snoozedUntil,
    localeTag,
    fastIntervals,
    lastPlannedAt,
    lastAction,
    lastActionAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ReminderStateRow &&
          other.id == this.id &&
          other.masterEnabled == this.masterEnabled &&
          other.quietStart == this.quietStart &&
          other.quietEnd == this.quietEnd &&
          other.snoozedUntil == this.snoozedUntil &&
          other.localeTag == this.localeTag &&
          other.fastIntervals == this.fastIntervals &&
          other.lastPlannedAt == this.lastPlannedAt &&
          other.lastAction == this.lastAction &&
          other.lastActionAt == this.lastActionAt);
}

class ReminderStateCompanion extends UpdateCompanion<ReminderStateRow> {
  final Value<int> id;
  final Value<bool> masterEnabled;
  final Value<int> quietStart;
  final Value<int> quietEnd;
  final Value<DateTime?> snoozedUntil;
  final Value<String?> localeTag;
  final Value<bool> fastIntervals;
  final Value<DateTime?> lastPlannedAt;
  final Value<String?> lastAction;
  final Value<DateTime?> lastActionAt;
  const ReminderStateCompanion({
    this.id = const Value.absent(),
    this.masterEnabled = const Value.absent(),
    this.quietStart = const Value.absent(),
    this.quietEnd = const Value.absent(),
    this.snoozedUntil = const Value.absent(),
    this.localeTag = const Value.absent(),
    this.fastIntervals = const Value.absent(),
    this.lastPlannedAt = const Value.absent(),
    this.lastAction = const Value.absent(),
    this.lastActionAt = const Value.absent(),
  });
  ReminderStateCompanion.insert({
    this.id = const Value.absent(),
    this.masterEnabled = const Value.absent(),
    this.quietStart = const Value.absent(),
    this.quietEnd = const Value.absent(),
    this.snoozedUntil = const Value.absent(),
    this.localeTag = const Value.absent(),
    this.fastIntervals = const Value.absent(),
    this.lastPlannedAt = const Value.absent(),
    this.lastAction = const Value.absent(),
    this.lastActionAt = const Value.absent(),
  });
  static Insertable<ReminderStateRow> custom({
    Expression<int>? id,
    Expression<bool>? masterEnabled,
    Expression<int>? quietStart,
    Expression<int>? quietEnd,
    Expression<DateTime>? snoozedUntil,
    Expression<String>? localeTag,
    Expression<bool>? fastIntervals,
    Expression<DateTime>? lastPlannedAt,
    Expression<String>? lastAction,
    Expression<DateTime>? lastActionAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (masterEnabled != null) 'master_enabled': masterEnabled,
      if (quietStart != null) 'quiet_start': quietStart,
      if (quietEnd != null) 'quiet_end': quietEnd,
      if (snoozedUntil != null) 'snoozed_until': snoozedUntil,
      if (localeTag != null) 'locale_tag': localeTag,
      if (fastIntervals != null) 'fast_intervals': fastIntervals,
      if (lastPlannedAt != null) 'last_planned_at': lastPlannedAt,
      if (lastAction != null) 'last_action': lastAction,
      if (lastActionAt != null) 'last_action_at': lastActionAt,
    });
  }

  ReminderStateCompanion copyWith({
    Value<int>? id,
    Value<bool>? masterEnabled,
    Value<int>? quietStart,
    Value<int>? quietEnd,
    Value<DateTime?>? snoozedUntil,
    Value<String?>? localeTag,
    Value<bool>? fastIntervals,
    Value<DateTime?>? lastPlannedAt,
    Value<String?>? lastAction,
    Value<DateTime?>? lastActionAt,
  }) {
    return ReminderStateCompanion(
      id: id ?? this.id,
      masterEnabled: masterEnabled ?? this.masterEnabled,
      quietStart: quietStart ?? this.quietStart,
      quietEnd: quietEnd ?? this.quietEnd,
      snoozedUntil: snoozedUntil ?? this.snoozedUntil,
      localeTag: localeTag ?? this.localeTag,
      fastIntervals: fastIntervals ?? this.fastIntervals,
      lastPlannedAt: lastPlannedAt ?? this.lastPlannedAt,
      lastAction: lastAction ?? this.lastAction,
      lastActionAt: lastActionAt ?? this.lastActionAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (masterEnabled.present) {
      map['master_enabled'] = Variable<bool>(masterEnabled.value);
    }
    if (quietStart.present) {
      map['quiet_start'] = Variable<int>(quietStart.value);
    }
    if (quietEnd.present) {
      map['quiet_end'] = Variable<int>(quietEnd.value);
    }
    if (snoozedUntil.present) {
      map['snoozed_until'] = Variable<DateTime>(snoozedUntil.value);
    }
    if (localeTag.present) {
      map['locale_tag'] = Variable<String>(localeTag.value);
    }
    if (fastIntervals.present) {
      map['fast_intervals'] = Variable<bool>(fastIntervals.value);
    }
    if (lastPlannedAt.present) {
      map['last_planned_at'] = Variable<DateTime>(lastPlannedAt.value);
    }
    if (lastAction.present) {
      map['last_action'] = Variable<String>(lastAction.value);
    }
    if (lastActionAt.present) {
      map['last_action_at'] = Variable<DateTime>(lastActionAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ReminderStateCompanion(')
          ..write('id: $id, ')
          ..write('masterEnabled: $masterEnabled, ')
          ..write('quietStart: $quietStart, ')
          ..write('quietEnd: $quietEnd, ')
          ..write('snoozedUntil: $snoozedUntil, ')
          ..write('localeTag: $localeTag, ')
          ..write('fastIntervals: $fastIntervals, ')
          ..write('lastPlannedAt: $lastPlannedAt, ')
          ..write('lastAction: $lastAction, ')
          ..write('lastActionAt: $lastActionAt')
          ..write(')'))
        .toString();
  }
}

class $ReminderLogTable extends ReminderLog
    with TableInfo<$ReminderLogTable, ReminderLogRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ReminderLogTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _notificationIdMeta = const VerificationMeta(
    'notificationId',
  );
  @override
  late final GeneratedColumn<int> notificationId = GeneratedColumn<int>(
    'notification_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _firesAtMeta = const VerificationMeta(
    'firesAt',
  );
  @override
  late final GeneratedColumn<DateTime> firesAt = GeneratedColumn<DateTime>(
    'fires_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _kindMeta = const VerificationMeta('kind');
  @override
  late final GeneratedColumn<String> kind = GeneratedColumn<String>(
    'kind',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _leadGoalIdMeta = const VerificationMeta(
    'leadGoalId',
  );
  @override
  late final GeneratedColumn<int> leadGoalId = GeneratedColumn<int>(
    'lead_goal_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _lineIdMeta = const VerificationMeta('lineId');
  @override
  late final GeneratedColumn<String> lineId = GeneratedColumn<String>(
    'line_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _appliedAtMeta = const VerificationMeta(
    'appliedAt',
  );
  @override
  late final GeneratedColumn<DateTime> appliedAt = GeneratedColumn<DateTime>(
    'applied_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    notificationId,
    firesAt,
    kind,
    leadGoalId,
    lineId,
    appliedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'reminder_log';
  @override
  VerificationContext validateIntegrity(
    Insertable<ReminderLogRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('notification_id')) {
      context.handle(
        _notificationIdMeta,
        notificationId.isAcceptableOrUnknown(
          data['notification_id']!,
          _notificationIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_notificationIdMeta);
    }
    if (data.containsKey('fires_at')) {
      context.handle(
        _firesAtMeta,
        firesAt.isAcceptableOrUnknown(data['fires_at']!, _firesAtMeta),
      );
    } else if (isInserting) {
      context.missing(_firesAtMeta);
    }
    if (data.containsKey('kind')) {
      context.handle(
        _kindMeta,
        kind.isAcceptableOrUnknown(data['kind']!, _kindMeta),
      );
    } else if (isInserting) {
      context.missing(_kindMeta);
    }
    if (data.containsKey('lead_goal_id')) {
      context.handle(
        _leadGoalIdMeta,
        leadGoalId.isAcceptableOrUnknown(
          data['lead_goal_id']!,
          _leadGoalIdMeta,
        ),
      );
    }
    if (data.containsKey('line_id')) {
      context.handle(
        _lineIdMeta,
        lineId.isAcceptableOrUnknown(data['line_id']!, _lineIdMeta),
      );
    } else if (isInserting) {
      context.missing(_lineIdMeta);
    }
    if (data.containsKey('applied_at')) {
      context.handle(
        _appliedAtMeta,
        appliedAt.isAcceptableOrUnknown(data['applied_at']!, _appliedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_appliedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ReminderLogRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ReminderLogRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      notificationId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}notification_id'],
      )!,
      firesAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}fires_at'],
      )!,
      kind: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}kind'],
      )!,
      leadGoalId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}lead_goal_id'],
      ),
      lineId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}line_id'],
      )!,
      appliedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}applied_at'],
      )!,
    );
  }

  @override
  $ReminderLogTable createAlias(String alias) {
    return $ReminderLogTable(attachedDatabase, alias);
  }
}

class ReminderLogRow extends DataClass implements Insertable<ReminderLogRow> {
  final int id;
  final int notificationId;
  final DateTime firesAt;
  final String kind;
  final int? leadGoalId;
  final String lineId;
  final DateTime appliedAt;
  const ReminderLogRow({
    required this.id,
    required this.notificationId,
    required this.firesAt,
    required this.kind,
    this.leadGoalId,
    required this.lineId,
    required this.appliedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['notification_id'] = Variable<int>(notificationId);
    map['fires_at'] = Variable<DateTime>(firesAt);
    map['kind'] = Variable<String>(kind);
    if (!nullToAbsent || leadGoalId != null) {
      map['lead_goal_id'] = Variable<int>(leadGoalId);
    }
    map['line_id'] = Variable<String>(lineId);
    map['applied_at'] = Variable<DateTime>(appliedAt);
    return map;
  }

  ReminderLogCompanion toCompanion(bool nullToAbsent) {
    return ReminderLogCompanion(
      id: Value(id),
      notificationId: Value(notificationId),
      firesAt: Value(firesAt),
      kind: Value(kind),
      leadGoalId: leadGoalId == null && nullToAbsent
          ? const Value.absent()
          : Value(leadGoalId),
      lineId: Value(lineId),
      appliedAt: Value(appliedAt),
    );
  }

  factory ReminderLogRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ReminderLogRow(
      id: serializer.fromJson<int>(json['id']),
      notificationId: serializer.fromJson<int>(json['notificationId']),
      firesAt: serializer.fromJson<DateTime>(json['firesAt']),
      kind: serializer.fromJson<String>(json['kind']),
      leadGoalId: serializer.fromJson<int?>(json['leadGoalId']),
      lineId: serializer.fromJson<String>(json['lineId']),
      appliedAt: serializer.fromJson<DateTime>(json['appliedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'notificationId': serializer.toJson<int>(notificationId),
      'firesAt': serializer.toJson<DateTime>(firesAt),
      'kind': serializer.toJson<String>(kind),
      'leadGoalId': serializer.toJson<int?>(leadGoalId),
      'lineId': serializer.toJson<String>(lineId),
      'appliedAt': serializer.toJson<DateTime>(appliedAt),
    };
  }

  ReminderLogRow copyWith({
    int? id,
    int? notificationId,
    DateTime? firesAt,
    String? kind,
    Value<int?> leadGoalId = const Value.absent(),
    String? lineId,
    DateTime? appliedAt,
  }) => ReminderLogRow(
    id: id ?? this.id,
    notificationId: notificationId ?? this.notificationId,
    firesAt: firesAt ?? this.firesAt,
    kind: kind ?? this.kind,
    leadGoalId: leadGoalId.present ? leadGoalId.value : this.leadGoalId,
    lineId: lineId ?? this.lineId,
    appliedAt: appliedAt ?? this.appliedAt,
  );
  ReminderLogRow copyWithCompanion(ReminderLogCompanion data) {
    return ReminderLogRow(
      id: data.id.present ? data.id.value : this.id,
      notificationId: data.notificationId.present
          ? data.notificationId.value
          : this.notificationId,
      firesAt: data.firesAt.present ? data.firesAt.value : this.firesAt,
      kind: data.kind.present ? data.kind.value : this.kind,
      leadGoalId: data.leadGoalId.present
          ? data.leadGoalId.value
          : this.leadGoalId,
      lineId: data.lineId.present ? data.lineId.value : this.lineId,
      appliedAt: data.appliedAt.present ? data.appliedAt.value : this.appliedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ReminderLogRow(')
          ..write('id: $id, ')
          ..write('notificationId: $notificationId, ')
          ..write('firesAt: $firesAt, ')
          ..write('kind: $kind, ')
          ..write('leadGoalId: $leadGoalId, ')
          ..write('lineId: $lineId, ')
          ..write('appliedAt: $appliedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    notificationId,
    firesAt,
    kind,
    leadGoalId,
    lineId,
    appliedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ReminderLogRow &&
          other.id == this.id &&
          other.notificationId == this.notificationId &&
          other.firesAt == this.firesAt &&
          other.kind == this.kind &&
          other.leadGoalId == this.leadGoalId &&
          other.lineId == this.lineId &&
          other.appliedAt == this.appliedAt);
}

class ReminderLogCompanion extends UpdateCompanion<ReminderLogRow> {
  final Value<int> id;
  final Value<int> notificationId;
  final Value<DateTime> firesAt;
  final Value<String> kind;
  final Value<int?> leadGoalId;
  final Value<String> lineId;
  final Value<DateTime> appliedAt;
  const ReminderLogCompanion({
    this.id = const Value.absent(),
    this.notificationId = const Value.absent(),
    this.firesAt = const Value.absent(),
    this.kind = const Value.absent(),
    this.leadGoalId = const Value.absent(),
    this.lineId = const Value.absent(),
    this.appliedAt = const Value.absent(),
  });
  ReminderLogCompanion.insert({
    this.id = const Value.absent(),
    required int notificationId,
    required DateTime firesAt,
    required String kind,
    this.leadGoalId = const Value.absent(),
    required String lineId,
    required DateTime appliedAt,
  }) : notificationId = Value(notificationId),
       firesAt = Value(firesAt),
       kind = Value(kind),
       lineId = Value(lineId),
       appliedAt = Value(appliedAt);
  static Insertable<ReminderLogRow> custom({
    Expression<int>? id,
    Expression<int>? notificationId,
    Expression<DateTime>? firesAt,
    Expression<String>? kind,
    Expression<int>? leadGoalId,
    Expression<String>? lineId,
    Expression<DateTime>? appliedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (notificationId != null) 'notification_id': notificationId,
      if (firesAt != null) 'fires_at': firesAt,
      if (kind != null) 'kind': kind,
      if (leadGoalId != null) 'lead_goal_id': leadGoalId,
      if (lineId != null) 'line_id': lineId,
      if (appliedAt != null) 'applied_at': appliedAt,
    });
  }

  ReminderLogCompanion copyWith({
    Value<int>? id,
    Value<int>? notificationId,
    Value<DateTime>? firesAt,
    Value<String>? kind,
    Value<int?>? leadGoalId,
    Value<String>? lineId,
    Value<DateTime>? appliedAt,
  }) {
    return ReminderLogCompanion(
      id: id ?? this.id,
      notificationId: notificationId ?? this.notificationId,
      firesAt: firesAt ?? this.firesAt,
      kind: kind ?? this.kind,
      leadGoalId: leadGoalId ?? this.leadGoalId,
      lineId: lineId ?? this.lineId,
      appliedAt: appliedAt ?? this.appliedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (notificationId.present) {
      map['notification_id'] = Variable<int>(notificationId.value);
    }
    if (firesAt.present) {
      map['fires_at'] = Variable<DateTime>(firesAt.value);
    }
    if (kind.present) {
      map['kind'] = Variable<String>(kind.value);
    }
    if (leadGoalId.present) {
      map['lead_goal_id'] = Variable<int>(leadGoalId.value);
    }
    if (lineId.present) {
      map['line_id'] = Variable<String>(lineId.value);
    }
    if (appliedAt.present) {
      map['applied_at'] = Variable<DateTime>(appliedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ReminderLogCompanion(')
          ..write('id: $id, ')
          ..write('notificationId: $notificationId, ')
          ..write('firesAt: $firesAt, ')
          ..write('kind: $kind, ')
          ..write('leadGoalId: $leadGoalId, ')
          ..write('lineId: $lineId, ')
          ..write('appliedAt: $appliedAt')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $GoalsTable goals = $GoalsTable(this);
  late final $DailyLogsTable dailyLogs = $DailyLogsTable(this);
  late final $FocusSessionsTable focusSessions = $FocusSessionsTable(this);
  late final $ReminderMutesTable reminderMutes = $ReminderMutesTable(this);
  late final $ReminderStateTable reminderState = $ReminderStateTable(this);
  late final $ReminderLogTable reminderLog = $ReminderLogTable(this);
  late final Index dailyLogsDate = Index(
    'daily_logs_date',
    'CREATE INDEX daily_logs_date ON daily_logs (date)',
  );
  late final Index focusSessionsGoalDate = Index(
    'focus_sessions_goal_date',
    'CREATE INDEX focus_sessions_goal_date ON focus_sessions (goal_id, date)',
  );
  late final Index focusSessionsOneActive = Index(
    'focus_sessions_one_active',
    'CREATE UNIQUE INDEX focus_sessions_one_active ON focus_sessions ((state IN (\'running\', \'paused\'))) WHERE state IN (\'running\', \'paused\')',
  );
  late final Index reminderLogFiresAt = Index(
    'reminder_log_fires_at',
    'CREATE INDEX reminder_log_fires_at ON reminder_log (fires_at)',
  );
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    goals,
    dailyLogs,
    focusSessions,
    reminderMutes,
    reminderState,
    reminderLog,
    dailyLogsDate,
    focusSessionsGoalDate,
    focusSessionsOneActive,
    reminderLogFiresAt,
  ];
  @override
  StreamQueryUpdateRules get streamUpdateRules => const StreamQueryUpdateRules([
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'goals',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('reminder_mutes', kind: UpdateKind.delete)],
    ),
  ]);
  @override
  DriftDatabaseOptions get options =>
      const DriftDatabaseOptions(storeDateTimeAsText: true);
}

typedef $$GoalsTableCreateCompanionBuilder = GoalsCompanion Function({
  Value<int> id,
  required String title,
  required String iconKey,
  required String colorKey,
  required int targetMinutes,
  required int repeatDays,
  required LocalDate startDate,
  Value<LocalDate?> historyThrough,
  Value<bool> remindersEnabled,
  Value<int> reminderStartMinutes,
  Value<String> reminderIntensity,
  Value<DateTime?> archivedAt,
  Value<DateTime?> deletedAt,
  required DateTime createdAt,
  required DateTime updatedAt,
});
typedef $$GoalsTableUpdateCompanionBuilder = GoalsCompanion Function({
  Value<int> id,
  Value<String> title,
  Value<String> iconKey,
  Value<String> colorKey,
  Value<int> targetMinutes,
  Value<int> repeatDays,
  Value<LocalDate> startDate,
  Value<LocalDate?> historyThrough,
  Value<bool> remindersEnabled,
  Value<int> reminderStartMinutes,
  Value<String> reminderIntensity,
  Value<DateTime?> archivedAt,
  Value<DateTime?> deletedAt,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
});

final class $$GoalsTableReferences
    extends BaseReferences<_$AppDatabase, $GoalsTable, GoalRow> {
  $$GoalsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$DailyLogsTable, List<DailyLogRow>>
  _dailyLogsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.dailyLogs,
    aliasName: 'goals__id__daily_logs__goal_id',
  );

  $$DailyLogsTableProcessedTableManager get dailyLogsRefs {
    final manager = $$DailyLogsTableTableManager(
      $_db,
      $_db.dailyLogs,
    ).filter((f) => f.goalId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_dailyLogsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$FocusSessionsTable, List<FocusSessionRow>>
  _focusSessionsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.focusSessions,
    aliasName: 'goals__id__focus_sessions__goal_id',
  );

  $$FocusSessionsTableProcessedTableManager get focusSessionsRefs {
    final manager = $$FocusSessionsTableTableManager(
      $_db,
      $_db.focusSessions,
    ).filter((f) => f.goalId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_focusSessionsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$ReminderMutesTable, List<ReminderMuteRow>>
  _reminderMutesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.reminderMutes,
    aliasName: 'goals__id__reminder_mutes__goal_id',
  );

  $$ReminderMutesTableProcessedTableManager get reminderMutesRefs {
    final manager = $$ReminderMutesTableTableManager(
      $_db,
      $_db.reminderMutes,
    ).filter((f) => f.goalId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_reminderMutesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$GoalsTableFilterComposer extends Composer<_$AppDatabase, $GoalsTable> {
  $$GoalsTableFilterComposer({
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

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get iconKey => $composableBuilder(
    column: $table.iconKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get colorKey => $composableBuilder(
    column: $table.colorKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get targetMinutes => $composableBuilder(
    column: $table.targetMinutes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get repeatDays => $composableBuilder(
    column: $table.repeatDays,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<LocalDate, LocalDate, String> get startDate =>
      $composableBuilder(
        column: $table.startDate,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnWithTypeConverterFilters<LocalDate?, LocalDate, String>
  get historyThrough => $composableBuilder(
    column: $table.historyThrough,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<bool> get remindersEnabled => $composableBuilder(
    column: $table.remindersEnabled,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get reminderStartMinutes => $composableBuilder(
    column: $table.reminderStartMinutes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get reminderIntensity => $composableBuilder(
    column: $table.reminderIntensity,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get archivedAt => $composableBuilder(
    column: $table.archivedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> dailyLogsRefs(
    Expression<bool> Function($$DailyLogsTableFilterComposer f) f,
  ) {
    final $$DailyLogsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.dailyLogs,
      getReferencedColumn: (t) => t.goalId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DailyLogsTableFilterComposer(
            $db: $db,
            $table: $db.dailyLogs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> focusSessionsRefs(
    Expression<bool> Function($$FocusSessionsTableFilterComposer f) f,
  ) {
    final $$FocusSessionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.focusSessions,
      getReferencedColumn: (t) => t.goalId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FocusSessionsTableFilterComposer(
            $db: $db,
            $table: $db.focusSessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> reminderMutesRefs(
    Expression<bool> Function($$ReminderMutesTableFilterComposer f) f,
  ) {
    final $$ReminderMutesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.reminderMutes,
      getReferencedColumn: (t) => t.goalId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ReminderMutesTableFilterComposer(
            $db: $db,
            $table: $db.reminderMutes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$GoalsTableOrderingComposer
    extends Composer<_$AppDatabase, $GoalsTable> {
  $$GoalsTableOrderingComposer({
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

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get iconKey => $composableBuilder(
    column: $table.iconKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get colorKey => $composableBuilder(
    column: $table.colorKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get targetMinutes => $composableBuilder(
    column: $table.targetMinutes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get repeatDays => $composableBuilder(
    column: $table.repeatDays,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get startDate => $composableBuilder(
    column: $table.startDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get historyThrough => $composableBuilder(
    column: $table.historyThrough,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get remindersEnabled => $composableBuilder(
    column: $table.remindersEnabled,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get reminderStartMinutes => $composableBuilder(
    column: $table.reminderStartMinutes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get reminderIntensity => $composableBuilder(
    column: $table.reminderIntensity,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get archivedAt => $composableBuilder(
    column: $table.archivedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$GoalsTableAnnotationComposer
    extends Composer<_$AppDatabase, $GoalsTable> {
  $$GoalsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get iconKey =>
      $composableBuilder(column: $table.iconKey, builder: (column) => column);

  GeneratedColumn<String> get colorKey =>
      $composableBuilder(column: $table.colorKey, builder: (column) => column);

  GeneratedColumn<int> get targetMinutes => $composableBuilder(
    column: $table.targetMinutes,
    builder: (column) => column,
  );

  GeneratedColumn<int> get repeatDays => $composableBuilder(
    column: $table.repeatDays,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<LocalDate, String> get startDate =>
      $composableBuilder(column: $table.startDate, builder: (column) => column);

  GeneratedColumnWithTypeConverter<LocalDate?, String> get historyThrough =>
      $composableBuilder(
        column: $table.historyThrough,
        builder: (column) => column,
      );

  GeneratedColumn<bool> get remindersEnabled => $composableBuilder(
    column: $table.remindersEnabled,
    builder: (column) => column,
  );

  GeneratedColumn<int> get reminderStartMinutes => $composableBuilder(
    column: $table.reminderStartMinutes,
    builder: (column) => column,
  );

  GeneratedColumn<String> get reminderIntensity => $composableBuilder(
    column: $table.reminderIntensity,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get archivedAt => $composableBuilder(
    column: $table.archivedAt,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  Expression<T> dailyLogsRefs<T extends Object>(
    Expression<T> Function($$DailyLogsTableAnnotationComposer a) f,
  ) {
    final $$DailyLogsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.dailyLogs,
      getReferencedColumn: (t) => t.goalId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DailyLogsTableAnnotationComposer(
            $db: $db,
            $table: $db.dailyLogs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> focusSessionsRefs<T extends Object>(
    Expression<T> Function($$FocusSessionsTableAnnotationComposer a) f,
  ) {
    final $$FocusSessionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.focusSessions,
      getReferencedColumn: (t) => t.goalId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FocusSessionsTableAnnotationComposer(
            $db: $db,
            $table: $db.focusSessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> reminderMutesRefs<T extends Object>(
    Expression<T> Function($$ReminderMutesTableAnnotationComposer a) f,
  ) {
    final $$ReminderMutesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.reminderMutes,
      getReferencedColumn: (t) => t.goalId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ReminderMutesTableAnnotationComposer(
            $db: $db,
            $table: $db.reminderMutes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$GoalsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $GoalsTable,
          GoalRow,
          $$GoalsTableFilterComposer,
          $$GoalsTableOrderingComposer,
          $$GoalsTableAnnotationComposer,
          $$GoalsTableCreateCompanionBuilder,
          $$GoalsTableUpdateCompanionBuilder,
          (GoalRow, $$GoalsTableReferences),
          GoalRow,
          PrefetchHooks Function({
            bool dailyLogsRefs,
            bool focusSessionsRefs,
            bool reminderMutesRefs,
          })
        > {
  $$GoalsTableTableManager(_$AppDatabase db, $GoalsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$GoalsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$GoalsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$GoalsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String> iconKey = const Value.absent(),
                Value<String> colorKey = const Value.absent(),
                Value<int> targetMinutes = const Value.absent(),
                Value<int> repeatDays = const Value.absent(),
                Value<LocalDate> startDate = const Value.absent(),
                Value<LocalDate?> historyThrough = const Value.absent(),
                Value<bool> remindersEnabled = const Value.absent(),
                Value<int> reminderStartMinutes = const Value.absent(),
                Value<String> reminderIntensity = const Value.absent(),
                Value<DateTime?> archivedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => GoalsCompanion(
                id: id,
                title: title,
                iconKey: iconKey,
                colorKey: colorKey,
                targetMinutes: targetMinutes,
                repeatDays: repeatDays,
                startDate: startDate,
                historyThrough: historyThrough,
                remindersEnabled: remindersEnabled,
                reminderStartMinutes: reminderStartMinutes,
                reminderIntensity: reminderIntensity,
                archivedAt: archivedAt,
                deletedAt: deletedAt,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String title,
                required String iconKey,
                required String colorKey,
                required int targetMinutes,
                required int repeatDays,
                required LocalDate startDate,
                Value<LocalDate?> historyThrough = const Value.absent(),
                Value<bool> remindersEnabled = const Value.absent(),
                Value<int> reminderStartMinutes = const Value.absent(),
                Value<String> reminderIntensity = const Value.absent(),
                Value<DateTime?> archivedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
              }) => GoalsCompanion.insert(
                id: id,
                title: title,
                iconKey: iconKey,
                colorKey: colorKey,
                targetMinutes: targetMinutes,
                repeatDays: repeatDays,
                startDate: startDate,
                historyThrough: historyThrough,
                remindersEnabled: remindersEnabled,
                reminderStartMinutes: reminderStartMinutes,
                reminderIntensity: reminderIntensity,
                archivedAt: archivedAt,
                deletedAt: deletedAt,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$GoalsTable, GoalRow>(table),
                  $$GoalsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                dailyLogsRefs = false,
                focusSessionsRefs = false,
                reminderMutesRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (dailyLogsRefs) db.dailyLogs,
                    if (focusSessionsRefs) db.focusSessions,
                    if (reminderMutesRefs) db.reminderMutes,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (dailyLogsRefs)
                        await $_getPrefetchedDataByColumns<
                          GoalRow,
                          $GoalsTable,
                          DailyLogRow,
                          $DailyLogsTable
                        >(
                          currentTable: table,
                          referencedTable: $$GoalsTableReferences
                              ._dailyLogsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$GoalsTableReferences(
                                db,
                                table,
                                p0,
                              ).dailyLogsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'goal_id',
                          typedResults: items,
                        ),
                      if (focusSessionsRefs)
                        await $_getPrefetchedDataByColumns<
                          GoalRow,
                          $GoalsTable,
                          FocusSessionRow,
                          $FocusSessionsTable
                        >(
                          currentTable: table,
                          referencedTable: $$GoalsTableReferences
                              ._focusSessionsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$GoalsTableReferences(
                                db,
                                table,
                                p0,
                              ).focusSessionsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'goal_id',
                          typedResults: items,
                        ),
                      if (reminderMutesRefs)
                        await $_getPrefetchedDataByColumns<
                          GoalRow,
                          $GoalsTable,
                          ReminderMuteRow,
                          $ReminderMutesTable
                        >(
                          currentTable: table,
                          referencedTable: $$GoalsTableReferences
                              ._reminderMutesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$GoalsTableReferences(
                                db,
                                table,
                                p0,
                              ).reminderMutesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'goal_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$GoalsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $GoalsTable,
      GoalRow,
      $$GoalsTableFilterComposer,
      $$GoalsTableOrderingComposer,
      $$GoalsTableAnnotationComposer,
      $$GoalsTableCreateCompanionBuilder,
      $$GoalsTableUpdateCompanionBuilder,
      (GoalRow, $$GoalsTableReferences),
      GoalRow,
      PrefetchHooks Function({
        bool dailyLogsRefs,
        bool focusSessionsRefs,
        bool reminderMutesRefs,
      })
    >;
typedef $$DailyLogsTableCreateCompanionBuilder = DailyLogsCompanion Function({
  Value<int> id,
  required int goalId,
  required LocalDate date,
  required int targetMinutes,
  Value<int> completedSeconds,
  required String status,
  Value<String?> completionMethod,
  Value<DateTime?> completedAt,
});
typedef $$DailyLogsTableUpdateCompanionBuilder = DailyLogsCompanion Function({
  Value<int> id,
  Value<int> goalId,
  Value<LocalDate> date,
  Value<int> targetMinutes,
  Value<int> completedSeconds,
  Value<String> status,
  Value<String?> completionMethod,
  Value<DateTime?> completedAt,
});

final class $$DailyLogsTableReferences
    extends BaseReferences<_$AppDatabase, $DailyLogsTable, DailyLogRow> {
  $$DailyLogsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $GoalsTable _goalIdTable(_$AppDatabase db) =>
      db.goals.createAlias('daily_logs__goal_id__goals__id');

  $$GoalsTableProcessedTableManager get goalId {
    final $_column = $_itemColumn<int>('goal_id')!;

    final manager = $$GoalsTableTableManager(
      $_db,
      $_db.goals,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_goalIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$DailyLogsTableFilterComposer
    extends Composer<_$AppDatabase, $DailyLogsTable> {
  $$DailyLogsTableFilterComposer({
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

  ColumnWithTypeConverterFilters<LocalDate, LocalDate, String> get date =>
      $composableBuilder(
        column: $table.date,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<int> get targetMinutes => $composableBuilder(
    column: $table.targetMinutes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get completedSeconds => $composableBuilder(
    column: $table.completedSeconds,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get completionMethod => $composableBuilder(
    column: $table.completionMethod,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get completedAt => $composableBuilder(
    column: $table.completedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$GoalsTableFilterComposer get goalId {
    final $$GoalsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.goalId,
      referencedTable: $db.goals,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$GoalsTableFilterComposer(
            $db: $db,
            $table: $db.goals,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$DailyLogsTableOrderingComposer
    extends Composer<_$AppDatabase, $DailyLogsTable> {
  $$DailyLogsTableOrderingComposer({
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

  ColumnOrderings<String> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get targetMinutes => $composableBuilder(
    column: $table.targetMinutes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get completedSeconds => $composableBuilder(
    column: $table.completedSeconds,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get completionMethod => $composableBuilder(
    column: $table.completionMethod,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get completedAt => $composableBuilder(
    column: $table.completedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$GoalsTableOrderingComposer get goalId {
    final $$GoalsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.goalId,
      referencedTable: $db.goals,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$GoalsTableOrderingComposer(
            $db: $db,
            $table: $db.goals,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$DailyLogsTableAnnotationComposer
    extends Composer<_$AppDatabase, $DailyLogsTable> {
  $$DailyLogsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumnWithTypeConverter<LocalDate, String> get date =>
      $composableBuilder(column: $table.date, builder: (column) => column);

  GeneratedColumn<int> get targetMinutes => $composableBuilder(
    column: $table.targetMinutes,
    builder: (column) => column,
  );

  GeneratedColumn<int> get completedSeconds => $composableBuilder(
    column: $table.completedSeconds,
    builder: (column) => column,
  );

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<String> get completionMethod => $composableBuilder(
    column: $table.completionMethod,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get completedAt => $composableBuilder(
    column: $table.completedAt,
    builder: (column) => column,
  );

  $$GoalsTableAnnotationComposer get goalId {
    final $$GoalsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.goalId,
      referencedTable: $db.goals,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$GoalsTableAnnotationComposer(
            $db: $db,
            $table: $db.goals,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$DailyLogsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $DailyLogsTable,
          DailyLogRow,
          $$DailyLogsTableFilterComposer,
          $$DailyLogsTableOrderingComposer,
          $$DailyLogsTableAnnotationComposer,
          $$DailyLogsTableCreateCompanionBuilder,
          $$DailyLogsTableUpdateCompanionBuilder,
          (DailyLogRow, $$DailyLogsTableReferences),
          DailyLogRow,
          PrefetchHooks Function({bool goalId})
        > {
  $$DailyLogsTableTableManager(_$AppDatabase db, $DailyLogsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DailyLogsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DailyLogsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DailyLogsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> goalId = const Value.absent(),
                Value<LocalDate> date = const Value.absent(),
                Value<int> targetMinutes = const Value.absent(),
                Value<int> completedSeconds = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<String?> completionMethod = const Value.absent(),
                Value<DateTime?> completedAt = const Value.absent(),
              }) => DailyLogsCompanion(
                id: id,
                goalId: goalId,
                date: date,
                targetMinutes: targetMinutes,
                completedSeconds: completedSeconds,
                status: status,
                completionMethod: completionMethod,
                completedAt: completedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int goalId,
                required LocalDate date,
                required int targetMinutes,
                Value<int> completedSeconds = const Value.absent(),
                required String status,
                Value<String?> completionMethod = const Value.absent(),
                Value<DateTime?> completedAt = const Value.absent(),
              }) => DailyLogsCompanion.insert(
                id: id,
                goalId: goalId,
                date: date,
                targetMinutes: targetMinutes,
                completedSeconds: completedSeconds,
                status: status,
                completionMethod: completionMethod,
                completedAt: completedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$DailyLogsTable, DailyLogRow>(table),
                  $$DailyLogsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({goalId = false}) {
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
                    if (goalId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.goalId,
                        referencedTable: $$DailyLogsTableReferences
                            ._goalIdTable(db),
                        referencedColumn: $$DailyLogsTableReferences
                            ._goalIdTable(db)
                            .id,
                      ) as T;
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

typedef $$DailyLogsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $DailyLogsTable,
      DailyLogRow,
      $$DailyLogsTableFilterComposer,
      $$DailyLogsTableOrderingComposer,
      $$DailyLogsTableAnnotationComposer,
      $$DailyLogsTableCreateCompanionBuilder,
      $$DailyLogsTableUpdateCompanionBuilder,
      (DailyLogRow, $$DailyLogsTableReferences),
      DailyLogRow,
      PrefetchHooks Function({bool goalId})
    >;
typedef $$FocusSessionsTableCreateCompanionBuilder =
    FocusSessionsCompanion Function({
      Value<int> id,
      required int goalId,
      required LocalDate date,
      required int plannedSeconds,
      Value<int> accumulatedSeconds,
      required String state,
      required DateTime startedAt,
      Value<DateTime?> lastResumedAt,
      Value<DateTime?> pausedAt,
      Value<DateTime?> endedAt,
    });
typedef $$FocusSessionsTableUpdateCompanionBuilder =
    FocusSessionsCompanion Function({
      Value<int> id,
      Value<int> goalId,
      Value<LocalDate> date,
      Value<int> plannedSeconds,
      Value<int> accumulatedSeconds,
      Value<String> state,
      Value<DateTime> startedAt,
      Value<DateTime?> lastResumedAt,
      Value<DateTime?> pausedAt,
      Value<DateTime?> endedAt,
    });

final class $$FocusSessionsTableReferences
    extends
        BaseReferences<_$AppDatabase, $FocusSessionsTable, FocusSessionRow> {
  $$FocusSessionsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $GoalsTable _goalIdTable(_$AppDatabase db) =>
      db.goals.createAlias('focus_sessions__goal_id__goals__id');

  $$GoalsTableProcessedTableManager get goalId {
    final $_column = $_itemColumn<int>('goal_id')!;

    final manager = $$GoalsTableTableManager(
      $_db,
      $_db.goals,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_goalIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$FocusSessionsTableFilterComposer
    extends Composer<_$AppDatabase, $FocusSessionsTable> {
  $$FocusSessionsTableFilterComposer({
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

  ColumnWithTypeConverterFilters<LocalDate, LocalDate, String> get date =>
      $composableBuilder(
        column: $table.date,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<int> get plannedSeconds => $composableBuilder(
    column: $table.plannedSeconds,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get accumulatedSeconds => $composableBuilder(
    column: $table.accumulatedSeconds,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get state => $composableBuilder(
    column: $table.state,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get startedAt => $composableBuilder(
    column: $table.startedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get lastResumedAt => $composableBuilder(
    column: $table.lastResumedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get pausedAt => $composableBuilder(
    column: $table.pausedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get endedAt => $composableBuilder(
    column: $table.endedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$GoalsTableFilterComposer get goalId {
    final $$GoalsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.goalId,
      referencedTable: $db.goals,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$GoalsTableFilterComposer(
            $db: $db,
            $table: $db.goals,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$FocusSessionsTableOrderingComposer
    extends Composer<_$AppDatabase, $FocusSessionsTable> {
  $$FocusSessionsTableOrderingComposer({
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

  ColumnOrderings<String> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get plannedSeconds => $composableBuilder(
    column: $table.plannedSeconds,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get accumulatedSeconds => $composableBuilder(
    column: $table.accumulatedSeconds,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get state => $composableBuilder(
    column: $table.state,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get startedAt => $composableBuilder(
    column: $table.startedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get lastResumedAt => $composableBuilder(
    column: $table.lastResumedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get pausedAt => $composableBuilder(
    column: $table.pausedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get endedAt => $composableBuilder(
    column: $table.endedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$GoalsTableOrderingComposer get goalId {
    final $$GoalsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.goalId,
      referencedTable: $db.goals,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$GoalsTableOrderingComposer(
            $db: $db,
            $table: $db.goals,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$FocusSessionsTableAnnotationComposer
    extends Composer<_$AppDatabase, $FocusSessionsTable> {
  $$FocusSessionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumnWithTypeConverter<LocalDate, String> get date =>
      $composableBuilder(column: $table.date, builder: (column) => column);

  GeneratedColumn<int> get plannedSeconds => $composableBuilder(
    column: $table.plannedSeconds,
    builder: (column) => column,
  );

  GeneratedColumn<int> get accumulatedSeconds => $composableBuilder(
    column: $table.accumulatedSeconds,
    builder: (column) => column,
  );

  GeneratedColumn<String> get state =>
      $composableBuilder(column: $table.state, builder: (column) => column);

  GeneratedColumn<DateTime> get startedAt =>
      $composableBuilder(column: $table.startedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get lastResumedAt => $composableBuilder(
    column: $table.lastResumedAt,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get pausedAt =>
      $composableBuilder(column: $table.pausedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get endedAt =>
      $composableBuilder(column: $table.endedAt, builder: (column) => column);

  $$GoalsTableAnnotationComposer get goalId {
    final $$GoalsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.goalId,
      referencedTable: $db.goals,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$GoalsTableAnnotationComposer(
            $db: $db,
            $table: $db.goals,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$FocusSessionsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $FocusSessionsTable,
          FocusSessionRow,
          $$FocusSessionsTableFilterComposer,
          $$FocusSessionsTableOrderingComposer,
          $$FocusSessionsTableAnnotationComposer,
          $$FocusSessionsTableCreateCompanionBuilder,
          $$FocusSessionsTableUpdateCompanionBuilder,
          (FocusSessionRow, $$FocusSessionsTableReferences),
          FocusSessionRow,
          PrefetchHooks Function({bool goalId})
        > {
  $$FocusSessionsTableTableManager(_$AppDatabase db, $FocusSessionsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$FocusSessionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$FocusSessionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$FocusSessionsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> goalId = const Value.absent(),
                Value<LocalDate> date = const Value.absent(),
                Value<int> plannedSeconds = const Value.absent(),
                Value<int> accumulatedSeconds = const Value.absent(),
                Value<String> state = const Value.absent(),
                Value<DateTime> startedAt = const Value.absent(),
                Value<DateTime?> lastResumedAt = const Value.absent(),
                Value<DateTime?> pausedAt = const Value.absent(),
                Value<DateTime?> endedAt = const Value.absent(),
              }) => FocusSessionsCompanion(
                id: id,
                goalId: goalId,
                date: date,
                plannedSeconds: plannedSeconds,
                accumulatedSeconds: accumulatedSeconds,
                state: state,
                startedAt: startedAt,
                lastResumedAt: lastResumedAt,
                pausedAt: pausedAt,
                endedAt: endedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int goalId,
                required LocalDate date,
                required int plannedSeconds,
                Value<int> accumulatedSeconds = const Value.absent(),
                required String state,
                required DateTime startedAt,
                Value<DateTime?> lastResumedAt = const Value.absent(),
                Value<DateTime?> pausedAt = const Value.absent(),
                Value<DateTime?> endedAt = const Value.absent(),
              }) => FocusSessionsCompanion.insert(
                id: id,
                goalId: goalId,
                date: date,
                plannedSeconds: plannedSeconds,
                accumulatedSeconds: accumulatedSeconds,
                state: state,
                startedAt: startedAt,
                lastResumedAt: lastResumedAt,
                pausedAt: pausedAt,
                endedAt: endedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$FocusSessionsTable, FocusSessionRow>(table),
                  $$FocusSessionsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({goalId = false}) {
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
                    if (goalId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.goalId,
                        referencedTable: $$FocusSessionsTableReferences
                            ._goalIdTable(db),
                        referencedColumn: $$FocusSessionsTableReferences
                            ._goalIdTable(db)
                            .id,
                      ) as T;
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

typedef $$FocusSessionsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $FocusSessionsTable,
      FocusSessionRow,
      $$FocusSessionsTableFilterComposer,
      $$FocusSessionsTableOrderingComposer,
      $$FocusSessionsTableAnnotationComposer,
      $$FocusSessionsTableCreateCompanionBuilder,
      $$FocusSessionsTableUpdateCompanionBuilder,
      (FocusSessionRow, $$FocusSessionsTableReferences),
      FocusSessionRow,
      PrefetchHooks Function({bool goalId})
    >;
typedef $$ReminderMutesTableCreateCompanionBuilder =
    ReminderMutesCompanion Function({
      required int goalId,
      required LocalDate date,
      required DateTime createdAt,
      Value<int> rowid,
    });
typedef $$ReminderMutesTableUpdateCompanionBuilder =
    ReminderMutesCompanion Function({
      Value<int> goalId,
      Value<LocalDate> date,
      Value<DateTime> createdAt,
      Value<int> rowid,
    });

final class $$ReminderMutesTableReferences
    extends
        BaseReferences<_$AppDatabase, $ReminderMutesTable, ReminderMuteRow> {
  $$ReminderMutesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $GoalsTable _goalIdTable(_$AppDatabase db) =>
      db.goals.createAlias('reminder_mutes__goal_id__goals__id');

  $$GoalsTableProcessedTableManager get goalId {
    final $_column = $_itemColumn<int>('goal_id')!;

    final manager = $$GoalsTableTableManager(
      $_db,
      $_db.goals,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_goalIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$ReminderMutesTableFilterComposer
    extends Composer<_$AppDatabase, $ReminderMutesTable> {
  $$ReminderMutesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnWithTypeConverterFilters<LocalDate, LocalDate, String> get date =>
      $composableBuilder(
        column: $table.date,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  $$GoalsTableFilterComposer get goalId {
    final $$GoalsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.goalId,
      referencedTable: $db.goals,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$GoalsTableFilterComposer(
            $db: $db,
            $table: $db.goals,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ReminderMutesTableOrderingComposer
    extends Composer<_$AppDatabase, $ReminderMutesTable> {
  $$ReminderMutesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$GoalsTableOrderingComposer get goalId {
    final $$GoalsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.goalId,
      referencedTable: $db.goals,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$GoalsTableOrderingComposer(
            $db: $db,
            $table: $db.goals,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ReminderMutesTableAnnotationComposer
    extends Composer<_$AppDatabase, $ReminderMutesTable> {
  $$ReminderMutesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumnWithTypeConverter<LocalDate, String> get date =>
      $composableBuilder(column: $table.date, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$GoalsTableAnnotationComposer get goalId {
    final $$GoalsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.goalId,
      referencedTable: $db.goals,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$GoalsTableAnnotationComposer(
            $db: $db,
            $table: $db.goals,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ReminderMutesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ReminderMutesTable,
          ReminderMuteRow,
          $$ReminderMutesTableFilterComposer,
          $$ReminderMutesTableOrderingComposer,
          $$ReminderMutesTableAnnotationComposer,
          $$ReminderMutesTableCreateCompanionBuilder,
          $$ReminderMutesTableUpdateCompanionBuilder,
          (ReminderMuteRow, $$ReminderMutesTableReferences),
          ReminderMuteRow,
          PrefetchHooks Function({bool goalId})
        > {
  $$ReminderMutesTableTableManager(_$AppDatabase db, $ReminderMutesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ReminderMutesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ReminderMutesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ReminderMutesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> goalId = const Value.absent(),
                Value<LocalDate> date = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ReminderMutesCompanion(
                goalId: goalId,
                date: date,
                createdAt: createdAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required int goalId,
                required LocalDate date,
                required DateTime createdAt,
                Value<int> rowid = const Value.absent(),
              }) => ReminderMutesCompanion.insert(
                goalId: goalId,
                date: date,
                createdAt: createdAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ReminderMutesTable, ReminderMuteRow>(table),
                  $$ReminderMutesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({goalId = false}) {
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
                    if (goalId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.goalId,
                        referencedTable: $$ReminderMutesTableReferences
                            ._goalIdTable(db),
                        referencedColumn: $$ReminderMutesTableReferences
                            ._goalIdTable(db)
                            .id,
                      ) as T;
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

typedef $$ReminderMutesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ReminderMutesTable,
      ReminderMuteRow,
      $$ReminderMutesTableFilterComposer,
      $$ReminderMutesTableOrderingComposer,
      $$ReminderMutesTableAnnotationComposer,
      $$ReminderMutesTableCreateCompanionBuilder,
      $$ReminderMutesTableUpdateCompanionBuilder,
      (ReminderMuteRow, $$ReminderMutesTableReferences),
      ReminderMuteRow,
      PrefetchHooks Function({bool goalId})
    >;
typedef $$ReminderStateTableCreateCompanionBuilder =
    ReminderStateCompanion Function({
      Value<int> id,
      Value<bool> masterEnabled,
      Value<int> quietStart,
      Value<int> quietEnd,
      Value<DateTime?> snoozedUntil,
      Value<String?> localeTag,
      Value<bool> fastIntervals,
      Value<DateTime?> lastPlannedAt,
      Value<String?> lastAction,
      Value<DateTime?> lastActionAt,
    });
typedef $$ReminderStateTableUpdateCompanionBuilder =
    ReminderStateCompanion Function({
      Value<int> id,
      Value<bool> masterEnabled,
      Value<int> quietStart,
      Value<int> quietEnd,
      Value<DateTime?> snoozedUntil,
      Value<String?> localeTag,
      Value<bool> fastIntervals,
      Value<DateTime?> lastPlannedAt,
      Value<String?> lastAction,
      Value<DateTime?> lastActionAt,
    });

class $$ReminderStateTableFilterComposer
    extends Composer<_$AppDatabase, $ReminderStateTable> {
  $$ReminderStateTableFilterComposer({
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

  ColumnFilters<bool> get masterEnabled => $composableBuilder(
    column: $table.masterEnabled,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get quietStart => $composableBuilder(
    column: $table.quietStart,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get quietEnd => $composableBuilder(
    column: $table.quietEnd,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get snoozedUntil => $composableBuilder(
    column: $table.snoozedUntil,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get localeTag => $composableBuilder(
    column: $table.localeTag,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get fastIntervals => $composableBuilder(
    column: $table.fastIntervals,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get lastPlannedAt => $composableBuilder(
    column: $table.lastPlannedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get lastAction => $composableBuilder(
    column: $table.lastAction,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get lastActionAt => $composableBuilder(
    column: $table.lastActionAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ReminderStateTableOrderingComposer
    extends Composer<_$AppDatabase, $ReminderStateTable> {
  $$ReminderStateTableOrderingComposer({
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

  ColumnOrderings<bool> get masterEnabled => $composableBuilder(
    column: $table.masterEnabled,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get quietStart => $composableBuilder(
    column: $table.quietStart,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get quietEnd => $composableBuilder(
    column: $table.quietEnd,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get snoozedUntil => $composableBuilder(
    column: $table.snoozedUntil,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get localeTag => $composableBuilder(
    column: $table.localeTag,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get fastIntervals => $composableBuilder(
    column: $table.fastIntervals,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get lastPlannedAt => $composableBuilder(
    column: $table.lastPlannedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get lastAction => $composableBuilder(
    column: $table.lastAction,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get lastActionAt => $composableBuilder(
    column: $table.lastActionAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ReminderStateTableAnnotationComposer
    extends Composer<_$AppDatabase, $ReminderStateTable> {
  $$ReminderStateTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<bool> get masterEnabled => $composableBuilder(
    column: $table.masterEnabled,
    builder: (column) => column,
  );

  GeneratedColumn<int> get quietStart => $composableBuilder(
    column: $table.quietStart,
    builder: (column) => column,
  );

  GeneratedColumn<int> get quietEnd =>
      $composableBuilder(column: $table.quietEnd, builder: (column) => column);

  GeneratedColumn<DateTime> get snoozedUntil => $composableBuilder(
    column: $table.snoozedUntil,
    builder: (column) => column,
  );

  GeneratedColumn<String> get localeTag =>
      $composableBuilder(column: $table.localeTag, builder: (column) => column);

  GeneratedColumn<bool> get fastIntervals => $composableBuilder(
    column: $table.fastIntervals,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get lastPlannedAt => $composableBuilder(
    column: $table.lastPlannedAt,
    builder: (column) => column,
  );

  GeneratedColumn<String> get lastAction => $composableBuilder(
    column: $table.lastAction,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get lastActionAt => $composableBuilder(
    column: $table.lastActionAt,
    builder: (column) => column,
  );
}

class $$ReminderStateTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ReminderStateTable,
          ReminderStateRow,
          $$ReminderStateTableFilterComposer,
          $$ReminderStateTableOrderingComposer,
          $$ReminderStateTableAnnotationComposer,
          $$ReminderStateTableCreateCompanionBuilder,
          $$ReminderStateTableUpdateCompanionBuilder,
          (
            ReminderStateRow,
            BaseReferences<
              _$AppDatabase,
              $ReminderStateTable,
              ReminderStateRow
            >,
          ),
          ReminderStateRow,
          PrefetchHooks Function()
        > {
  $$ReminderStateTableTableManager(_$AppDatabase db, $ReminderStateTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ReminderStateTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ReminderStateTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ReminderStateTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<bool> masterEnabled = const Value.absent(),
                Value<int> quietStart = const Value.absent(),
                Value<int> quietEnd = const Value.absent(),
                Value<DateTime?> snoozedUntil = const Value.absent(),
                Value<String?> localeTag = const Value.absent(),
                Value<bool> fastIntervals = const Value.absent(),
                Value<DateTime?> lastPlannedAt = const Value.absent(),
                Value<String?> lastAction = const Value.absent(),
                Value<DateTime?> lastActionAt = const Value.absent(),
              }) => ReminderStateCompanion(
                id: id,
                masterEnabled: masterEnabled,
                quietStart: quietStart,
                quietEnd: quietEnd,
                snoozedUntil: snoozedUntil,
                localeTag: localeTag,
                fastIntervals: fastIntervals,
                lastPlannedAt: lastPlannedAt,
                lastAction: lastAction,
                lastActionAt: lastActionAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<bool> masterEnabled = const Value.absent(),
                Value<int> quietStart = const Value.absent(),
                Value<int> quietEnd = const Value.absent(),
                Value<DateTime?> snoozedUntil = const Value.absent(),
                Value<String?> localeTag = const Value.absent(),
                Value<bool> fastIntervals = const Value.absent(),
                Value<DateTime?> lastPlannedAt = const Value.absent(),
                Value<String?> lastAction = const Value.absent(),
                Value<DateTime?> lastActionAt = const Value.absent(),
              }) => ReminderStateCompanion.insert(
                id: id,
                masterEnabled: masterEnabled,
                quietStart: quietStart,
                quietEnd: quietEnd,
                snoozedUntil: snoozedUntil,
                localeTag: localeTag,
                fastIntervals: fastIntervals,
                lastPlannedAt: lastPlannedAt,
                lastAction: lastAction,
                lastActionAt: lastActionAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ReminderStateTable, ReminderStateRow>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $ReminderStateTable,
                    ReminderStateRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ReminderStateTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ReminderStateTable,
      ReminderStateRow,
      $$ReminderStateTableFilterComposer,
      $$ReminderStateTableOrderingComposer,
      $$ReminderStateTableAnnotationComposer,
      $$ReminderStateTableCreateCompanionBuilder,
      $$ReminderStateTableUpdateCompanionBuilder,
      (
        ReminderStateRow,
        BaseReferences<_$AppDatabase, $ReminderStateTable, ReminderStateRow>,
      ),
      ReminderStateRow,
      PrefetchHooks Function()
    >;
typedef $$ReminderLogTableCreateCompanionBuilder =
    ReminderLogCompanion Function({
      Value<int> id,
      required int notificationId,
      required DateTime firesAt,
      required String kind,
      Value<int?> leadGoalId,
      required String lineId,
      required DateTime appliedAt,
    });
typedef $$ReminderLogTableUpdateCompanionBuilder =
    ReminderLogCompanion Function({
      Value<int> id,
      Value<int> notificationId,
      Value<DateTime> firesAt,
      Value<String> kind,
      Value<int?> leadGoalId,
      Value<String> lineId,
      Value<DateTime> appliedAt,
    });

class $$ReminderLogTableFilterComposer
    extends Composer<_$AppDatabase, $ReminderLogTable> {
  $$ReminderLogTableFilterComposer({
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

  ColumnFilters<int> get notificationId => $composableBuilder(
    column: $table.notificationId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get firesAt => $composableBuilder(
    column: $table.firesAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get leadGoalId => $composableBuilder(
    column: $table.leadGoalId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get lineId => $composableBuilder(
    column: $table.lineId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get appliedAt => $composableBuilder(
    column: $table.appliedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ReminderLogTableOrderingComposer
    extends Composer<_$AppDatabase, $ReminderLogTable> {
  $$ReminderLogTableOrderingComposer({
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

  ColumnOrderings<int> get notificationId => $composableBuilder(
    column: $table.notificationId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get firesAt => $composableBuilder(
    column: $table.firesAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get leadGoalId => $composableBuilder(
    column: $table.leadGoalId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get lineId => $composableBuilder(
    column: $table.lineId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get appliedAt => $composableBuilder(
    column: $table.appliedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ReminderLogTableAnnotationComposer
    extends Composer<_$AppDatabase, $ReminderLogTable> {
  $$ReminderLogTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get notificationId => $composableBuilder(
    column: $table.notificationId,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get firesAt =>
      $composableBuilder(column: $table.firesAt, builder: (column) => column);

  GeneratedColumn<String> get kind =>
      $composableBuilder(column: $table.kind, builder: (column) => column);

  GeneratedColumn<int> get leadGoalId => $composableBuilder(
    column: $table.leadGoalId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get lineId =>
      $composableBuilder(column: $table.lineId, builder: (column) => column);

  GeneratedColumn<DateTime> get appliedAt =>
      $composableBuilder(column: $table.appliedAt, builder: (column) => column);
}

class $$ReminderLogTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ReminderLogTable,
          ReminderLogRow,
          $$ReminderLogTableFilterComposer,
          $$ReminderLogTableOrderingComposer,
          $$ReminderLogTableAnnotationComposer,
          $$ReminderLogTableCreateCompanionBuilder,
          $$ReminderLogTableUpdateCompanionBuilder,
          (
            ReminderLogRow,
            BaseReferences<_$AppDatabase, $ReminderLogTable, ReminderLogRow>,
          ),
          ReminderLogRow,
          PrefetchHooks Function()
        > {
  $$ReminderLogTableTableManager(_$AppDatabase db, $ReminderLogTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ReminderLogTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ReminderLogTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ReminderLogTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> notificationId = const Value.absent(),
                Value<DateTime> firesAt = const Value.absent(),
                Value<String> kind = const Value.absent(),
                Value<int?> leadGoalId = const Value.absent(),
                Value<String> lineId = const Value.absent(),
                Value<DateTime> appliedAt = const Value.absent(),
              }) => ReminderLogCompanion(
                id: id,
                notificationId: notificationId,
                firesAt: firesAt,
                kind: kind,
                leadGoalId: leadGoalId,
                lineId: lineId,
                appliedAt: appliedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int notificationId,
                required DateTime firesAt,
                required String kind,
                Value<int?> leadGoalId = const Value.absent(),
                required String lineId,
                required DateTime appliedAt,
              }) => ReminderLogCompanion.insert(
                id: id,
                notificationId: notificationId,
                firesAt: firesAt,
                kind: kind,
                leadGoalId: leadGoalId,
                lineId: lineId,
                appliedAt: appliedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ReminderLogTable, ReminderLogRow>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $ReminderLogTable,
                    ReminderLogRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ReminderLogTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ReminderLogTable,
      ReminderLogRow,
      $$ReminderLogTableFilterComposer,
      $$ReminderLogTableOrderingComposer,
      $$ReminderLogTableAnnotationComposer,
      $$ReminderLogTableCreateCompanionBuilder,
      $$ReminderLogTableUpdateCompanionBuilder,
      (
        ReminderLogRow,
        BaseReferences<_$AppDatabase, $ReminderLogTable, ReminderLogRow>,
      ),
      ReminderLogRow,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$GoalsTableTableManager get goals =>
      $$GoalsTableTableManager(_db, _db.goals);
  $$DailyLogsTableTableManager get dailyLogs =>
      $$DailyLogsTableTableManager(_db, _db.dailyLogs);
  $$FocusSessionsTableTableManager get focusSessions =>
      $$FocusSessionsTableTableManager(_db, _db.focusSessions);
  $$ReminderMutesTableTableManager get reminderMutes =>
      $$ReminderMutesTableTableManager(_db, _db.reminderMutes);
  $$ReminderStateTableTableManager get reminderState =>
      $$ReminderStateTableTableManager(_db, _db.reminderState);
  $$ReminderLogTableTableManager get reminderLog =>
      $$ReminderLogTableTableManager(_db, _db.reminderLog);
}
