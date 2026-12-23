// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'leaflog_database.dart';

// ignore_for_file: type=lint
class $PlantsTable extends Plants with TableInfo<$PlantsTable, Plant> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PlantsTable(this.attachedDatabase, [this._alias]);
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
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 80,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _speciesMeta = const VerificationMeta(
    'species',
  );
  @override
  late final GeneratedColumn<String> species = GeneratedColumn<String>(
    'species',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _roomMeta = const VerificationMeta('room');
  @override
  late final GeneratedColumn<String> room = GeneratedColumn<String>(
    'room',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _lightLevelMeta = const VerificationMeta(
    'lightLevel',
  );
  @override
  late final GeneratedColumn<String> lightLevel = GeneratedColumn<String>(
    'light_level',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _waterIntervalDaysMeta = const VerificationMeta(
    'waterIntervalDays',
  );
  @override
  late final GeneratedColumn<int> waterIntervalDays = GeneratedColumn<int>(
    'water_interval_days',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _fertilizeIntervalDaysMeta =
      const VerificationMeta('fertilizeIntervalDays');
  @override
  late final GeneratedColumn<int> fertilizeIntervalDays = GeneratedColumn<int>(
    'fertilize_interval_days',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _pruneIntervalDaysMeta = const VerificationMeta(
    'pruneIntervalDays',
  );
  @override
  late final GeneratedColumn<int> pruneIntervalDays = GeneratedColumn<int>(
    'prune_interval_days',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _mistIntervalDaysMeta = const VerificationMeta(
    'mistIntervalDays',
  );
  @override
  late final GeneratedColumn<int> mistIntervalDays = GeneratedColumn<int>(
    'mist_interval_days',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _targetTempCMeta = const VerificationMeta(
    'targetTempC',
  );
  @override
  late final GeneratedColumn<double> targetTempC = GeneratedColumn<double>(
    'target_temp_c',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _targetHumidityPctMeta = const VerificationMeta(
    'targetHumidityPct',
  );
  @override
  late final GeneratedColumn<int> targetHumidityPct = GeneratedColumn<int>(
    'target_humidity_pct',
    aliasedName,
    true,
    type: DriftSqlType.int,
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
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _lastWateredAtMeta = const VerificationMeta(
    'lastWateredAt',
  );
  @override
  late final GeneratedColumn<DateTime> lastWateredAt =
      GeneratedColumn<DateTime>(
        'last_watered_at',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _lastFertilizedAtMeta = const VerificationMeta(
    'lastFertilizedAt',
  );
  @override
  late final GeneratedColumn<DateTime> lastFertilizedAt =
      GeneratedColumn<DateTime>(
        'last_fertilized_at',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _lastPrunedAtMeta = const VerificationMeta(
    'lastPrunedAt',
  );
  @override
  late final GeneratedColumn<DateTime> lastPrunedAt = GeneratedColumn<DateTime>(
    'last_pruned_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _lastMistedAtMeta = const VerificationMeta(
    'lastMistedAt',
  );
  @override
  late final GeneratedColumn<DateTime> lastMistedAt = GeneratedColumn<DateTime>(
    'last_misted_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isArchivedMeta = const VerificationMeta(
    'isArchived',
  );
  @override
  late final GeneratedColumn<bool> isArchived = GeneratedColumn<bool>(
    'is_archived',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_archived" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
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
    name,
    species,
    room,
    lightLevel,
    waterIntervalDays,
    fertilizeIntervalDays,
    pruneIntervalDays,
    mistIntervalDays,
    targetTempC,
    targetHumidityPct,
    photoPath,
    notes,
    lastWateredAt,
    lastFertilizedAt,
    lastPrunedAt,
    lastMistedAt,
    isArchived,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'plants';
  @override
  VerificationContext validateIntegrity(
    Insertable<Plant> instance, {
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
    if (data.containsKey('species')) {
      context.handle(
        _speciesMeta,
        species.isAcceptableOrUnknown(data['species']!, _speciesMeta),
      );
    }
    if (data.containsKey('room')) {
      context.handle(
        _roomMeta,
        room.isAcceptableOrUnknown(data['room']!, _roomMeta),
      );
    }
    if (data.containsKey('light_level')) {
      context.handle(
        _lightLevelMeta,
        lightLevel.isAcceptableOrUnknown(data['light_level']!, _lightLevelMeta),
      );
    } else if (isInserting) {
      context.missing(_lightLevelMeta);
    }
    if (data.containsKey('water_interval_days')) {
      context.handle(
        _waterIntervalDaysMeta,
        waterIntervalDays.isAcceptableOrUnknown(
          data['water_interval_days']!,
          _waterIntervalDaysMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_waterIntervalDaysMeta);
    }
    if (data.containsKey('fertilize_interval_days')) {
      context.handle(
        _fertilizeIntervalDaysMeta,
        fertilizeIntervalDays.isAcceptableOrUnknown(
          data['fertilize_interval_days']!,
          _fertilizeIntervalDaysMeta,
        ),
      );
    }
    if (data.containsKey('prune_interval_days')) {
      context.handle(
        _pruneIntervalDaysMeta,
        pruneIntervalDays.isAcceptableOrUnknown(
          data['prune_interval_days']!,
          _pruneIntervalDaysMeta,
        ),
      );
    }
    if (data.containsKey('mist_interval_days')) {
      context.handle(
        _mistIntervalDaysMeta,
        mistIntervalDays.isAcceptableOrUnknown(
          data['mist_interval_days']!,
          _mistIntervalDaysMeta,
        ),
      );
    }
    if (data.containsKey('target_temp_c')) {
      context.handle(
        _targetTempCMeta,
        targetTempC.isAcceptableOrUnknown(
          data['target_temp_c']!,
          _targetTempCMeta,
        ),
      );
    }
    if (data.containsKey('target_humidity_pct')) {
      context.handle(
        _targetHumidityPctMeta,
        targetHumidityPct.isAcceptableOrUnknown(
          data['target_humidity_pct']!,
          _targetHumidityPctMeta,
        ),
      );
    }
    if (data.containsKey('photo_path')) {
      context.handle(
        _photoPathMeta,
        photoPath.isAcceptableOrUnknown(data['photo_path']!, _photoPathMeta),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('last_watered_at')) {
      context.handle(
        _lastWateredAtMeta,
        lastWateredAt.isAcceptableOrUnknown(
          data['last_watered_at']!,
          _lastWateredAtMeta,
        ),
      );
    }
    if (data.containsKey('last_fertilized_at')) {
      context.handle(
        _lastFertilizedAtMeta,
        lastFertilizedAt.isAcceptableOrUnknown(
          data['last_fertilized_at']!,
          _lastFertilizedAtMeta,
        ),
      );
    }
    if (data.containsKey('last_pruned_at')) {
      context.handle(
        _lastPrunedAtMeta,
        lastPrunedAt.isAcceptableOrUnknown(
          data['last_pruned_at']!,
          _lastPrunedAtMeta,
        ),
      );
    }
    if (data.containsKey('last_misted_at')) {
      context.handle(
        _lastMistedAtMeta,
        lastMistedAt.isAcceptableOrUnknown(
          data['last_misted_at']!,
          _lastMistedAtMeta,
        ),
      );
    }
    if (data.containsKey('is_archived')) {
      context.handle(
        _isArchivedMeta,
        isArchived.isAcceptableOrUnknown(data['is_archived']!, _isArchivedMeta),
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
  Plant map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Plant(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      species: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}species'],
      ),
      room: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}room'],
      ),
      lightLevel: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}light_level'],
      )!,
      waterIntervalDays: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}water_interval_days'],
      )!,
      fertilizeIntervalDays: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}fertilize_interval_days'],
      ),
      pruneIntervalDays: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}prune_interval_days'],
      ),
      mistIntervalDays: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}mist_interval_days'],
      ),
      targetTempC: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}target_temp_c'],
      ),
      targetHumidityPct: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}target_humidity_pct'],
      ),
      photoPath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}photo_path'],
      ),
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
      lastWateredAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}last_watered_at'],
      ),
      lastFertilizedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}last_fertilized_at'],
      ),
      lastPrunedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}last_pruned_at'],
      ),
      lastMistedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}last_misted_at'],
      ),
      isArchived: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_archived'],
      )!,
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
  $PlantsTable createAlias(String alias) {
    return $PlantsTable(attachedDatabase, alias);
  }
}

class Plant extends DataClass implements Insertable<Plant> {
  final int id;
  final String name;
  final String? species;
  final String? room;
  final String lightLevel;
  final int waterIntervalDays;
  final int? fertilizeIntervalDays;
  final int? pruneIntervalDays;
  final int? mistIntervalDays;
  final double? targetTempC;
  final int? targetHumidityPct;
  final String? photoPath;
  final String? notes;
  final DateTime? lastWateredAt;
  final DateTime? lastFertilizedAt;
  final DateTime? lastPrunedAt;
  final DateTime? lastMistedAt;
  final bool isArchived;
  final DateTime createdAt;
  final DateTime updatedAt;
  const Plant({
    required this.id,
    required this.name,
    this.species,
    this.room,
    required this.lightLevel,
    required this.waterIntervalDays,
    this.fertilizeIntervalDays,
    this.pruneIntervalDays,
    this.mistIntervalDays,
    this.targetTempC,
    this.targetHumidityPct,
    this.photoPath,
    this.notes,
    this.lastWateredAt,
    this.lastFertilizedAt,
    this.lastPrunedAt,
    this.lastMistedAt,
    required this.isArchived,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || species != null) {
      map['species'] = Variable<String>(species);
    }
    if (!nullToAbsent || room != null) {
      map['room'] = Variable<String>(room);
    }
    map['light_level'] = Variable<String>(lightLevel);
    map['water_interval_days'] = Variable<int>(waterIntervalDays);
    if (!nullToAbsent || fertilizeIntervalDays != null) {
      map['fertilize_interval_days'] = Variable<int>(fertilizeIntervalDays);
    }
    if (!nullToAbsent || pruneIntervalDays != null) {
      map['prune_interval_days'] = Variable<int>(pruneIntervalDays);
    }
    if (!nullToAbsent || mistIntervalDays != null) {
      map['mist_interval_days'] = Variable<int>(mistIntervalDays);
    }
    if (!nullToAbsent || targetTempC != null) {
      map['target_temp_c'] = Variable<double>(targetTempC);
    }
    if (!nullToAbsent || targetHumidityPct != null) {
      map['target_humidity_pct'] = Variable<int>(targetHumidityPct);
    }
    if (!nullToAbsent || photoPath != null) {
      map['photo_path'] = Variable<String>(photoPath);
    }
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    if (!nullToAbsent || lastWateredAt != null) {
      map['last_watered_at'] = Variable<DateTime>(lastWateredAt);
    }
    if (!nullToAbsent || lastFertilizedAt != null) {
      map['last_fertilized_at'] = Variable<DateTime>(lastFertilizedAt);
    }
    if (!nullToAbsent || lastPrunedAt != null) {
      map['last_pruned_at'] = Variable<DateTime>(lastPrunedAt);
    }
    if (!nullToAbsent || lastMistedAt != null) {
      map['last_misted_at'] = Variable<DateTime>(lastMistedAt);
    }
    map['is_archived'] = Variable<bool>(isArchived);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  PlantsCompanion toCompanion(bool nullToAbsent) {
    return PlantsCompanion(
      id: Value(id),
      name: Value(name),
      species: species == null && nullToAbsent
          ? const Value.absent()
          : Value(species),
      room: room == null && nullToAbsent ? const Value.absent() : Value(room),
      lightLevel: Value(lightLevel),
      waterIntervalDays: Value(waterIntervalDays),
      fertilizeIntervalDays: fertilizeIntervalDays == null && nullToAbsent
          ? const Value.absent()
          : Value(fertilizeIntervalDays),
      pruneIntervalDays: pruneIntervalDays == null && nullToAbsent
          ? const Value.absent()
          : Value(pruneIntervalDays),
      mistIntervalDays: mistIntervalDays == null && nullToAbsent
          ? const Value.absent()
          : Value(mistIntervalDays),
      targetTempC: targetTempC == null && nullToAbsent
          ? const Value.absent()
          : Value(targetTempC),
      targetHumidityPct: targetHumidityPct == null && nullToAbsent
          ? const Value.absent()
          : Value(targetHumidityPct),
      photoPath: photoPath == null && nullToAbsent
          ? const Value.absent()
          : Value(photoPath),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
      lastWateredAt: lastWateredAt == null && nullToAbsent
          ? const Value.absent()
          : Value(lastWateredAt),
      lastFertilizedAt: lastFertilizedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(lastFertilizedAt),
      lastPrunedAt: lastPrunedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(lastPrunedAt),
      lastMistedAt: lastMistedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(lastMistedAt),
      isArchived: Value(isArchived),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory Plant.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Plant(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      species: serializer.fromJson<String?>(json['species']),
      room: serializer.fromJson<String?>(json['room']),
      lightLevel: serializer.fromJson<String>(json['lightLevel']),
      waterIntervalDays: serializer.fromJson<int>(json['waterIntervalDays']),
      fertilizeIntervalDays: serializer.fromJson<int?>(
        json['fertilizeIntervalDays'],
      ),
      pruneIntervalDays: serializer.fromJson<int?>(json['pruneIntervalDays']),
      mistIntervalDays: serializer.fromJson<int?>(json['mistIntervalDays']),
      targetTempC: serializer.fromJson<double?>(json['targetTempC']),
      targetHumidityPct: serializer.fromJson<int?>(json['targetHumidityPct']),
      photoPath: serializer.fromJson<String?>(json['photoPath']),
      notes: serializer.fromJson<String?>(json['notes']),
      lastWateredAt: serializer.fromJson<DateTime?>(json['lastWateredAt']),
      lastFertilizedAt: serializer.fromJson<DateTime?>(
        json['lastFertilizedAt'],
      ),
      lastPrunedAt: serializer.fromJson<DateTime?>(json['lastPrunedAt']),
      lastMistedAt: serializer.fromJson<DateTime?>(json['lastMistedAt']),
      isArchived: serializer.fromJson<bool>(json['isArchived']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'species': serializer.toJson<String?>(species),
      'room': serializer.toJson<String?>(room),
      'lightLevel': serializer.toJson<String>(lightLevel),
      'waterIntervalDays': serializer.toJson<int>(waterIntervalDays),
      'fertilizeIntervalDays': serializer.toJson<int?>(fertilizeIntervalDays),
      'pruneIntervalDays': serializer.toJson<int?>(pruneIntervalDays),
      'mistIntervalDays': serializer.toJson<int?>(mistIntervalDays),
      'targetTempC': serializer.toJson<double?>(targetTempC),
      'targetHumidityPct': serializer.toJson<int?>(targetHumidityPct),
      'photoPath': serializer.toJson<String?>(photoPath),
      'notes': serializer.toJson<String?>(notes),
      'lastWateredAt': serializer.toJson<DateTime?>(lastWateredAt),
      'lastFertilizedAt': serializer.toJson<DateTime?>(lastFertilizedAt),
      'lastPrunedAt': serializer.toJson<DateTime?>(lastPrunedAt),
      'lastMistedAt': serializer.toJson<DateTime?>(lastMistedAt),
      'isArchived': serializer.toJson<bool>(isArchived),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  Plant copyWith({
    int? id,
    String? name,
    Value<String?> species = const Value.absent(),
    Value<String?> room = const Value.absent(),
    String? lightLevel,
    int? waterIntervalDays,
    Value<int?> fertilizeIntervalDays = const Value.absent(),
    Value<int?> pruneIntervalDays = const Value.absent(),
    Value<int?> mistIntervalDays = const Value.absent(),
    Value<double?> targetTempC = const Value.absent(),
    Value<int?> targetHumidityPct = const Value.absent(),
    Value<String?> photoPath = const Value.absent(),
    Value<String?> notes = const Value.absent(),
    Value<DateTime?> lastWateredAt = const Value.absent(),
    Value<DateTime?> lastFertilizedAt = const Value.absent(),
    Value<DateTime?> lastPrunedAt = const Value.absent(),
    Value<DateTime?> lastMistedAt = const Value.absent(),
    bool? isArchived,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => Plant(
    id: id ?? this.id,
    name: name ?? this.name,
    species: species.present ? species.value : this.species,
    room: room.present ? room.value : this.room,
    lightLevel: lightLevel ?? this.lightLevel,
    waterIntervalDays: waterIntervalDays ?? this.waterIntervalDays,
    fertilizeIntervalDays: fertilizeIntervalDays.present
        ? fertilizeIntervalDays.value
        : this.fertilizeIntervalDays,
    pruneIntervalDays: pruneIntervalDays.present
        ? pruneIntervalDays.value
        : this.pruneIntervalDays,
    mistIntervalDays: mistIntervalDays.present
        ? mistIntervalDays.value
        : this.mistIntervalDays,
    targetTempC: targetTempC.present ? targetTempC.value : this.targetTempC,
    targetHumidityPct: targetHumidityPct.present
        ? targetHumidityPct.value
        : this.targetHumidityPct,
    photoPath: photoPath.present ? photoPath.value : this.photoPath,
    notes: notes.present ? notes.value : this.notes,
    lastWateredAt: lastWateredAt.present
        ? lastWateredAt.value
        : this.lastWateredAt,
    lastFertilizedAt: lastFertilizedAt.present
        ? lastFertilizedAt.value
        : this.lastFertilizedAt,
    lastPrunedAt: lastPrunedAt.present ? lastPrunedAt.value : this.lastPrunedAt,
    lastMistedAt: lastMistedAt.present ? lastMistedAt.value : this.lastMistedAt,
    isArchived: isArchived ?? this.isArchived,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  Plant copyWithCompanion(PlantsCompanion data) {
    return Plant(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      species: data.species.present ? data.species.value : this.species,
      room: data.room.present ? data.room.value : this.room,
      lightLevel: data.lightLevel.present
          ? data.lightLevel.value
          : this.lightLevel,
      waterIntervalDays: data.waterIntervalDays.present
          ? data.waterIntervalDays.value
          : this.waterIntervalDays,
      fertilizeIntervalDays: data.fertilizeIntervalDays.present
          ? data.fertilizeIntervalDays.value
          : this.fertilizeIntervalDays,
      pruneIntervalDays: data.pruneIntervalDays.present
          ? data.pruneIntervalDays.value
          : this.pruneIntervalDays,
      mistIntervalDays: data.mistIntervalDays.present
          ? data.mistIntervalDays.value
          : this.mistIntervalDays,
      targetTempC: data.targetTempC.present
          ? data.targetTempC.value
          : this.targetTempC,
      targetHumidityPct: data.targetHumidityPct.present
          ? data.targetHumidityPct.value
          : this.targetHumidityPct,
      photoPath: data.photoPath.present ? data.photoPath.value : this.photoPath,
      notes: data.notes.present ? data.notes.value : this.notes,
      lastWateredAt: data.lastWateredAt.present
          ? data.lastWateredAt.value
          : this.lastWateredAt,
      lastFertilizedAt: data.lastFertilizedAt.present
          ? data.lastFertilizedAt.value
          : this.lastFertilizedAt,
      lastPrunedAt: data.lastPrunedAt.present
          ? data.lastPrunedAt.value
          : this.lastPrunedAt,
      lastMistedAt: data.lastMistedAt.present
          ? data.lastMistedAt.value
          : this.lastMistedAt,
      isArchived: data.isArchived.present
          ? data.isArchived.value
          : this.isArchived,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Plant(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('species: $species, ')
          ..write('room: $room, ')
          ..write('lightLevel: $lightLevel, ')
          ..write('waterIntervalDays: $waterIntervalDays, ')
          ..write('fertilizeIntervalDays: $fertilizeIntervalDays, ')
          ..write('pruneIntervalDays: $pruneIntervalDays, ')
          ..write('mistIntervalDays: $mistIntervalDays, ')
          ..write('targetTempC: $targetTempC, ')
          ..write('targetHumidityPct: $targetHumidityPct, ')
          ..write('photoPath: $photoPath, ')
          ..write('notes: $notes, ')
          ..write('lastWateredAt: $lastWateredAt, ')
          ..write('lastFertilizedAt: $lastFertilizedAt, ')
          ..write('lastPrunedAt: $lastPrunedAt, ')
          ..write('lastMistedAt: $lastMistedAt, ')
          ..write('isArchived: $isArchived, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    species,
    room,
    lightLevel,
    waterIntervalDays,
    fertilizeIntervalDays,
    pruneIntervalDays,
    mistIntervalDays,
    targetTempC,
    targetHumidityPct,
    photoPath,
    notes,
    lastWateredAt,
    lastFertilizedAt,
    lastPrunedAt,
    lastMistedAt,
    isArchived,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Plant &&
          other.id == this.id &&
          other.name == this.name &&
          other.species == this.species &&
          other.room == this.room &&
          other.lightLevel == this.lightLevel &&
          other.waterIntervalDays == this.waterIntervalDays &&
          other.fertilizeIntervalDays == this.fertilizeIntervalDays &&
          other.pruneIntervalDays == this.pruneIntervalDays &&
          other.mistIntervalDays == this.mistIntervalDays &&
          other.targetTempC == this.targetTempC &&
          other.targetHumidityPct == this.targetHumidityPct &&
          other.photoPath == this.photoPath &&
          other.notes == this.notes &&
          other.lastWateredAt == this.lastWateredAt &&
          other.lastFertilizedAt == this.lastFertilizedAt &&
          other.lastPrunedAt == this.lastPrunedAt &&
          other.lastMistedAt == this.lastMistedAt &&
          other.isArchived == this.isArchived &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class PlantsCompanion extends UpdateCompanion<Plant> {
  final Value<int> id;
  final Value<String> name;
  final Value<String?> species;
  final Value<String?> room;
  final Value<String> lightLevel;
  final Value<int> waterIntervalDays;
  final Value<int?> fertilizeIntervalDays;
  final Value<int?> pruneIntervalDays;
  final Value<int?> mistIntervalDays;
  final Value<double?> targetTempC;
  final Value<int?> targetHumidityPct;
  final Value<String?> photoPath;
  final Value<String?> notes;
  final Value<DateTime?> lastWateredAt;
  final Value<DateTime?> lastFertilizedAt;
  final Value<DateTime?> lastPrunedAt;
  final Value<DateTime?> lastMistedAt;
  final Value<bool> isArchived;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  const PlantsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.species = const Value.absent(),
    this.room = const Value.absent(),
    this.lightLevel = const Value.absent(),
    this.waterIntervalDays = const Value.absent(),
    this.fertilizeIntervalDays = const Value.absent(),
    this.pruneIntervalDays = const Value.absent(),
    this.mistIntervalDays = const Value.absent(),
    this.targetTempC = const Value.absent(),
    this.targetHumidityPct = const Value.absent(),
    this.photoPath = const Value.absent(),
    this.notes = const Value.absent(),
    this.lastWateredAt = const Value.absent(),
    this.lastFertilizedAt = const Value.absent(),
    this.lastPrunedAt = const Value.absent(),
    this.lastMistedAt = const Value.absent(),
    this.isArchived = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  PlantsCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    this.species = const Value.absent(),
    this.room = const Value.absent(),
    required String lightLevel,
    required int waterIntervalDays,
    this.fertilizeIntervalDays = const Value.absent(),
    this.pruneIntervalDays = const Value.absent(),
    this.mistIntervalDays = const Value.absent(),
    this.targetTempC = const Value.absent(),
    this.targetHumidityPct = const Value.absent(),
    this.photoPath = const Value.absent(),
    this.notes = const Value.absent(),
    this.lastWateredAt = const Value.absent(),
    this.lastFertilizedAt = const Value.absent(),
    this.lastPrunedAt = const Value.absent(),
    this.lastMistedAt = const Value.absent(),
    this.isArchived = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : name = Value(name),
       lightLevel = Value(lightLevel),
       waterIntervalDays = Value(waterIntervalDays),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<Plant> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<String>? species,
    Expression<String>? room,
    Expression<String>? lightLevel,
    Expression<int>? waterIntervalDays,
    Expression<int>? fertilizeIntervalDays,
    Expression<int>? pruneIntervalDays,
    Expression<int>? mistIntervalDays,
    Expression<double>? targetTempC,
    Expression<int>? targetHumidityPct,
    Expression<String>? photoPath,
    Expression<String>? notes,
    Expression<DateTime>? lastWateredAt,
    Expression<DateTime>? lastFertilizedAt,
    Expression<DateTime>? lastPrunedAt,
    Expression<DateTime>? lastMistedAt,
    Expression<bool>? isArchived,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (species != null) 'species': species,
      if (room != null) 'room': room,
      if (lightLevel != null) 'light_level': lightLevel,
      if (waterIntervalDays != null) 'water_interval_days': waterIntervalDays,
      if (fertilizeIntervalDays != null)
        'fertilize_interval_days': fertilizeIntervalDays,
      if (pruneIntervalDays != null) 'prune_interval_days': pruneIntervalDays,
      if (mistIntervalDays != null) 'mist_interval_days': mistIntervalDays,
      if (targetTempC != null) 'target_temp_c': targetTempC,
      if (targetHumidityPct != null) 'target_humidity_pct': targetHumidityPct,
      if (photoPath != null) 'photo_path': photoPath,
      if (notes != null) 'notes': notes,
      if (lastWateredAt != null) 'last_watered_at': lastWateredAt,
      if (lastFertilizedAt != null) 'last_fertilized_at': lastFertilizedAt,
      if (lastPrunedAt != null) 'last_pruned_at': lastPrunedAt,
      if (lastMistedAt != null) 'last_misted_at': lastMistedAt,
      if (isArchived != null) 'is_archived': isArchived,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  PlantsCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<String?>? species,
    Value<String?>? room,
    Value<String>? lightLevel,
    Value<int>? waterIntervalDays,
    Value<int?>? fertilizeIntervalDays,
    Value<int?>? pruneIntervalDays,
    Value<int?>? mistIntervalDays,
    Value<double?>? targetTempC,
    Value<int?>? targetHumidityPct,
    Value<String?>? photoPath,
    Value<String?>? notes,
    Value<DateTime?>? lastWateredAt,
    Value<DateTime?>? lastFertilizedAt,
    Value<DateTime?>? lastPrunedAt,
    Value<DateTime?>? lastMistedAt,
    Value<bool>? isArchived,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
  }) {
    return PlantsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      species: species ?? this.species,
      room: room ?? this.room,
      lightLevel: lightLevel ?? this.lightLevel,
      waterIntervalDays: waterIntervalDays ?? this.waterIntervalDays,
      fertilizeIntervalDays:
          fertilizeIntervalDays ?? this.fertilizeIntervalDays,
      pruneIntervalDays: pruneIntervalDays ?? this.pruneIntervalDays,
      mistIntervalDays: mistIntervalDays ?? this.mistIntervalDays,
      targetTempC: targetTempC ?? this.targetTempC,
      targetHumidityPct: targetHumidityPct ?? this.targetHumidityPct,
      photoPath: photoPath ?? this.photoPath,
      notes: notes ?? this.notes,
      lastWateredAt: lastWateredAt ?? this.lastWateredAt,
      lastFertilizedAt: lastFertilizedAt ?? this.lastFertilizedAt,
      lastPrunedAt: lastPrunedAt ?? this.lastPrunedAt,
      lastMistedAt: lastMistedAt ?? this.lastMistedAt,
      isArchived: isArchived ?? this.isArchived,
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
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (species.present) {
      map['species'] = Variable<String>(species.value);
    }
    if (room.present) {
      map['room'] = Variable<String>(room.value);
    }
    if (lightLevel.present) {
      map['light_level'] = Variable<String>(lightLevel.value);
    }
    if (waterIntervalDays.present) {
      map['water_interval_days'] = Variable<int>(waterIntervalDays.value);
    }
    if (fertilizeIntervalDays.present) {
      map['fertilize_interval_days'] = Variable<int>(
        fertilizeIntervalDays.value,
      );
    }
    if (pruneIntervalDays.present) {
      map['prune_interval_days'] = Variable<int>(pruneIntervalDays.value);
    }
    if (mistIntervalDays.present) {
      map['mist_interval_days'] = Variable<int>(mistIntervalDays.value);
    }
    if (targetTempC.present) {
      map['target_temp_c'] = Variable<double>(targetTempC.value);
    }
    if (targetHumidityPct.present) {
      map['target_humidity_pct'] = Variable<int>(targetHumidityPct.value);
    }
    if (photoPath.present) {
      map['photo_path'] = Variable<String>(photoPath.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (lastWateredAt.present) {
      map['last_watered_at'] = Variable<DateTime>(lastWateredAt.value);
    }
    if (lastFertilizedAt.present) {
      map['last_fertilized_at'] = Variable<DateTime>(lastFertilizedAt.value);
    }
    if (lastPrunedAt.present) {
      map['last_pruned_at'] = Variable<DateTime>(lastPrunedAt.value);
    }
    if (lastMistedAt.present) {
      map['last_misted_at'] = Variable<DateTime>(lastMistedAt.value);
    }
    if (isArchived.present) {
      map['is_archived'] = Variable<bool>(isArchived.value);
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
    return (StringBuffer('PlantsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('species: $species, ')
          ..write('room: $room, ')
          ..write('lightLevel: $lightLevel, ')
          ..write('waterIntervalDays: $waterIntervalDays, ')
          ..write('fertilizeIntervalDays: $fertilizeIntervalDays, ')
          ..write('pruneIntervalDays: $pruneIntervalDays, ')
          ..write('mistIntervalDays: $mistIntervalDays, ')
          ..write('targetTempC: $targetTempC, ')
          ..write('targetHumidityPct: $targetHumidityPct, ')
          ..write('photoPath: $photoPath, ')
          ..write('notes: $notes, ')
          ..write('lastWateredAt: $lastWateredAt, ')
          ..write('lastFertilizedAt: $lastFertilizedAt, ')
          ..write('lastPrunedAt: $lastPrunedAt, ')
          ..write('lastMistedAt: $lastMistedAt, ')
          ..write('isArchived: $isArchived, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $CareSchedulesTable extends CareSchedules
    with TableInfo<$CareSchedulesTable, CareSchedule> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CareSchedulesTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _plantIdMeta = const VerificationMeta(
    'plantId',
  );
  @override
  late final GeneratedColumn<int> plantId = GeneratedColumn<int>(
    'plant_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES plants (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _actionTypeMeta = const VerificationMeta(
    'actionType',
  );
  @override
  late final GeneratedColumn<String> actionType = GeneratedColumn<String>(
    'action_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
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
    requiredDuringInsert: true,
  );
  static const VerificationMeta _lastCompletedAtMeta = const VerificationMeta(
    'lastCompletedAt',
  );
  @override
  late final GeneratedColumn<DateTime> lastCompletedAt =
      GeneratedColumn<DateTime>(
        'last_completed_at',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _nextDueAtMeta = const VerificationMeta(
    'nextDueAt',
  );
  @override
  late final GeneratedColumn<DateTime> nextDueAt = GeneratedColumn<DateTime>(
    'next_due_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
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
  static const VerificationMeta _isEnabledMeta = const VerificationMeta(
    'isEnabled',
  );
  @override
  late final GeneratedColumn<bool> isEnabled = GeneratedColumn<bool>(
    'is_enabled',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_enabled" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    plantId,
    actionType,
    intervalDays,
    lastCompletedAt,
    nextDueAt,
    snoozedUntil,
    isEnabled,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'care_schedules';
  @override
  VerificationContext validateIntegrity(
    Insertable<CareSchedule> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('plant_id')) {
      context.handle(
        _plantIdMeta,
        plantId.isAcceptableOrUnknown(data['plant_id']!, _plantIdMeta),
      );
    } else if (isInserting) {
      context.missing(_plantIdMeta);
    }
    if (data.containsKey('action_type')) {
      context.handle(
        _actionTypeMeta,
        actionType.isAcceptableOrUnknown(data['action_type']!, _actionTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_actionTypeMeta);
    }
    if (data.containsKey('interval_days')) {
      context.handle(
        _intervalDaysMeta,
        intervalDays.isAcceptableOrUnknown(
          data['interval_days']!,
          _intervalDaysMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_intervalDaysMeta);
    }
    if (data.containsKey('last_completed_at')) {
      context.handle(
        _lastCompletedAtMeta,
        lastCompletedAt.isAcceptableOrUnknown(
          data['last_completed_at']!,
          _lastCompletedAtMeta,
        ),
      );
    }
    if (data.containsKey('next_due_at')) {
      context.handle(
        _nextDueAtMeta,
        nextDueAt.isAcceptableOrUnknown(data['next_due_at']!, _nextDueAtMeta),
      );
    } else if (isInserting) {
      context.missing(_nextDueAtMeta);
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
    if (data.containsKey('is_enabled')) {
      context.handle(
        _isEnabledMeta,
        isEnabled.isAcceptableOrUnknown(data['is_enabled']!, _isEnabledMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CareSchedule map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CareSchedule(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      plantId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}plant_id'],
      )!,
      actionType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}action_type'],
      )!,
      intervalDays: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}interval_days'],
      )!,
      lastCompletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}last_completed_at'],
      ),
      nextDueAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}next_due_at'],
      )!,
      snoozedUntil: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}snoozed_until'],
      ),
      isEnabled: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_enabled'],
      )!,
    );
  }

  @override
  $CareSchedulesTable createAlias(String alias) {
    return $CareSchedulesTable(attachedDatabase, alias);
  }
}

class CareSchedule extends DataClass implements Insertable<CareSchedule> {
  final int id;
  final int plantId;
  final String actionType;
  final int intervalDays;
  final DateTime? lastCompletedAt;
  final DateTime nextDueAt;
  final DateTime? snoozedUntil;
  final bool isEnabled;
  const CareSchedule({
    required this.id,
    required this.plantId,
    required this.actionType,
    required this.intervalDays,
    this.lastCompletedAt,
    required this.nextDueAt,
    this.snoozedUntil,
    required this.isEnabled,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['plant_id'] = Variable<int>(plantId);
    map['action_type'] = Variable<String>(actionType);
    map['interval_days'] = Variable<int>(intervalDays);
    if (!nullToAbsent || lastCompletedAt != null) {
      map['last_completed_at'] = Variable<DateTime>(lastCompletedAt);
    }
    map['next_due_at'] = Variable<DateTime>(nextDueAt);
    if (!nullToAbsent || snoozedUntil != null) {
      map['snoozed_until'] = Variable<DateTime>(snoozedUntil);
    }
    map['is_enabled'] = Variable<bool>(isEnabled);
    return map;
  }

  CareSchedulesCompanion toCompanion(bool nullToAbsent) {
    return CareSchedulesCompanion(
      id: Value(id),
      plantId: Value(plantId),
      actionType: Value(actionType),
      intervalDays: Value(intervalDays),
      lastCompletedAt: lastCompletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(lastCompletedAt),
      nextDueAt: Value(nextDueAt),
      snoozedUntil: snoozedUntil == null && nullToAbsent
          ? const Value.absent()
          : Value(snoozedUntil),
      isEnabled: Value(isEnabled),
    );
  }

  factory CareSchedule.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CareSchedule(
      id: serializer.fromJson<int>(json['id']),
      plantId: serializer.fromJson<int>(json['plantId']),
      actionType: serializer.fromJson<String>(json['actionType']),
      intervalDays: serializer.fromJson<int>(json['intervalDays']),
      lastCompletedAt: serializer.fromJson<DateTime?>(json['lastCompletedAt']),
      nextDueAt: serializer.fromJson<DateTime>(json['nextDueAt']),
      snoozedUntil: serializer.fromJson<DateTime?>(json['snoozedUntil']),
      isEnabled: serializer.fromJson<bool>(json['isEnabled']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'plantId': serializer.toJson<int>(plantId),
      'actionType': serializer.toJson<String>(actionType),
      'intervalDays': serializer.toJson<int>(intervalDays),
      'lastCompletedAt': serializer.toJson<DateTime?>(lastCompletedAt),
      'nextDueAt': serializer.toJson<DateTime>(nextDueAt),
      'snoozedUntil': serializer.toJson<DateTime?>(snoozedUntil),
      'isEnabled': serializer.toJson<bool>(isEnabled),
    };
  }

  CareSchedule copyWith({
    int? id,
    int? plantId,
    String? actionType,
    int? intervalDays,
    Value<DateTime?> lastCompletedAt = const Value.absent(),
    DateTime? nextDueAt,
    Value<DateTime?> snoozedUntil = const Value.absent(),
    bool? isEnabled,
  }) => CareSchedule(
    id: id ?? this.id,
    plantId: plantId ?? this.plantId,
    actionType: actionType ?? this.actionType,
    intervalDays: intervalDays ?? this.intervalDays,
    lastCompletedAt: lastCompletedAt.present
        ? lastCompletedAt.value
        : this.lastCompletedAt,
    nextDueAt: nextDueAt ?? this.nextDueAt,
    snoozedUntil: snoozedUntil.present ? snoozedUntil.value : this.snoozedUntil,
    isEnabled: isEnabled ?? this.isEnabled,
  );
  CareSchedule copyWithCompanion(CareSchedulesCompanion data) {
    return CareSchedule(
      id: data.id.present ? data.id.value : this.id,
      plantId: data.plantId.present ? data.plantId.value : this.plantId,
      actionType: data.actionType.present
          ? data.actionType.value
          : this.actionType,
      intervalDays: data.intervalDays.present
          ? data.intervalDays.value
          : this.intervalDays,
      lastCompletedAt: data.lastCompletedAt.present
          ? data.lastCompletedAt.value
          : this.lastCompletedAt,
      nextDueAt: data.nextDueAt.present ? data.nextDueAt.value : this.nextDueAt,
      snoozedUntil: data.snoozedUntil.present
          ? data.snoozedUntil.value
          : this.snoozedUntil,
      isEnabled: data.isEnabled.present ? data.isEnabled.value : this.isEnabled,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CareSchedule(')
          ..write('id: $id, ')
          ..write('plantId: $plantId, ')
          ..write('actionType: $actionType, ')
          ..write('intervalDays: $intervalDays, ')
          ..write('lastCompletedAt: $lastCompletedAt, ')
          ..write('nextDueAt: $nextDueAt, ')
          ..write('snoozedUntil: $snoozedUntil, ')
          ..write('isEnabled: $isEnabled')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    plantId,
    actionType,
    intervalDays,
    lastCompletedAt,
    nextDueAt,
    snoozedUntil,
    isEnabled,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CareSchedule &&
          other.id == this.id &&
          other.plantId == this.plantId &&
          other.actionType == this.actionType &&
          other.intervalDays == this.intervalDays &&
          other.lastCompletedAt == this.lastCompletedAt &&
          other.nextDueAt == this.nextDueAt &&
          other.snoozedUntil == this.snoozedUntil &&
          other.isEnabled == this.isEnabled);
}

class CareSchedulesCompanion extends UpdateCompanion<CareSchedule> {
  final Value<int> id;
  final Value<int> plantId;
  final Value<String> actionType;
  final Value<int> intervalDays;
  final Value<DateTime?> lastCompletedAt;
  final Value<DateTime> nextDueAt;
  final Value<DateTime?> snoozedUntil;
  final Value<bool> isEnabled;
  const CareSchedulesCompanion({
    this.id = const Value.absent(),
    this.plantId = const Value.absent(),
    this.actionType = const Value.absent(),
    this.intervalDays = const Value.absent(),
    this.lastCompletedAt = const Value.absent(),
    this.nextDueAt = const Value.absent(),
    this.snoozedUntil = const Value.absent(),
    this.isEnabled = const Value.absent(),
  });
  CareSchedulesCompanion.insert({
    this.id = const Value.absent(),
    required int plantId,
    required String actionType,
    required int intervalDays,
    this.lastCompletedAt = const Value.absent(),
    required DateTime nextDueAt,
    this.snoozedUntil = const Value.absent(),
    this.isEnabled = const Value.absent(),
  }) : plantId = Value(plantId),
       actionType = Value(actionType),
       intervalDays = Value(intervalDays),
       nextDueAt = Value(nextDueAt);
  static Insertable<CareSchedule> custom({
    Expression<int>? id,
    Expression<int>? plantId,
    Expression<String>? actionType,
    Expression<int>? intervalDays,
    Expression<DateTime>? lastCompletedAt,
    Expression<DateTime>? nextDueAt,
    Expression<DateTime>? snoozedUntil,
    Expression<bool>? isEnabled,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (plantId != null) 'plant_id': plantId,
      if (actionType != null) 'action_type': actionType,
      if (intervalDays != null) 'interval_days': intervalDays,
      if (lastCompletedAt != null) 'last_completed_at': lastCompletedAt,
      if (nextDueAt != null) 'next_due_at': nextDueAt,
      if (snoozedUntil != null) 'snoozed_until': snoozedUntil,
      if (isEnabled != null) 'is_enabled': isEnabled,
    });
  }

  CareSchedulesCompanion copyWith({
    Value<int>? id,
    Value<int>? plantId,
    Value<String>? actionType,
    Value<int>? intervalDays,
    Value<DateTime?>? lastCompletedAt,
    Value<DateTime>? nextDueAt,
    Value<DateTime?>? snoozedUntil,
    Value<bool>? isEnabled,
  }) {
    return CareSchedulesCompanion(
      id: id ?? this.id,
      plantId: plantId ?? this.plantId,
      actionType: actionType ?? this.actionType,
      intervalDays: intervalDays ?? this.intervalDays,
      lastCompletedAt: lastCompletedAt ?? this.lastCompletedAt,
      nextDueAt: nextDueAt ?? this.nextDueAt,
      snoozedUntil: snoozedUntil ?? this.snoozedUntil,
      isEnabled: isEnabled ?? this.isEnabled,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (plantId.present) {
      map['plant_id'] = Variable<int>(plantId.value);
    }
    if (actionType.present) {
      map['action_type'] = Variable<String>(actionType.value);
    }
    if (intervalDays.present) {
      map['interval_days'] = Variable<int>(intervalDays.value);
    }
    if (lastCompletedAt.present) {
      map['last_completed_at'] = Variable<DateTime>(lastCompletedAt.value);
    }
    if (nextDueAt.present) {
      map['next_due_at'] = Variable<DateTime>(nextDueAt.value);
    }
    if (snoozedUntil.present) {
      map['snoozed_until'] = Variable<DateTime>(snoozedUntil.value);
    }
    if (isEnabled.present) {
      map['is_enabled'] = Variable<bool>(isEnabled.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CareSchedulesCompanion(')
          ..write('id: $id, ')
          ..write('plantId: $plantId, ')
          ..write('actionType: $actionType, ')
          ..write('intervalDays: $intervalDays, ')
          ..write('lastCompletedAt: $lastCompletedAt, ')
          ..write('nextDueAt: $nextDueAt, ')
          ..write('snoozedUntil: $snoozedUntil, ')
          ..write('isEnabled: $isEnabled')
          ..write(')'))
        .toString();
  }
}

class $CareLogsTable extends CareLogs with TableInfo<$CareLogsTable, CareLog> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CareLogsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _plantIdMeta = const VerificationMeta(
    'plantId',
  );
  @override
  late final GeneratedColumn<int> plantId = GeneratedColumn<int>(
    'plant_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES plants (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _actionTypeMeta = const VerificationMeta(
    'actionType',
  );
  @override
  late final GeneratedColumn<String> actionType = GeneratedColumn<String>(
    'action_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _performedAtMeta = const VerificationMeta(
    'performedAt',
  );
  @override
  late final GeneratedColumn<DateTime> performedAt = GeneratedColumn<DateTime>(
    'performed_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _wasSkippedMeta = const VerificationMeta(
    'wasSkipped',
  );
  @override
  late final GeneratedColumn<bool> wasSkipped = GeneratedColumn<bool>(
    'was_skipped',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("was_skipped" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _previousDueAtMeta = const VerificationMeta(
    'previousDueAt',
  );
  @override
  late final GeneratedColumn<DateTime> previousDueAt =
      GeneratedColumn<DateTime>(
        'previous_due_at',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _previousLastCompletedAtMeta =
      const VerificationMeta('previousLastCompletedAt');
  @override
  late final GeneratedColumn<DateTime> previousLastCompletedAt =
      GeneratedColumn<DateTime>(
        'previous_last_completed_at',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
      );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    plantId,
    actionType,
    performedAt,
    notes,
    wasSkipped,
    previousDueAt,
    previousLastCompletedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'care_logs';
  @override
  VerificationContext validateIntegrity(
    Insertable<CareLog> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('plant_id')) {
      context.handle(
        _plantIdMeta,
        plantId.isAcceptableOrUnknown(data['plant_id']!, _plantIdMeta),
      );
    } else if (isInserting) {
      context.missing(_plantIdMeta);
    }
    if (data.containsKey('action_type')) {
      context.handle(
        _actionTypeMeta,
        actionType.isAcceptableOrUnknown(data['action_type']!, _actionTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_actionTypeMeta);
    }
    if (data.containsKey('performed_at')) {
      context.handle(
        _performedAtMeta,
        performedAt.isAcceptableOrUnknown(
          data['performed_at']!,
          _performedAtMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_performedAtMeta);
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('was_skipped')) {
      context.handle(
        _wasSkippedMeta,
        wasSkipped.isAcceptableOrUnknown(data['was_skipped']!, _wasSkippedMeta),
      );
    }
    if (data.containsKey('previous_due_at')) {
      context.handle(
        _previousDueAtMeta,
        previousDueAt.isAcceptableOrUnknown(
          data['previous_due_at']!,
          _previousDueAtMeta,
        ),
      );
    }
    if (data.containsKey('previous_last_completed_at')) {
      context.handle(
        _previousLastCompletedAtMeta,
        previousLastCompletedAt.isAcceptableOrUnknown(
          data['previous_last_completed_at']!,
          _previousLastCompletedAtMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CareLog map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CareLog(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      plantId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}plant_id'],
      )!,
      actionType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}action_type'],
      )!,
      performedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}performed_at'],
      )!,
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
      wasSkipped: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}was_skipped'],
      )!,
      previousDueAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}previous_due_at'],
      ),
      previousLastCompletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}previous_last_completed_at'],
      ),
    );
  }

  @override
  $CareLogsTable createAlias(String alias) {
    return $CareLogsTable(attachedDatabase, alias);
  }
}

class CareLog extends DataClass implements Insertable<CareLog> {
  final int id;
  final int plantId;
  final String actionType;
  final DateTime performedAt;
  final String? notes;
  final bool wasSkipped;
  final DateTime? previousDueAt;
  final DateTime? previousLastCompletedAt;
  const CareLog({
    required this.id,
    required this.plantId,
    required this.actionType,
    required this.performedAt,
    this.notes,
    required this.wasSkipped,
    this.previousDueAt,
    this.previousLastCompletedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['plant_id'] = Variable<int>(plantId);
    map['action_type'] = Variable<String>(actionType);
    map['performed_at'] = Variable<DateTime>(performedAt);
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    map['was_skipped'] = Variable<bool>(wasSkipped);
    if (!nullToAbsent || previousDueAt != null) {
      map['previous_due_at'] = Variable<DateTime>(previousDueAt);
    }
    if (!nullToAbsent || previousLastCompletedAt != null) {
      map['previous_last_completed_at'] = Variable<DateTime>(
        previousLastCompletedAt,
      );
    }
    return map;
  }

  CareLogsCompanion toCompanion(bool nullToAbsent) {
    return CareLogsCompanion(
      id: Value(id),
      plantId: Value(plantId),
      actionType: Value(actionType),
      performedAt: Value(performedAt),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
      wasSkipped: Value(wasSkipped),
      previousDueAt: previousDueAt == null && nullToAbsent
          ? const Value.absent()
          : Value(previousDueAt),
      previousLastCompletedAt: previousLastCompletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(previousLastCompletedAt),
    );
  }

  factory CareLog.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CareLog(
      id: serializer.fromJson<int>(json['id']),
      plantId: serializer.fromJson<int>(json['plantId']),
      actionType: serializer.fromJson<String>(json['actionType']),
      performedAt: serializer.fromJson<DateTime>(json['performedAt']),
      notes: serializer.fromJson<String?>(json['notes']),
      wasSkipped: serializer.fromJson<bool>(json['wasSkipped']),
      previousDueAt: serializer.fromJson<DateTime?>(json['previousDueAt']),
      previousLastCompletedAt: serializer.fromJson<DateTime?>(
        json['previousLastCompletedAt'],
      ),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'plantId': serializer.toJson<int>(plantId),
      'actionType': serializer.toJson<String>(actionType),
      'performedAt': serializer.toJson<DateTime>(performedAt),
      'notes': serializer.toJson<String?>(notes),
      'wasSkipped': serializer.toJson<bool>(wasSkipped),
      'previousDueAt': serializer.toJson<DateTime?>(previousDueAt),
      'previousLastCompletedAt': serializer.toJson<DateTime?>(
        previousLastCompletedAt,
      ),
    };
  }

  CareLog copyWith({
    int? id,
    int? plantId,
    String? actionType,
    DateTime? performedAt,
    Value<String?> notes = const Value.absent(),
    bool? wasSkipped,
    Value<DateTime?> previousDueAt = const Value.absent(),
    Value<DateTime?> previousLastCompletedAt = const Value.absent(),
  }) => CareLog(
    id: id ?? this.id,
    plantId: plantId ?? this.plantId,
    actionType: actionType ?? this.actionType,
    performedAt: performedAt ?? this.performedAt,
    notes: notes.present ? notes.value : this.notes,
    wasSkipped: wasSkipped ?? this.wasSkipped,
    previousDueAt: previousDueAt.present
        ? previousDueAt.value
        : this.previousDueAt,
    previousLastCompletedAt: previousLastCompletedAt.present
        ? previousLastCompletedAt.value
        : this.previousLastCompletedAt,
  );
  CareLog copyWithCompanion(CareLogsCompanion data) {
    return CareLog(
      id: data.id.present ? data.id.value : this.id,
      plantId: data.plantId.present ? data.plantId.value : this.plantId,
      actionType: data.actionType.present
          ? data.actionType.value
          : this.actionType,
      performedAt: data.performedAt.present
          ? data.performedAt.value
          : this.performedAt,
      notes: data.notes.present ? data.notes.value : this.notes,
      wasSkipped: data.wasSkipped.present
          ? data.wasSkipped.value
          : this.wasSkipped,
      previousDueAt: data.previousDueAt.present
          ? data.previousDueAt.value
          : this.previousDueAt,
      previousLastCompletedAt: data.previousLastCompletedAt.present
          ? data.previousLastCompletedAt.value
          : this.previousLastCompletedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CareLog(')
          ..write('id: $id, ')
          ..write('plantId: $plantId, ')
          ..write('actionType: $actionType, ')
          ..write('performedAt: $performedAt, ')
          ..write('notes: $notes, ')
          ..write('wasSkipped: $wasSkipped, ')
          ..write('previousDueAt: $previousDueAt, ')
          ..write('previousLastCompletedAt: $previousLastCompletedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    plantId,
    actionType,
    performedAt,
    notes,
    wasSkipped,
    previousDueAt,
    previousLastCompletedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CareLog &&
          other.id == this.id &&
          other.plantId == this.plantId &&
          other.actionType == this.actionType &&
          other.performedAt == this.performedAt &&
          other.notes == this.notes &&
          other.wasSkipped == this.wasSkipped &&
          other.previousDueAt == this.previousDueAt &&
          other.previousLastCompletedAt == this.previousLastCompletedAt);
}

class CareLogsCompanion extends UpdateCompanion<CareLog> {
  final Value<int> id;
  final Value<int> plantId;
  final Value<String> actionType;
  final Value<DateTime> performedAt;
  final Value<String?> notes;
  final Value<bool> wasSkipped;
  final Value<DateTime?> previousDueAt;
  final Value<DateTime?> previousLastCompletedAt;
  const CareLogsCompanion({
    this.id = const Value.absent(),
    this.plantId = const Value.absent(),
    this.actionType = const Value.absent(),
    this.performedAt = const Value.absent(),
    this.notes = const Value.absent(),
    this.wasSkipped = const Value.absent(),
    this.previousDueAt = const Value.absent(),
    this.previousLastCompletedAt = const Value.absent(),
  });
  CareLogsCompanion.insert({
    this.id = const Value.absent(),
    required int plantId,
    required String actionType,
    required DateTime performedAt,
    this.notes = const Value.absent(),
    this.wasSkipped = const Value.absent(),
    this.previousDueAt = const Value.absent(),
    this.previousLastCompletedAt = const Value.absent(),
  }) : plantId = Value(plantId),
       actionType = Value(actionType),
       performedAt = Value(performedAt);
  static Insertable<CareLog> custom({
    Expression<int>? id,
    Expression<int>? plantId,
    Expression<String>? actionType,
    Expression<DateTime>? performedAt,
    Expression<String>? notes,
    Expression<bool>? wasSkipped,
    Expression<DateTime>? previousDueAt,
    Expression<DateTime>? previousLastCompletedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (plantId != null) 'plant_id': plantId,
      if (actionType != null) 'action_type': actionType,
      if (performedAt != null) 'performed_at': performedAt,
      if (notes != null) 'notes': notes,
      if (wasSkipped != null) 'was_skipped': wasSkipped,
      if (previousDueAt != null) 'previous_due_at': previousDueAt,
      if (previousLastCompletedAt != null)
        'previous_last_completed_at': previousLastCompletedAt,
    });
  }

  CareLogsCompanion copyWith({
    Value<int>? id,
    Value<int>? plantId,
    Value<String>? actionType,
    Value<DateTime>? performedAt,
    Value<String?>? notes,
    Value<bool>? wasSkipped,
    Value<DateTime?>? previousDueAt,
    Value<DateTime?>? previousLastCompletedAt,
  }) {
    return CareLogsCompanion(
      id: id ?? this.id,
      plantId: plantId ?? this.plantId,
      actionType: actionType ?? this.actionType,
      performedAt: performedAt ?? this.performedAt,
      notes: notes ?? this.notes,
      wasSkipped: wasSkipped ?? this.wasSkipped,
      previousDueAt: previousDueAt ?? this.previousDueAt,
      previousLastCompletedAt:
          previousLastCompletedAt ?? this.previousLastCompletedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (plantId.present) {
      map['plant_id'] = Variable<int>(plantId.value);
    }
    if (actionType.present) {
      map['action_type'] = Variable<String>(actionType.value);
    }
    if (performedAt.present) {
      map['performed_at'] = Variable<DateTime>(performedAt.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (wasSkipped.present) {
      map['was_skipped'] = Variable<bool>(wasSkipped.value);
    }
    if (previousDueAt.present) {
      map['previous_due_at'] = Variable<DateTime>(previousDueAt.value);
    }
    if (previousLastCompletedAt.present) {
      map['previous_last_completed_at'] = Variable<DateTime>(
        previousLastCompletedAt.value,
      );
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CareLogsCompanion(')
          ..write('id: $id, ')
          ..write('plantId: $plantId, ')
          ..write('actionType: $actionType, ')
          ..write('performedAt: $performedAt, ')
          ..write('notes: $notes, ')
          ..write('wasSkipped: $wasSkipped, ')
          ..write('previousDueAt: $previousDueAt, ')
          ..write('previousLastCompletedAt: $previousLastCompletedAt')
          ..write(')'))
        .toString();
  }
}

class $GrowthNotesTable extends GrowthNotes
    with TableInfo<$GrowthNotesTable, GrowthNote> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $GrowthNotesTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _plantIdMeta = const VerificationMeta(
    'plantId',
  );
  @override
  late final GeneratedColumn<int> plantId = GeneratedColumn<int>(
    'plant_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES plants (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _recordedAtMeta = const VerificationMeta(
    'recordedAt',
  );
  @override
  late final GeneratedColumn<DateTime> recordedAt = GeneratedColumn<DateTime>(
    'recorded_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _heightCmMeta = const VerificationMeta(
    'heightCm',
  );
  @override
  late final GeneratedColumn<double> heightCm = GeneratedColumn<double>(
    'height_cm',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _leafCountMeta = const VerificationMeta(
    'leafCount',
  );
  @override
  late final GeneratedColumn<int> leafCount = GeneratedColumn<int>(
    'leaf_count',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
    'note',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    plantId,
    recordedAt,
    heightCm,
    leafCount,
    note,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'growth_notes';
  @override
  VerificationContext validateIntegrity(
    Insertable<GrowthNote> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('plant_id')) {
      context.handle(
        _plantIdMeta,
        plantId.isAcceptableOrUnknown(data['plant_id']!, _plantIdMeta),
      );
    } else if (isInserting) {
      context.missing(_plantIdMeta);
    }
    if (data.containsKey('recorded_at')) {
      context.handle(
        _recordedAtMeta,
        recordedAt.isAcceptableOrUnknown(data['recorded_at']!, _recordedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_recordedAtMeta);
    }
    if (data.containsKey('height_cm')) {
      context.handle(
        _heightCmMeta,
        heightCm.isAcceptableOrUnknown(data['height_cm']!, _heightCmMeta),
      );
    }
    if (data.containsKey('leaf_count')) {
      context.handle(
        _leafCountMeta,
        leafCount.isAcceptableOrUnknown(data['leaf_count']!, _leafCountMeta),
      );
    }
    if (data.containsKey('note')) {
      context.handle(
        _noteMeta,
        note.isAcceptableOrUnknown(data['note']!, _noteMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  GrowthNote map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return GrowthNote(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      plantId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}plant_id'],
      )!,
      recordedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}recorded_at'],
      )!,
      heightCm: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}height_cm'],
      ),
      leafCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}leaf_count'],
      ),
      note: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}note'],
      ),
    );
  }

  @override
  $GrowthNotesTable createAlias(String alias) {
    return $GrowthNotesTable(attachedDatabase, alias);
  }
}

class GrowthNote extends DataClass implements Insertable<GrowthNote> {
  final int id;
  final int plantId;
  final DateTime recordedAt;
  final double? heightCm;
  final int? leafCount;
  final String? note;
  const GrowthNote({
    required this.id,
    required this.plantId,
    required this.recordedAt,
    this.heightCm,
    this.leafCount,
    this.note,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['plant_id'] = Variable<int>(plantId);
    map['recorded_at'] = Variable<DateTime>(recordedAt);
    if (!nullToAbsent || heightCm != null) {
      map['height_cm'] = Variable<double>(heightCm);
    }
    if (!nullToAbsent || leafCount != null) {
      map['leaf_count'] = Variable<int>(leafCount);
    }
    if (!nullToAbsent || note != null) {
      map['note'] = Variable<String>(note);
    }
    return map;
  }

  GrowthNotesCompanion toCompanion(bool nullToAbsent) {
    return GrowthNotesCompanion(
      id: Value(id),
      plantId: Value(plantId),
      recordedAt: Value(recordedAt),
      heightCm: heightCm == null && nullToAbsent
          ? const Value.absent()
          : Value(heightCm),
      leafCount: leafCount == null && nullToAbsent
          ? const Value.absent()
          : Value(leafCount),
      note: note == null && nullToAbsent ? const Value.absent() : Value(note),
    );
  }

  factory GrowthNote.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return GrowthNote(
      id: serializer.fromJson<int>(json['id']),
      plantId: serializer.fromJson<int>(json['plantId']),
      recordedAt: serializer.fromJson<DateTime>(json['recordedAt']),
      heightCm: serializer.fromJson<double?>(json['heightCm']),
      leafCount: serializer.fromJson<int?>(json['leafCount']),
      note: serializer.fromJson<String?>(json['note']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'plantId': serializer.toJson<int>(plantId),
      'recordedAt': serializer.toJson<DateTime>(recordedAt),
      'heightCm': serializer.toJson<double?>(heightCm),
      'leafCount': serializer.toJson<int?>(leafCount),
      'note': serializer.toJson<String?>(note),
    };
  }

  GrowthNote copyWith({
    int? id,
    int? plantId,
    DateTime? recordedAt,
    Value<double?> heightCm = const Value.absent(),
    Value<int?> leafCount = const Value.absent(),
    Value<String?> note = const Value.absent(),
  }) => GrowthNote(
    id: id ?? this.id,
    plantId: plantId ?? this.plantId,
    recordedAt: recordedAt ?? this.recordedAt,
    heightCm: heightCm.present ? heightCm.value : this.heightCm,
    leafCount: leafCount.present ? leafCount.value : this.leafCount,
    note: note.present ? note.value : this.note,
  );
  GrowthNote copyWithCompanion(GrowthNotesCompanion data) {
    return GrowthNote(
      id: data.id.present ? data.id.value : this.id,
      plantId: data.plantId.present ? data.plantId.value : this.plantId,
      recordedAt: data.recordedAt.present
          ? data.recordedAt.value
          : this.recordedAt,
      heightCm: data.heightCm.present ? data.heightCm.value : this.heightCm,
      leafCount: data.leafCount.present ? data.leafCount.value : this.leafCount,
      note: data.note.present ? data.note.value : this.note,
    );
  }

  @override
  String toString() {
    return (StringBuffer('GrowthNote(')
          ..write('id: $id, ')
          ..write('plantId: $plantId, ')
          ..write('recordedAt: $recordedAt, ')
          ..write('heightCm: $heightCm, ')
          ..write('leafCount: $leafCount, ')
          ..write('note: $note')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, plantId, recordedAt, heightCm, leafCount, note);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is GrowthNote &&
          other.id == this.id &&
          other.plantId == this.plantId &&
          other.recordedAt == this.recordedAt &&
          other.heightCm == this.heightCm &&
          other.leafCount == this.leafCount &&
          other.note == this.note);
}

class GrowthNotesCompanion extends UpdateCompanion<GrowthNote> {
  final Value<int> id;
  final Value<int> plantId;
  final Value<DateTime> recordedAt;
  final Value<double?> heightCm;
  final Value<int?> leafCount;
  final Value<String?> note;
  const GrowthNotesCompanion({
    this.id = const Value.absent(),
    this.plantId = const Value.absent(),
    this.recordedAt = const Value.absent(),
    this.heightCm = const Value.absent(),
    this.leafCount = const Value.absent(),
    this.note = const Value.absent(),
  });
  GrowthNotesCompanion.insert({
    this.id = const Value.absent(),
    required int plantId,
    required DateTime recordedAt,
    this.heightCm = const Value.absent(),
    this.leafCount = const Value.absent(),
    this.note = const Value.absent(),
  }) : plantId = Value(plantId),
       recordedAt = Value(recordedAt);
  static Insertable<GrowthNote> custom({
    Expression<int>? id,
    Expression<int>? plantId,
    Expression<DateTime>? recordedAt,
    Expression<double>? heightCm,
    Expression<int>? leafCount,
    Expression<String>? note,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (plantId != null) 'plant_id': plantId,
      if (recordedAt != null) 'recorded_at': recordedAt,
      if (heightCm != null) 'height_cm': heightCm,
      if (leafCount != null) 'leaf_count': leafCount,
      if (note != null) 'note': note,
    });
  }

  GrowthNotesCompanion copyWith({
    Value<int>? id,
    Value<int>? plantId,
    Value<DateTime>? recordedAt,
    Value<double?>? heightCm,
    Value<int?>? leafCount,
    Value<String?>? note,
  }) {
    return GrowthNotesCompanion(
      id: id ?? this.id,
      plantId: plantId ?? this.plantId,
      recordedAt: recordedAt ?? this.recordedAt,
      heightCm: heightCm ?? this.heightCm,
      leafCount: leafCount ?? this.leafCount,
      note: note ?? this.note,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (plantId.present) {
      map['plant_id'] = Variable<int>(plantId.value);
    }
    if (recordedAt.present) {
      map['recorded_at'] = Variable<DateTime>(recordedAt.value);
    }
    if (heightCm.present) {
      map['height_cm'] = Variable<double>(heightCm.value);
    }
    if (leafCount.present) {
      map['leaf_count'] = Variable<int>(leafCount.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('GrowthNotesCompanion(')
          ..write('id: $id, ')
          ..write('plantId: $plantId, ')
          ..write('recordedAt: $recordedAt, ')
          ..write('heightCm: $heightCm, ')
          ..write('leafCount: $leafCount, ')
          ..write('note: $note')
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
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _themeModeMeta = const VerificationMeta(
    'themeMode',
  );
  @override
  late final GeneratedColumn<String> themeMode = GeneratedColumn<String>(
    'theme_mode',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('system'),
  );
  static const VerificationMeta _unitSystemMeta = const VerificationMeta(
    'unitSystem',
  );
  @override
  late final GeneratedColumn<String> unitSystem = GeneratedColumn<String>(
    'unit_system',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('metric'),
  );
  static const VerificationMeta _notificationsEnabledMeta =
      const VerificationMeta('notificationsEnabled');
  @override
  late final GeneratedColumn<bool> notificationsEnabled = GeneratedColumn<bool>(
    'notifications_enabled',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("notifications_enabled" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _reminderHourMeta = const VerificationMeta(
    'reminderHour',
  );
  @override
  late final GeneratedColumn<int> reminderHour = GeneratedColumn<int>(
    'reminder_hour',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(9),
  );
  static const VerificationMeta _reminderMinuteMeta = const VerificationMeta(
    'reminderMinute',
  );
  @override
  late final GeneratedColumn<int> reminderMinute = GeneratedColumn<int>(
    'reminder_minute',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _onboardingCompletedMeta =
      const VerificationMeta('onboardingCompleted');
  @override
  late final GeneratedColumn<bool> onboardingCompleted = GeneratedColumn<bool>(
    'onboarding_completed',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("onboarding_completed" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _defaultGreetingNameMeta =
      const VerificationMeta('defaultGreetingName');
  @override
  late final GeneratedColumn<String> defaultGreetingName =
      GeneratedColumn<String>(
        'default_greeting_name',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _quietHoursEnabledMeta = const VerificationMeta(
    'quietHoursEnabled',
  );
  @override
  late final GeneratedColumn<bool> quietHoursEnabled = GeneratedColumn<bool>(
    'quiet_hours_enabled',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("quiet_hours_enabled" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _quietStartHourMeta = const VerificationMeta(
    'quietStartHour',
  );
  @override
  late final GeneratedColumn<int> quietStartHour = GeneratedColumn<int>(
    'quiet_start_hour',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(22),
  );
  static const VerificationMeta _quietStartMinuteMeta = const VerificationMeta(
    'quietStartMinute',
  );
  @override
  late final GeneratedColumn<int> quietStartMinute = GeneratedColumn<int>(
    'quiet_start_minute',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _quietEndHourMeta = const VerificationMeta(
    'quietEndHour',
  );
  @override
  late final GeneratedColumn<int> quietEndHour = GeneratedColumn<int>(
    'quiet_end_hour',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(7),
  );
  static const VerificationMeta _quietEndMinuteMeta = const VerificationMeta(
    'quietEndMinute',
  );
  @override
  late final GeneratedColumn<int> quietEndMinute = GeneratedColumn<int>(
    'quiet_end_minute',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _digestEnabledMeta = const VerificationMeta(
    'digestEnabled',
  );
  @override
  late final GeneratedColumn<bool> digestEnabled = GeneratedColumn<bool>(
    'digest_enabled',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("digest_enabled" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _hemisphereMeta = const VerificationMeta(
    'hemisphere',
  );
  @override
  late final GeneratedColumn<String> hemisphere = GeneratedColumn<String>(
    'hemisphere',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('northern'),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    themeMode,
    unitSystem,
    notificationsEnabled,
    reminderHour,
    reminderMinute,
    onboardingCompleted,
    defaultGreetingName,
    quietHoursEnabled,
    quietStartHour,
    quietStartMinute,
    quietEndHour,
    quietEndMinute,
    digestEnabled,
    hemisphere,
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
    if (data.containsKey('theme_mode')) {
      context.handle(
        _themeModeMeta,
        themeMode.isAcceptableOrUnknown(data['theme_mode']!, _themeModeMeta),
      );
    }
    if (data.containsKey('unit_system')) {
      context.handle(
        _unitSystemMeta,
        unitSystem.isAcceptableOrUnknown(data['unit_system']!, _unitSystemMeta),
      );
    }
    if (data.containsKey('notifications_enabled')) {
      context.handle(
        _notificationsEnabledMeta,
        notificationsEnabled.isAcceptableOrUnknown(
          data['notifications_enabled']!,
          _notificationsEnabledMeta,
        ),
      );
    }
    if (data.containsKey('reminder_hour')) {
      context.handle(
        _reminderHourMeta,
        reminderHour.isAcceptableOrUnknown(
          data['reminder_hour']!,
          _reminderHourMeta,
        ),
      );
    }
    if (data.containsKey('reminder_minute')) {
      context.handle(
        _reminderMinuteMeta,
        reminderMinute.isAcceptableOrUnknown(
          data['reminder_minute']!,
          _reminderMinuteMeta,
        ),
      );
    }
    if (data.containsKey('onboarding_completed')) {
      context.handle(
        _onboardingCompletedMeta,
        onboardingCompleted.isAcceptableOrUnknown(
          data['onboarding_completed']!,
          _onboardingCompletedMeta,
        ),
      );
    }
    if (data.containsKey('default_greeting_name')) {
      context.handle(
        _defaultGreetingNameMeta,
        defaultGreetingName.isAcceptableOrUnknown(
          data['default_greeting_name']!,
          _defaultGreetingNameMeta,
        ),
      );
    }
    if (data.containsKey('quiet_hours_enabled')) {
      context.handle(
        _quietHoursEnabledMeta,
        quietHoursEnabled.isAcceptableOrUnknown(
          data['quiet_hours_enabled']!,
          _quietHoursEnabledMeta,
        ),
      );
    }
    if (data.containsKey('quiet_start_hour')) {
      context.handle(
        _quietStartHourMeta,
        quietStartHour.isAcceptableOrUnknown(
          data['quiet_start_hour']!,
          _quietStartHourMeta,
        ),
      );
    }
    if (data.containsKey('quiet_start_minute')) {
      context.handle(
        _quietStartMinuteMeta,
        quietStartMinute.isAcceptableOrUnknown(
          data['quiet_start_minute']!,
          _quietStartMinuteMeta,
        ),
      );
    }
    if (data.containsKey('quiet_end_hour')) {
      context.handle(
        _quietEndHourMeta,
        quietEndHour.isAcceptableOrUnknown(
          data['quiet_end_hour']!,
          _quietEndHourMeta,
        ),
      );
    }
    if (data.containsKey('quiet_end_minute')) {
      context.handle(
        _quietEndMinuteMeta,
        quietEndMinute.isAcceptableOrUnknown(
          data['quiet_end_minute']!,
          _quietEndMinuteMeta,
        ),
      );
    }
    if (data.containsKey('digest_enabled')) {
      context.handle(
        _digestEnabledMeta,
        digestEnabled.isAcceptableOrUnknown(
          data['digest_enabled']!,
          _digestEnabledMeta,
        ),
      );
    }
    if (data.containsKey('hemisphere')) {
      context.handle(
        _hemisphereMeta,
        hemisphere.isAcceptableOrUnknown(data['hemisphere']!, _hemisphereMeta),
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
      themeMode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}theme_mode'],
      )!,
      unitSystem: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}unit_system'],
      )!,
      notificationsEnabled: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}notifications_enabled'],
      )!,
      reminderHour: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}reminder_hour'],
      )!,
      reminderMinute: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}reminder_minute'],
      )!,
      onboardingCompleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}onboarding_completed'],
      )!,
      defaultGreetingName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}default_greeting_name'],
      ),
      quietHoursEnabled: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}quiet_hours_enabled'],
      )!,
      quietStartHour: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}quiet_start_hour'],
      )!,
      quietStartMinute: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}quiet_start_minute'],
      )!,
      quietEndHour: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}quiet_end_hour'],
      )!,
      quietEndMinute: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}quiet_end_minute'],
      )!,
      digestEnabled: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}digest_enabled'],
      )!,
      hemisphere: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}hemisphere'],
      )!,
    );
  }

  @override
  $AppSettingsTable createAlias(String alias) {
    return $AppSettingsTable(attachedDatabase, alias);
  }
}

class AppSetting extends DataClass implements Insertable<AppSetting> {
  final int id;
  final String themeMode;
  final String unitSystem;
  final bool notificationsEnabled;
  final int reminderHour;
  final int reminderMinute;
  final bool onboardingCompleted;
  final String? defaultGreetingName;
  final bool quietHoursEnabled;
  final int quietStartHour;
  final int quietStartMinute;
  final int quietEndHour;
  final int quietEndMinute;
  final bool digestEnabled;
  final String hemisphere;
  const AppSetting({
    required this.id,
    required this.themeMode,
    required this.unitSystem,
    required this.notificationsEnabled,
    required this.reminderHour,
    required this.reminderMinute,
    required this.onboardingCompleted,
    this.defaultGreetingName,
    required this.quietHoursEnabled,
    required this.quietStartHour,
    required this.quietStartMinute,
    required this.quietEndHour,
    required this.quietEndMinute,
    required this.digestEnabled,
    required this.hemisphere,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['theme_mode'] = Variable<String>(themeMode);
    map['unit_system'] = Variable<String>(unitSystem);
    map['notifications_enabled'] = Variable<bool>(notificationsEnabled);
    map['reminder_hour'] = Variable<int>(reminderHour);
    map['reminder_minute'] = Variable<int>(reminderMinute);
    map['onboarding_completed'] = Variable<bool>(onboardingCompleted);
    if (!nullToAbsent || defaultGreetingName != null) {
      map['default_greeting_name'] = Variable<String>(defaultGreetingName);
    }
    map['quiet_hours_enabled'] = Variable<bool>(quietHoursEnabled);
    map['quiet_start_hour'] = Variable<int>(quietStartHour);
    map['quiet_start_minute'] = Variable<int>(quietStartMinute);
    map['quiet_end_hour'] = Variable<int>(quietEndHour);
    map['quiet_end_minute'] = Variable<int>(quietEndMinute);
    map['digest_enabled'] = Variable<bool>(digestEnabled);
    map['hemisphere'] = Variable<String>(hemisphere);
    return map;
  }

  AppSettingsCompanion toCompanion(bool nullToAbsent) {
    return AppSettingsCompanion(
      id: Value(id),
      themeMode: Value(themeMode),
      unitSystem: Value(unitSystem),
      notificationsEnabled: Value(notificationsEnabled),
      reminderHour: Value(reminderHour),
      reminderMinute: Value(reminderMinute),
      onboardingCompleted: Value(onboardingCompleted),
      defaultGreetingName: defaultGreetingName == null && nullToAbsent
          ? const Value.absent()
          : Value(defaultGreetingName),
      quietHoursEnabled: Value(quietHoursEnabled),
      quietStartHour: Value(quietStartHour),
      quietStartMinute: Value(quietStartMinute),
      quietEndHour: Value(quietEndHour),
      quietEndMinute: Value(quietEndMinute),
      digestEnabled: Value(digestEnabled),
      hemisphere: Value(hemisphere),
    );
  }

  factory AppSetting.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AppSetting(
      id: serializer.fromJson<int>(json['id']),
      themeMode: serializer.fromJson<String>(json['themeMode']),
      unitSystem: serializer.fromJson<String>(json['unitSystem']),
      notificationsEnabled: serializer.fromJson<bool>(
        json['notificationsEnabled'],
      ),
      reminderHour: serializer.fromJson<int>(json['reminderHour']),
      reminderMinute: serializer.fromJson<int>(json['reminderMinute']),
      onboardingCompleted: serializer.fromJson<bool>(
        json['onboardingCompleted'],
      ),
      defaultGreetingName: serializer.fromJson<String?>(
        json['defaultGreetingName'],
      ),
      quietHoursEnabled: serializer.fromJson<bool>(json['quietHoursEnabled']),
      quietStartHour: serializer.fromJson<int>(json['quietStartHour']),
      quietStartMinute: serializer.fromJson<int>(json['quietStartMinute']),
      quietEndHour: serializer.fromJson<int>(json['quietEndHour']),
      quietEndMinute: serializer.fromJson<int>(json['quietEndMinute']),
      digestEnabled: serializer.fromJson<bool>(json['digestEnabled']),
      hemisphere: serializer.fromJson<String>(json['hemisphere']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'themeMode': serializer.toJson<String>(themeMode),
      'unitSystem': serializer.toJson<String>(unitSystem),
      'notificationsEnabled': serializer.toJson<bool>(notificationsEnabled),
      'reminderHour': serializer.toJson<int>(reminderHour),
      'reminderMinute': serializer.toJson<int>(reminderMinute),
      'onboardingCompleted': serializer.toJson<bool>(onboardingCompleted),
      'defaultGreetingName': serializer.toJson<String?>(defaultGreetingName),
      'quietHoursEnabled': serializer.toJson<bool>(quietHoursEnabled),
      'quietStartHour': serializer.toJson<int>(quietStartHour),
      'quietStartMinute': serializer.toJson<int>(quietStartMinute),
      'quietEndHour': serializer.toJson<int>(quietEndHour),
      'quietEndMinute': serializer.toJson<int>(quietEndMinute),
      'digestEnabled': serializer.toJson<bool>(digestEnabled),
      'hemisphere': serializer.toJson<String>(hemisphere),
    };
  }

  AppSetting copyWith({
    int? id,
    String? themeMode,
    String? unitSystem,
    bool? notificationsEnabled,
    int? reminderHour,
    int? reminderMinute,
    bool? onboardingCompleted,
    Value<String?> defaultGreetingName = const Value.absent(),
    bool? quietHoursEnabled,
    int? quietStartHour,
    int? quietStartMinute,
    int? quietEndHour,
    int? quietEndMinute,
    bool? digestEnabled,
    String? hemisphere,
  }) => AppSetting(
    id: id ?? this.id,
    themeMode: themeMode ?? this.themeMode,
    unitSystem: unitSystem ?? this.unitSystem,
    notificationsEnabled: notificationsEnabled ?? this.notificationsEnabled,
    reminderHour: reminderHour ?? this.reminderHour,
    reminderMinute: reminderMinute ?? this.reminderMinute,
    onboardingCompleted: onboardingCompleted ?? this.onboardingCompleted,
    defaultGreetingName: defaultGreetingName.present
        ? defaultGreetingName.value
        : this.defaultGreetingName,
    quietHoursEnabled: quietHoursEnabled ?? this.quietHoursEnabled,
    quietStartHour: quietStartHour ?? this.quietStartHour,
    quietStartMinute: quietStartMinute ?? this.quietStartMinute,
    quietEndHour: quietEndHour ?? this.quietEndHour,
    quietEndMinute: quietEndMinute ?? this.quietEndMinute,
    digestEnabled: digestEnabled ?? this.digestEnabled,
    hemisphere: hemisphere ?? this.hemisphere,
  );
  AppSetting copyWithCompanion(AppSettingsCompanion data) {
    return AppSetting(
      id: data.id.present ? data.id.value : this.id,
      themeMode: data.themeMode.present ? data.themeMode.value : this.themeMode,
      unitSystem: data.unitSystem.present
          ? data.unitSystem.value
          : this.unitSystem,
      notificationsEnabled: data.notificationsEnabled.present
          ? data.notificationsEnabled.value
          : this.notificationsEnabled,
      reminderHour: data.reminderHour.present
          ? data.reminderHour.value
          : this.reminderHour,
      reminderMinute: data.reminderMinute.present
          ? data.reminderMinute.value
          : this.reminderMinute,
      onboardingCompleted: data.onboardingCompleted.present
          ? data.onboardingCompleted.value
          : this.onboardingCompleted,
      defaultGreetingName: data.defaultGreetingName.present
          ? data.defaultGreetingName.value
          : this.defaultGreetingName,
      quietHoursEnabled: data.quietHoursEnabled.present
          ? data.quietHoursEnabled.value
          : this.quietHoursEnabled,
      quietStartHour: data.quietStartHour.present
          ? data.quietStartHour.value
          : this.quietStartHour,
      quietStartMinute: data.quietStartMinute.present
          ? data.quietStartMinute.value
          : this.quietStartMinute,
      quietEndHour: data.quietEndHour.present
          ? data.quietEndHour.value
          : this.quietEndHour,
      quietEndMinute: data.quietEndMinute.present
          ? data.quietEndMinute.value
          : this.quietEndMinute,
      digestEnabled: data.digestEnabled.present
          ? data.digestEnabled.value
          : this.digestEnabled,
      hemisphere: data.hemisphere.present
          ? data.hemisphere.value
          : this.hemisphere,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AppSetting(')
          ..write('id: $id, ')
          ..write('themeMode: $themeMode, ')
          ..write('unitSystem: $unitSystem, ')
          ..write('notificationsEnabled: $notificationsEnabled, ')
          ..write('reminderHour: $reminderHour, ')
          ..write('reminderMinute: $reminderMinute, ')
          ..write('onboardingCompleted: $onboardingCompleted, ')
          ..write('defaultGreetingName: $defaultGreetingName, ')
          ..write('quietHoursEnabled: $quietHoursEnabled, ')
          ..write('quietStartHour: $quietStartHour, ')
          ..write('quietStartMinute: $quietStartMinute, ')
          ..write('quietEndHour: $quietEndHour, ')
          ..write('quietEndMinute: $quietEndMinute, ')
          ..write('digestEnabled: $digestEnabled, ')
          ..write('hemisphere: $hemisphere')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    themeMode,
    unitSystem,
    notificationsEnabled,
    reminderHour,
    reminderMinute,
    onboardingCompleted,
    defaultGreetingName,
    quietHoursEnabled,
    quietStartHour,
    quietStartMinute,
    quietEndHour,
    quietEndMinute,
    digestEnabled,
    hemisphere,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AppSetting &&
          other.id == this.id &&
          other.themeMode == this.themeMode &&
          other.unitSystem == this.unitSystem &&
          other.notificationsEnabled == this.notificationsEnabled &&
          other.reminderHour == this.reminderHour &&
          other.reminderMinute == this.reminderMinute &&
          other.onboardingCompleted == this.onboardingCompleted &&
          other.defaultGreetingName == this.defaultGreetingName &&
          other.quietHoursEnabled == this.quietHoursEnabled &&
          other.quietStartHour == this.quietStartHour &&
          other.quietStartMinute == this.quietStartMinute &&
          other.quietEndHour == this.quietEndHour &&
          other.quietEndMinute == this.quietEndMinute &&
          other.digestEnabled == this.digestEnabled &&
          other.hemisphere == this.hemisphere);
}

class AppSettingsCompanion extends UpdateCompanion<AppSetting> {
  final Value<int> id;
  final Value<String> themeMode;
  final Value<String> unitSystem;
  final Value<bool> notificationsEnabled;
  final Value<int> reminderHour;
  final Value<int> reminderMinute;
  final Value<bool> onboardingCompleted;
  final Value<String?> defaultGreetingName;
  final Value<bool> quietHoursEnabled;
  final Value<int> quietStartHour;
  final Value<int> quietStartMinute;
  final Value<int> quietEndHour;
  final Value<int> quietEndMinute;
  final Value<bool> digestEnabled;
  final Value<String> hemisphere;
  const AppSettingsCompanion({
    this.id = const Value.absent(),
    this.themeMode = const Value.absent(),
    this.unitSystem = const Value.absent(),
    this.notificationsEnabled = const Value.absent(),
    this.reminderHour = const Value.absent(),
    this.reminderMinute = const Value.absent(),
    this.onboardingCompleted = const Value.absent(),
    this.defaultGreetingName = const Value.absent(),
    this.quietHoursEnabled = const Value.absent(),
    this.quietStartHour = const Value.absent(),
    this.quietStartMinute = const Value.absent(),
    this.quietEndHour = const Value.absent(),
    this.quietEndMinute = const Value.absent(),
    this.digestEnabled = const Value.absent(),
    this.hemisphere = const Value.absent(),
  });
  AppSettingsCompanion.insert({
    this.id = const Value.absent(),
    this.themeMode = const Value.absent(),
    this.unitSystem = const Value.absent(),
    this.notificationsEnabled = const Value.absent(),
    this.reminderHour = const Value.absent(),
    this.reminderMinute = const Value.absent(),
    this.onboardingCompleted = const Value.absent(),
    this.defaultGreetingName = const Value.absent(),
    this.quietHoursEnabled = const Value.absent(),
    this.quietStartHour = const Value.absent(),
    this.quietStartMinute = const Value.absent(),
    this.quietEndHour = const Value.absent(),
    this.quietEndMinute = const Value.absent(),
    this.digestEnabled = const Value.absent(),
    this.hemisphere = const Value.absent(),
  });
  static Insertable<AppSetting> custom({
    Expression<int>? id,
    Expression<String>? themeMode,
    Expression<String>? unitSystem,
    Expression<bool>? notificationsEnabled,
    Expression<int>? reminderHour,
    Expression<int>? reminderMinute,
    Expression<bool>? onboardingCompleted,
    Expression<String>? defaultGreetingName,
    Expression<bool>? quietHoursEnabled,
    Expression<int>? quietStartHour,
    Expression<int>? quietStartMinute,
    Expression<int>? quietEndHour,
    Expression<int>? quietEndMinute,
    Expression<bool>? digestEnabled,
    Expression<String>? hemisphere,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (themeMode != null) 'theme_mode': themeMode,
      if (unitSystem != null) 'unit_system': unitSystem,
      if (notificationsEnabled != null)
        'notifications_enabled': notificationsEnabled,
      if (reminderHour != null) 'reminder_hour': reminderHour,
      if (reminderMinute != null) 'reminder_minute': reminderMinute,
      if (onboardingCompleted != null)
        'onboarding_completed': onboardingCompleted,
      if (defaultGreetingName != null)
        'default_greeting_name': defaultGreetingName,
      if (quietHoursEnabled != null) 'quiet_hours_enabled': quietHoursEnabled,
      if (quietStartHour != null) 'quiet_start_hour': quietStartHour,
      if (quietStartMinute != null) 'quiet_start_minute': quietStartMinute,
      if (quietEndHour != null) 'quiet_end_hour': quietEndHour,
      if (quietEndMinute != null) 'quiet_end_minute': quietEndMinute,
      if (digestEnabled != null) 'digest_enabled': digestEnabled,
      if (hemisphere != null) 'hemisphere': hemisphere,
    });
  }

  AppSettingsCompanion copyWith({
    Value<int>? id,
    Value<String>? themeMode,
    Value<String>? unitSystem,
    Value<bool>? notificationsEnabled,
    Value<int>? reminderHour,
    Value<int>? reminderMinute,
    Value<bool>? onboardingCompleted,
    Value<String?>? defaultGreetingName,
    Value<bool>? quietHoursEnabled,
    Value<int>? quietStartHour,
    Value<int>? quietStartMinute,
    Value<int>? quietEndHour,
    Value<int>? quietEndMinute,
    Value<bool>? digestEnabled,
    Value<String>? hemisphere,
  }) {
    return AppSettingsCompanion(
      id: id ?? this.id,
      themeMode: themeMode ?? this.themeMode,
      unitSystem: unitSystem ?? this.unitSystem,
      notificationsEnabled: notificationsEnabled ?? this.notificationsEnabled,
      reminderHour: reminderHour ?? this.reminderHour,
      reminderMinute: reminderMinute ?? this.reminderMinute,
      onboardingCompleted: onboardingCompleted ?? this.onboardingCompleted,
      defaultGreetingName: defaultGreetingName ?? this.defaultGreetingName,
      quietHoursEnabled: quietHoursEnabled ?? this.quietHoursEnabled,
      quietStartHour: quietStartHour ?? this.quietStartHour,
      quietStartMinute: quietStartMinute ?? this.quietStartMinute,
      quietEndHour: quietEndHour ?? this.quietEndHour,
      quietEndMinute: quietEndMinute ?? this.quietEndMinute,
      digestEnabled: digestEnabled ?? this.digestEnabled,
      hemisphere: hemisphere ?? this.hemisphere,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (themeMode.present) {
      map['theme_mode'] = Variable<String>(themeMode.value);
    }
    if (unitSystem.present) {
      map['unit_system'] = Variable<String>(unitSystem.value);
    }
    if (notificationsEnabled.present) {
      map['notifications_enabled'] = Variable<bool>(notificationsEnabled.value);
    }
    if (reminderHour.present) {
      map['reminder_hour'] = Variable<int>(reminderHour.value);
    }
    if (reminderMinute.present) {
      map['reminder_minute'] = Variable<int>(reminderMinute.value);
    }
    if (onboardingCompleted.present) {
      map['onboarding_completed'] = Variable<bool>(onboardingCompleted.value);
    }
    if (defaultGreetingName.present) {
      map['default_greeting_name'] = Variable<String>(
        defaultGreetingName.value,
      );
    }
    if (quietHoursEnabled.present) {
      map['quiet_hours_enabled'] = Variable<bool>(quietHoursEnabled.value);
    }
    if (quietStartHour.present) {
      map['quiet_start_hour'] = Variable<int>(quietStartHour.value);
    }
    if (quietStartMinute.present) {
      map['quiet_start_minute'] = Variable<int>(quietStartMinute.value);
    }
    if (quietEndHour.present) {
      map['quiet_end_hour'] = Variable<int>(quietEndHour.value);
    }
    if (quietEndMinute.present) {
      map['quiet_end_minute'] = Variable<int>(quietEndMinute.value);
    }
    if (digestEnabled.present) {
      map['digest_enabled'] = Variable<bool>(digestEnabled.value);
    }
    if (hemisphere.present) {
      map['hemisphere'] = Variable<String>(hemisphere.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AppSettingsCompanion(')
          ..write('id: $id, ')
          ..write('themeMode: $themeMode, ')
          ..write('unitSystem: $unitSystem, ')
          ..write('notificationsEnabled: $notificationsEnabled, ')
          ..write('reminderHour: $reminderHour, ')
          ..write('reminderMinute: $reminderMinute, ')
          ..write('onboardingCompleted: $onboardingCompleted, ')
          ..write('defaultGreetingName: $defaultGreetingName, ')
          ..write('quietHoursEnabled: $quietHoursEnabled, ')
          ..write('quietStartHour: $quietStartHour, ')
          ..write('quietStartMinute: $quietStartMinute, ')
          ..write('quietEndHour: $quietEndHour, ')
          ..write('quietEndMinute: $quietEndMinute, ')
          ..write('digestEnabled: $digestEnabled, ')
          ..write('hemisphere: $hemisphere')
          ..write(')'))
        .toString();
  }
}

class $HealthSnapshotsTable extends HealthSnapshots
    with TableInfo<$HealthSnapshotsTable, HealthSnapshot> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $HealthSnapshotsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _plantIdMeta = const VerificationMeta(
    'plantId',
  );
  @override
  late final GeneratedColumn<int> plantId = GeneratedColumn<int>(
    'plant_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES plants (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _recordedAtMeta = const VerificationMeta(
    'recordedAt',
  );
  @override
  late final GeneratedColumn<DateTime> recordedAt = GeneratedColumn<DateTime>(
    'recorded_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _scorePercentMeta = const VerificationMeta(
    'scorePercent',
  );
  @override
  late final GeneratedColumn<int> scorePercent = GeneratedColumn<int>(
    'score_percent',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
    'note',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    plantId,
    recordedAt,
    scorePercent,
    note,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'health_snapshots';
  @override
  VerificationContext validateIntegrity(
    Insertable<HealthSnapshot> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('plant_id')) {
      context.handle(
        _plantIdMeta,
        plantId.isAcceptableOrUnknown(data['plant_id']!, _plantIdMeta),
      );
    } else if (isInserting) {
      context.missing(_plantIdMeta);
    }
    if (data.containsKey('recorded_at')) {
      context.handle(
        _recordedAtMeta,
        recordedAt.isAcceptableOrUnknown(data['recorded_at']!, _recordedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_recordedAtMeta);
    }
    if (data.containsKey('score_percent')) {
      context.handle(
        _scorePercentMeta,
        scorePercent.isAcceptableOrUnknown(
          data['score_percent']!,
          _scorePercentMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_scorePercentMeta);
    }
    if (data.containsKey('note')) {
      context.handle(
        _noteMeta,
        note.isAcceptableOrUnknown(data['note']!, _noteMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  HealthSnapshot map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return HealthSnapshot(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      plantId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}plant_id'],
      )!,
      recordedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}recorded_at'],
      )!,
      scorePercent: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}score_percent'],
      )!,
      note: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}note'],
      ),
    );
  }

  @override
  $HealthSnapshotsTable createAlias(String alias) {
    return $HealthSnapshotsTable(attachedDatabase, alias);
  }
}

class HealthSnapshot extends DataClass implements Insertable<HealthSnapshot> {
  final int id;
  final int plantId;
  final DateTime recordedAt;
  final int scorePercent;
  final String? note;
  const HealthSnapshot({
    required this.id,
    required this.plantId,
    required this.recordedAt,
    required this.scorePercent,
    this.note,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['plant_id'] = Variable<int>(plantId);
    map['recorded_at'] = Variable<DateTime>(recordedAt);
    map['score_percent'] = Variable<int>(scorePercent);
    if (!nullToAbsent || note != null) {
      map['note'] = Variable<String>(note);
    }
    return map;
  }

  HealthSnapshotsCompanion toCompanion(bool nullToAbsent) {
    return HealthSnapshotsCompanion(
      id: Value(id),
      plantId: Value(plantId),
      recordedAt: Value(recordedAt),
      scorePercent: Value(scorePercent),
      note: note == null && nullToAbsent ? const Value.absent() : Value(note),
    );
  }

  factory HealthSnapshot.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return HealthSnapshot(
      id: serializer.fromJson<int>(json['id']),
      plantId: serializer.fromJson<int>(json['plantId']),
      recordedAt: serializer.fromJson<DateTime>(json['recordedAt']),
      scorePercent: serializer.fromJson<int>(json['scorePercent']),
      note: serializer.fromJson<String?>(json['note']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'plantId': serializer.toJson<int>(plantId),
      'recordedAt': serializer.toJson<DateTime>(recordedAt),
      'scorePercent': serializer.toJson<int>(scorePercent),
      'note': serializer.toJson<String?>(note),
    };
  }

  HealthSnapshot copyWith({
    int? id,
    int? plantId,
    DateTime? recordedAt,
    int? scorePercent,
    Value<String?> note = const Value.absent(),
  }) => HealthSnapshot(
    id: id ?? this.id,
    plantId: plantId ?? this.plantId,
    recordedAt: recordedAt ?? this.recordedAt,
    scorePercent: scorePercent ?? this.scorePercent,
    note: note.present ? note.value : this.note,
  );
  HealthSnapshot copyWithCompanion(HealthSnapshotsCompanion data) {
    return HealthSnapshot(
      id: data.id.present ? data.id.value : this.id,
      plantId: data.plantId.present ? data.plantId.value : this.plantId,
      recordedAt: data.recordedAt.present
          ? data.recordedAt.value
          : this.recordedAt,
      scorePercent: data.scorePercent.present
          ? data.scorePercent.value
          : this.scorePercent,
      note: data.note.present ? data.note.value : this.note,
    );
  }

  @override
  String toString() {
    return (StringBuffer('HealthSnapshot(')
          ..write('id: $id, ')
          ..write('plantId: $plantId, ')
          ..write('recordedAt: $recordedAt, ')
          ..write('scorePercent: $scorePercent, ')
          ..write('note: $note')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, plantId, recordedAt, scorePercent, note);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is HealthSnapshot &&
          other.id == this.id &&
          other.plantId == this.plantId &&
          other.recordedAt == this.recordedAt &&
          other.scorePercent == this.scorePercent &&
          other.note == this.note);
}

class HealthSnapshotsCompanion extends UpdateCompanion<HealthSnapshot> {
  final Value<int> id;
  final Value<int> plantId;
  final Value<DateTime> recordedAt;
  final Value<int> scorePercent;
  final Value<String?> note;
  const HealthSnapshotsCompanion({
    this.id = const Value.absent(),
    this.plantId = const Value.absent(),
    this.recordedAt = const Value.absent(),
    this.scorePercent = const Value.absent(),
    this.note = const Value.absent(),
  });
  HealthSnapshotsCompanion.insert({
    this.id = const Value.absent(),
    required int plantId,
    required DateTime recordedAt,
    required int scorePercent,
    this.note = const Value.absent(),
  }) : plantId = Value(plantId),
       recordedAt = Value(recordedAt),
       scorePercent = Value(scorePercent);
  static Insertable<HealthSnapshot> custom({
    Expression<int>? id,
    Expression<int>? plantId,
    Expression<DateTime>? recordedAt,
    Expression<int>? scorePercent,
    Expression<String>? note,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (plantId != null) 'plant_id': plantId,
      if (recordedAt != null) 'recorded_at': recordedAt,
      if (scorePercent != null) 'score_percent': scorePercent,
      if (note != null) 'note': note,
    });
  }

  HealthSnapshotsCompanion copyWith({
    Value<int>? id,
    Value<int>? plantId,
    Value<DateTime>? recordedAt,
    Value<int>? scorePercent,
    Value<String?>? note,
  }) {
    return HealthSnapshotsCompanion(
      id: id ?? this.id,
      plantId: plantId ?? this.plantId,
      recordedAt: recordedAt ?? this.recordedAt,
      scorePercent: scorePercent ?? this.scorePercent,
      note: note ?? this.note,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (plantId.present) {
      map['plant_id'] = Variable<int>(plantId.value);
    }
    if (recordedAt.present) {
      map['recorded_at'] = Variable<DateTime>(recordedAt.value);
    }
    if (scorePercent.present) {
      map['score_percent'] = Variable<int>(scorePercent.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('HealthSnapshotsCompanion(')
          ..write('id: $id, ')
          ..write('plantId: $plantId, ')
          ..write('recordedAt: $recordedAt, ')
          ..write('scorePercent: $scorePercent, ')
          ..write('note: $note')
          ..write(')'))
        .toString();
  }
}

class $WeatherEntriesTable extends WeatherEntries
    with TableInfo<$WeatherEntriesTable, WeatherEntry> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $WeatherEntriesTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _recordedAtMeta = const VerificationMeta(
    'recordedAt',
  );
  @override
  late final GeneratedColumn<DateTime> recordedAt = GeneratedColumn<DateTime>(
    'recorded_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _conditionMeta = const VerificationMeta(
    'condition',
  );
  @override
  late final GeneratedColumn<String> condition = GeneratedColumn<String>(
    'condition',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _tempCMeta = const VerificationMeta('tempC');
  @override
  late final GeneratedColumn<double> tempC = GeneratedColumn<double>(
    'temp_c',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _humidityPctMeta = const VerificationMeta(
    'humidityPct',
  );
  @override
  late final GeneratedColumn<int> humidityPct = GeneratedColumn<int>(
    'humidity_pct',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _rainfallMmMeta = const VerificationMeta(
    'rainfallMm',
  );
  @override
  late final GeneratedColumn<double> rainfallMm = GeneratedColumn<double>(
    'rainfall_mm',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
    'note',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    recordedAt,
    condition,
    tempC,
    humidityPct,
    rainfallMm,
    note,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'weather_entries';
  @override
  VerificationContext validateIntegrity(
    Insertable<WeatherEntry> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('recorded_at')) {
      context.handle(
        _recordedAtMeta,
        recordedAt.isAcceptableOrUnknown(data['recorded_at']!, _recordedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_recordedAtMeta);
    }
    if (data.containsKey('condition')) {
      context.handle(
        _conditionMeta,
        condition.isAcceptableOrUnknown(data['condition']!, _conditionMeta),
      );
    } else if (isInserting) {
      context.missing(_conditionMeta);
    }
    if (data.containsKey('temp_c')) {
      context.handle(
        _tempCMeta,
        tempC.isAcceptableOrUnknown(data['temp_c']!, _tempCMeta),
      );
    }
    if (data.containsKey('humidity_pct')) {
      context.handle(
        _humidityPctMeta,
        humidityPct.isAcceptableOrUnknown(
          data['humidity_pct']!,
          _humidityPctMeta,
        ),
      );
    }
    if (data.containsKey('rainfall_mm')) {
      context.handle(
        _rainfallMmMeta,
        rainfallMm.isAcceptableOrUnknown(data['rainfall_mm']!, _rainfallMmMeta),
      );
    }
    if (data.containsKey('note')) {
      context.handle(
        _noteMeta,
        note.isAcceptableOrUnknown(data['note']!, _noteMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  WeatherEntry map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return WeatherEntry(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      recordedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}recorded_at'],
      )!,
      condition: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}condition'],
      )!,
      tempC: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}temp_c'],
      ),
      humidityPct: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}humidity_pct'],
      ),
      rainfallMm: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}rainfall_mm'],
      ),
      note: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}note'],
      ),
    );
  }

  @override
  $WeatherEntriesTable createAlias(String alias) {
    return $WeatherEntriesTable(attachedDatabase, alias);
  }
}

class WeatherEntry extends DataClass implements Insertable<WeatherEntry> {
  final int id;
  final DateTime recordedAt;
  final String condition;
  final double? tempC;
  final int? humidityPct;
  final double? rainfallMm;
  final String? note;
  const WeatherEntry({
    required this.id,
    required this.recordedAt,
    required this.condition,
    this.tempC,
    this.humidityPct,
    this.rainfallMm,
    this.note,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['recorded_at'] = Variable<DateTime>(recordedAt);
    map['condition'] = Variable<String>(condition);
    if (!nullToAbsent || tempC != null) {
      map['temp_c'] = Variable<double>(tempC);
    }
    if (!nullToAbsent || humidityPct != null) {
      map['humidity_pct'] = Variable<int>(humidityPct);
    }
    if (!nullToAbsent || rainfallMm != null) {
      map['rainfall_mm'] = Variable<double>(rainfallMm);
    }
    if (!nullToAbsent || note != null) {
      map['note'] = Variable<String>(note);
    }
    return map;
  }

  WeatherEntriesCompanion toCompanion(bool nullToAbsent) {
    return WeatherEntriesCompanion(
      id: Value(id),
      recordedAt: Value(recordedAt),
      condition: Value(condition),
      tempC: tempC == null && nullToAbsent
          ? const Value.absent()
          : Value(tempC),
      humidityPct: humidityPct == null && nullToAbsent
          ? const Value.absent()
          : Value(humidityPct),
      rainfallMm: rainfallMm == null && nullToAbsent
          ? const Value.absent()
          : Value(rainfallMm),
      note: note == null && nullToAbsent ? const Value.absent() : Value(note),
    );
  }

  factory WeatherEntry.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return WeatherEntry(
      id: serializer.fromJson<int>(json['id']),
      recordedAt: serializer.fromJson<DateTime>(json['recordedAt']),
      condition: serializer.fromJson<String>(json['condition']),
      tempC: serializer.fromJson<double?>(json['tempC']),
      humidityPct: serializer.fromJson<int?>(json['humidityPct']),
      rainfallMm: serializer.fromJson<double?>(json['rainfallMm']),
      note: serializer.fromJson<String?>(json['note']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'recordedAt': serializer.toJson<DateTime>(recordedAt),
      'condition': serializer.toJson<String>(condition),
      'tempC': serializer.toJson<double?>(tempC),
      'humidityPct': serializer.toJson<int?>(humidityPct),
      'rainfallMm': serializer.toJson<double?>(rainfallMm),
      'note': serializer.toJson<String?>(note),
    };
  }

  WeatherEntry copyWith({
    int? id,
    DateTime? recordedAt,
    String? condition,
    Value<double?> tempC = const Value.absent(),
    Value<int?> humidityPct = const Value.absent(),
    Value<double?> rainfallMm = const Value.absent(),
    Value<String?> note = const Value.absent(),
  }) => WeatherEntry(
    id: id ?? this.id,
    recordedAt: recordedAt ?? this.recordedAt,
    condition: condition ?? this.condition,
    tempC: tempC.present ? tempC.value : this.tempC,
    humidityPct: humidityPct.present ? humidityPct.value : this.humidityPct,
    rainfallMm: rainfallMm.present ? rainfallMm.value : this.rainfallMm,
    note: note.present ? note.value : this.note,
  );
  WeatherEntry copyWithCompanion(WeatherEntriesCompanion data) {
    return WeatherEntry(
      id: data.id.present ? data.id.value : this.id,
      recordedAt: data.recordedAt.present
          ? data.recordedAt.value
          : this.recordedAt,
      condition: data.condition.present ? data.condition.value : this.condition,
      tempC: data.tempC.present ? data.tempC.value : this.tempC,
      humidityPct: data.humidityPct.present
          ? data.humidityPct.value
          : this.humidityPct,
      rainfallMm: data.rainfallMm.present
          ? data.rainfallMm.value
          : this.rainfallMm,
      note: data.note.present ? data.note.value : this.note,
    );
  }

  @override
  String toString() {
    return (StringBuffer('WeatherEntry(')
          ..write('id: $id, ')
          ..write('recordedAt: $recordedAt, ')
          ..write('condition: $condition, ')
          ..write('tempC: $tempC, ')
          ..write('humidityPct: $humidityPct, ')
          ..write('rainfallMm: $rainfallMm, ')
          ..write('note: $note')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    recordedAt,
    condition,
    tempC,
    humidityPct,
    rainfallMm,
    note,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is WeatherEntry &&
          other.id == this.id &&
          other.recordedAt == this.recordedAt &&
          other.condition == this.condition &&
          other.tempC == this.tempC &&
          other.humidityPct == this.humidityPct &&
          other.rainfallMm == this.rainfallMm &&
          other.note == this.note);
}

class WeatherEntriesCompanion extends UpdateCompanion<WeatherEntry> {
  final Value<int> id;
  final Value<DateTime> recordedAt;
  final Value<String> condition;
  final Value<double?> tempC;
  final Value<int?> humidityPct;
  final Value<double?> rainfallMm;
  final Value<String?> note;
  const WeatherEntriesCompanion({
    this.id = const Value.absent(),
    this.recordedAt = const Value.absent(),
    this.condition = const Value.absent(),
    this.tempC = const Value.absent(),
    this.humidityPct = const Value.absent(),
    this.rainfallMm = const Value.absent(),
    this.note = const Value.absent(),
  });
  WeatherEntriesCompanion.insert({
    this.id = const Value.absent(),
    required DateTime recordedAt,
    required String condition,
    this.tempC = const Value.absent(),
    this.humidityPct = const Value.absent(),
    this.rainfallMm = const Value.absent(),
    this.note = const Value.absent(),
  }) : recordedAt = Value(recordedAt),
       condition = Value(condition);
  static Insertable<WeatherEntry> custom({
    Expression<int>? id,
    Expression<DateTime>? recordedAt,
    Expression<String>? condition,
    Expression<double>? tempC,
    Expression<int>? humidityPct,
    Expression<double>? rainfallMm,
    Expression<String>? note,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (recordedAt != null) 'recorded_at': recordedAt,
      if (condition != null) 'condition': condition,
      if (tempC != null) 'temp_c': tempC,
      if (humidityPct != null) 'humidity_pct': humidityPct,
      if (rainfallMm != null) 'rainfall_mm': rainfallMm,
      if (note != null) 'note': note,
    });
  }

  WeatherEntriesCompanion copyWith({
    Value<int>? id,
    Value<DateTime>? recordedAt,
    Value<String>? condition,
    Value<double?>? tempC,
    Value<int?>? humidityPct,
    Value<double?>? rainfallMm,
    Value<String?>? note,
  }) {
    return WeatherEntriesCompanion(
      id: id ?? this.id,
      recordedAt: recordedAt ?? this.recordedAt,
      condition: condition ?? this.condition,
      tempC: tempC ?? this.tempC,
      humidityPct: humidityPct ?? this.humidityPct,
      rainfallMm: rainfallMm ?? this.rainfallMm,
      note: note ?? this.note,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (recordedAt.present) {
      map['recorded_at'] = Variable<DateTime>(recordedAt.value);
    }
    if (condition.present) {
      map['condition'] = Variable<String>(condition.value);
    }
    if (tempC.present) {
      map['temp_c'] = Variable<double>(tempC.value);
    }
    if (humidityPct.present) {
      map['humidity_pct'] = Variable<int>(humidityPct.value);
    }
    if (rainfallMm.present) {
      map['rainfall_mm'] = Variable<double>(rainfallMm.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('WeatherEntriesCompanion(')
          ..write('id: $id, ')
          ..write('recordedAt: $recordedAt, ')
          ..write('condition: $condition, ')
          ..write('tempC: $tempC, ')
          ..write('humidityPct: $humidityPct, ')
          ..write('rainfallMm: $rainfallMm, ')
          ..write('note: $note')
          ..write(')'))
        .toString();
  }
}

class $FertilizerLogsTable extends FertilizerLogs
    with TableInfo<$FertilizerLogsTable, FertilizerLog> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FertilizerLogsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _plantIdMeta = const VerificationMeta(
    'plantId',
  );
  @override
  late final GeneratedColumn<int> plantId = GeneratedColumn<int>(
    'plant_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES plants (id) ON DELETE CASCADE',
    ),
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
  static const VerificationMeta _productNameMeta = const VerificationMeta(
    'productName',
  );
  @override
  late final GeneratedColumn<String> productName = GeneratedColumn<String>(
    'product_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _concentrationMlPerLMeta =
      const VerificationMeta('concentrationMlPerL');
  @override
  late final GeneratedColumn<double> concentrationMlPerL =
      GeneratedColumn<double>(
        'concentration_ml_per_l',
        aliasedName,
        false,
        type: DriftSqlType.double,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _volumeMlMeta = const VerificationMeta(
    'volumeMl',
  );
  @override
  late final GeneratedColumn<double> volumeMl = GeneratedColumn<double>(
    'volume_ml',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nitrogenPctMeta = const VerificationMeta(
    'nitrogenPct',
  );
  @override
  late final GeneratedColumn<double> nitrogenPct = GeneratedColumn<double>(
    'nitrogen_pct',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _phosphorusPctMeta = const VerificationMeta(
    'phosphorusPct',
  );
  @override
  late final GeneratedColumn<double> phosphorusPct = GeneratedColumn<double>(
    'phosphorus_pct',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _potassiumPctMeta = const VerificationMeta(
    'potassiumPct',
  );
  @override
  late final GeneratedColumn<double> potassiumPct = GeneratedColumn<double>(
    'potassium_pct',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
    'note',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    plantId,
    appliedAt,
    productName,
    concentrationMlPerL,
    volumeMl,
    nitrogenPct,
    phosphorusPct,
    potassiumPct,
    note,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'fertilizer_logs';
  @override
  VerificationContext validateIntegrity(
    Insertable<FertilizerLog> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('plant_id')) {
      context.handle(
        _plantIdMeta,
        plantId.isAcceptableOrUnknown(data['plant_id']!, _plantIdMeta),
      );
    } else if (isInserting) {
      context.missing(_plantIdMeta);
    }
    if (data.containsKey('applied_at')) {
      context.handle(
        _appliedAtMeta,
        appliedAt.isAcceptableOrUnknown(data['applied_at']!, _appliedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_appliedAtMeta);
    }
    if (data.containsKey('product_name')) {
      context.handle(
        _productNameMeta,
        productName.isAcceptableOrUnknown(
          data['product_name']!,
          _productNameMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_productNameMeta);
    }
    if (data.containsKey('concentration_ml_per_l')) {
      context.handle(
        _concentrationMlPerLMeta,
        concentrationMlPerL.isAcceptableOrUnknown(
          data['concentration_ml_per_l']!,
          _concentrationMlPerLMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_concentrationMlPerLMeta);
    }
    if (data.containsKey('volume_ml')) {
      context.handle(
        _volumeMlMeta,
        volumeMl.isAcceptableOrUnknown(data['volume_ml']!, _volumeMlMeta),
      );
    } else if (isInserting) {
      context.missing(_volumeMlMeta);
    }
    if (data.containsKey('nitrogen_pct')) {
      context.handle(
        _nitrogenPctMeta,
        nitrogenPct.isAcceptableOrUnknown(
          data['nitrogen_pct']!,
          _nitrogenPctMeta,
        ),
      );
    }
    if (data.containsKey('phosphorus_pct')) {
      context.handle(
        _phosphorusPctMeta,
        phosphorusPct.isAcceptableOrUnknown(
          data['phosphorus_pct']!,
          _phosphorusPctMeta,
        ),
      );
    }
    if (data.containsKey('potassium_pct')) {
      context.handle(
        _potassiumPctMeta,
        potassiumPct.isAcceptableOrUnknown(
          data['potassium_pct']!,
          _potassiumPctMeta,
        ),
      );
    }
    if (data.containsKey('note')) {
      context.handle(
        _noteMeta,
        note.isAcceptableOrUnknown(data['note']!, _noteMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  FertilizerLog map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FertilizerLog(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      plantId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}plant_id'],
      )!,
      appliedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}applied_at'],
      )!,
      productName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}product_name'],
      )!,
      concentrationMlPerL: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}concentration_ml_per_l'],
      )!,
      volumeMl: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}volume_ml'],
      )!,
      nitrogenPct: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}nitrogen_pct'],
      ),
      phosphorusPct: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}phosphorus_pct'],
      ),
      potassiumPct: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}potassium_pct'],
      ),
      note: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}note'],
      ),
    );
  }

  @override
  $FertilizerLogsTable createAlias(String alias) {
    return $FertilizerLogsTable(attachedDatabase, alias);
  }
}

class FertilizerLog extends DataClass implements Insertable<FertilizerLog> {
  final int id;
  final int plantId;
  final DateTime appliedAt;
  final String productName;
  final double concentrationMlPerL;
  final double volumeMl;
  final double? nitrogenPct;
  final double? phosphorusPct;
  final double? potassiumPct;
  final String? note;
  const FertilizerLog({
    required this.id,
    required this.plantId,
    required this.appliedAt,
    required this.productName,
    required this.concentrationMlPerL,
    required this.volumeMl,
    this.nitrogenPct,
    this.phosphorusPct,
    this.potassiumPct,
    this.note,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['plant_id'] = Variable<int>(plantId);
    map['applied_at'] = Variable<DateTime>(appliedAt);
    map['product_name'] = Variable<String>(productName);
    map['concentration_ml_per_l'] = Variable<double>(concentrationMlPerL);
    map['volume_ml'] = Variable<double>(volumeMl);
    if (!nullToAbsent || nitrogenPct != null) {
      map['nitrogen_pct'] = Variable<double>(nitrogenPct);
    }
    if (!nullToAbsent || phosphorusPct != null) {
      map['phosphorus_pct'] = Variable<double>(phosphorusPct);
    }
    if (!nullToAbsent || potassiumPct != null) {
      map['potassium_pct'] = Variable<double>(potassiumPct);
    }
    if (!nullToAbsent || note != null) {
      map['note'] = Variable<String>(note);
    }
    return map;
  }

  FertilizerLogsCompanion toCompanion(bool nullToAbsent) {
    return FertilizerLogsCompanion(
      id: Value(id),
      plantId: Value(plantId),
      appliedAt: Value(appliedAt),
      productName: Value(productName),
      concentrationMlPerL: Value(concentrationMlPerL),
      volumeMl: Value(volumeMl),
      nitrogenPct: nitrogenPct == null && nullToAbsent
          ? const Value.absent()
          : Value(nitrogenPct),
      phosphorusPct: phosphorusPct == null && nullToAbsent
          ? const Value.absent()
          : Value(phosphorusPct),
      potassiumPct: potassiumPct == null && nullToAbsent
          ? const Value.absent()
          : Value(potassiumPct),
      note: note == null && nullToAbsent ? const Value.absent() : Value(note),
    );
  }

  factory FertilizerLog.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return FertilizerLog(
      id: serializer.fromJson<int>(json['id']),
      plantId: serializer.fromJson<int>(json['plantId']),
      appliedAt: serializer.fromJson<DateTime>(json['appliedAt']),
      productName: serializer.fromJson<String>(json['productName']),
      concentrationMlPerL: serializer.fromJson<double>(
        json['concentrationMlPerL'],
      ),
      volumeMl: serializer.fromJson<double>(json['volumeMl']),
      nitrogenPct: serializer.fromJson<double?>(json['nitrogenPct']),
      phosphorusPct: serializer.fromJson<double?>(json['phosphorusPct']),
      potassiumPct: serializer.fromJson<double?>(json['potassiumPct']),
      note: serializer.fromJson<String?>(json['note']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'plantId': serializer.toJson<int>(plantId),
      'appliedAt': serializer.toJson<DateTime>(appliedAt),
      'productName': serializer.toJson<String>(productName),
      'concentrationMlPerL': serializer.toJson<double>(concentrationMlPerL),
      'volumeMl': serializer.toJson<double>(volumeMl),
      'nitrogenPct': serializer.toJson<double?>(nitrogenPct),
      'phosphorusPct': serializer.toJson<double?>(phosphorusPct),
      'potassiumPct': serializer.toJson<double?>(potassiumPct),
      'note': serializer.toJson<String?>(note),
    };
  }

  FertilizerLog copyWith({
    int? id,
    int? plantId,
    DateTime? appliedAt,
    String? productName,
    double? concentrationMlPerL,
    double? volumeMl,
    Value<double?> nitrogenPct = const Value.absent(),
    Value<double?> phosphorusPct = const Value.absent(),
    Value<double?> potassiumPct = const Value.absent(),
    Value<String?> note = const Value.absent(),
  }) => FertilizerLog(
    id: id ?? this.id,
    plantId: plantId ?? this.plantId,
    appliedAt: appliedAt ?? this.appliedAt,
    productName: productName ?? this.productName,
    concentrationMlPerL: concentrationMlPerL ?? this.concentrationMlPerL,
    volumeMl: volumeMl ?? this.volumeMl,
    nitrogenPct: nitrogenPct.present ? nitrogenPct.value : this.nitrogenPct,
    phosphorusPct: phosphorusPct.present
        ? phosphorusPct.value
        : this.phosphorusPct,
    potassiumPct: potassiumPct.present ? potassiumPct.value : this.potassiumPct,
    note: note.present ? note.value : this.note,
  );
  FertilizerLog copyWithCompanion(FertilizerLogsCompanion data) {
    return FertilizerLog(
      id: data.id.present ? data.id.value : this.id,
      plantId: data.plantId.present ? data.plantId.value : this.plantId,
      appliedAt: data.appliedAt.present ? data.appliedAt.value : this.appliedAt,
      productName: data.productName.present
          ? data.productName.value
          : this.productName,
      concentrationMlPerL: data.concentrationMlPerL.present
          ? data.concentrationMlPerL.value
          : this.concentrationMlPerL,
      volumeMl: data.volumeMl.present ? data.volumeMl.value : this.volumeMl,
      nitrogenPct: data.nitrogenPct.present
          ? data.nitrogenPct.value
          : this.nitrogenPct,
      phosphorusPct: data.phosphorusPct.present
          ? data.phosphorusPct.value
          : this.phosphorusPct,
      potassiumPct: data.potassiumPct.present
          ? data.potassiumPct.value
          : this.potassiumPct,
      note: data.note.present ? data.note.value : this.note,
    );
  }

  @override
  String toString() {
    return (StringBuffer('FertilizerLog(')
          ..write('id: $id, ')
          ..write('plantId: $plantId, ')
          ..write('appliedAt: $appliedAt, ')
          ..write('productName: $productName, ')
          ..write('concentrationMlPerL: $concentrationMlPerL, ')
          ..write('volumeMl: $volumeMl, ')
          ..write('nitrogenPct: $nitrogenPct, ')
          ..write('phosphorusPct: $phosphorusPct, ')
          ..write('potassiumPct: $potassiumPct, ')
          ..write('note: $note')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    plantId,
    appliedAt,
    productName,
    concentrationMlPerL,
    volumeMl,
    nitrogenPct,
    phosphorusPct,
    potassiumPct,
    note,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FertilizerLog &&
          other.id == this.id &&
          other.plantId == this.plantId &&
          other.appliedAt == this.appliedAt &&
          other.productName == this.productName &&
          other.concentrationMlPerL == this.concentrationMlPerL &&
          other.volumeMl == this.volumeMl &&
          other.nitrogenPct == this.nitrogenPct &&
          other.phosphorusPct == this.phosphorusPct &&
          other.potassiumPct == this.potassiumPct &&
          other.note == this.note);
}

class FertilizerLogsCompanion extends UpdateCompanion<FertilizerLog> {
  final Value<int> id;
  final Value<int> plantId;
  final Value<DateTime> appliedAt;
  final Value<String> productName;
  final Value<double> concentrationMlPerL;
  final Value<double> volumeMl;
  final Value<double?> nitrogenPct;
  final Value<double?> phosphorusPct;
  final Value<double?> potassiumPct;
  final Value<String?> note;
  const FertilizerLogsCompanion({
    this.id = const Value.absent(),
    this.plantId = const Value.absent(),
    this.appliedAt = const Value.absent(),
    this.productName = const Value.absent(),
    this.concentrationMlPerL = const Value.absent(),
    this.volumeMl = const Value.absent(),
    this.nitrogenPct = const Value.absent(),
    this.phosphorusPct = const Value.absent(),
    this.potassiumPct = const Value.absent(),
    this.note = const Value.absent(),
  });
  FertilizerLogsCompanion.insert({
    this.id = const Value.absent(),
    required int plantId,
    required DateTime appliedAt,
    required String productName,
    required double concentrationMlPerL,
    required double volumeMl,
    this.nitrogenPct = const Value.absent(),
    this.phosphorusPct = const Value.absent(),
    this.potassiumPct = const Value.absent(),
    this.note = const Value.absent(),
  }) : plantId = Value(plantId),
       appliedAt = Value(appliedAt),
       productName = Value(productName),
       concentrationMlPerL = Value(concentrationMlPerL),
       volumeMl = Value(volumeMl);
  static Insertable<FertilizerLog> custom({
    Expression<int>? id,
    Expression<int>? plantId,
    Expression<DateTime>? appliedAt,
    Expression<String>? productName,
    Expression<double>? concentrationMlPerL,
    Expression<double>? volumeMl,
    Expression<double>? nitrogenPct,
    Expression<double>? phosphorusPct,
    Expression<double>? potassiumPct,
    Expression<String>? note,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (plantId != null) 'plant_id': plantId,
      if (appliedAt != null) 'applied_at': appliedAt,
      if (productName != null) 'product_name': productName,
      if (concentrationMlPerL != null)
        'concentration_ml_per_l': concentrationMlPerL,
      if (volumeMl != null) 'volume_ml': volumeMl,
      if (nitrogenPct != null) 'nitrogen_pct': nitrogenPct,
      if (phosphorusPct != null) 'phosphorus_pct': phosphorusPct,
      if (potassiumPct != null) 'potassium_pct': potassiumPct,
      if (note != null) 'note': note,
    });
  }

  FertilizerLogsCompanion copyWith({
    Value<int>? id,
    Value<int>? plantId,
    Value<DateTime>? appliedAt,
    Value<String>? productName,
    Value<double>? concentrationMlPerL,
    Value<double>? volumeMl,
    Value<double?>? nitrogenPct,
    Value<double?>? phosphorusPct,
    Value<double?>? potassiumPct,
    Value<String?>? note,
  }) {
    return FertilizerLogsCompanion(
      id: id ?? this.id,
      plantId: plantId ?? this.plantId,
      appliedAt: appliedAt ?? this.appliedAt,
      productName: productName ?? this.productName,
      concentrationMlPerL: concentrationMlPerL ?? this.concentrationMlPerL,
      volumeMl: volumeMl ?? this.volumeMl,
      nitrogenPct: nitrogenPct ?? this.nitrogenPct,
      phosphorusPct: phosphorusPct ?? this.phosphorusPct,
      potassiumPct: potassiumPct ?? this.potassiumPct,
      note: note ?? this.note,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (plantId.present) {
      map['plant_id'] = Variable<int>(plantId.value);
    }
    if (appliedAt.present) {
      map['applied_at'] = Variable<DateTime>(appliedAt.value);
    }
    if (productName.present) {
      map['product_name'] = Variable<String>(productName.value);
    }
    if (concentrationMlPerL.present) {
      map['concentration_ml_per_l'] = Variable<double>(
        concentrationMlPerL.value,
      );
    }
    if (volumeMl.present) {
      map['volume_ml'] = Variable<double>(volumeMl.value);
    }
    if (nitrogenPct.present) {
      map['nitrogen_pct'] = Variable<double>(nitrogenPct.value);
    }
    if (phosphorusPct.present) {
      map['phosphorus_pct'] = Variable<double>(phosphorusPct.value);
    }
    if (potassiumPct.present) {
      map['potassium_pct'] = Variable<double>(potassiumPct.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FertilizerLogsCompanion(')
          ..write('id: $id, ')
          ..write('plantId: $plantId, ')
          ..write('appliedAt: $appliedAt, ')
          ..write('productName: $productName, ')
          ..write('concentrationMlPerL: $concentrationMlPerL, ')
          ..write('volumeMl: $volumeMl, ')
          ..write('nitrogenPct: $nitrogenPct, ')
          ..write('phosphorusPct: $phosphorusPct, ')
          ..write('potassiumPct: $potassiumPct, ')
          ..write('note: $note')
          ..write(')'))
        .toString();
  }
}

class $LightLogsTable extends LightLogs
    with TableInfo<$LightLogsTable, LightLog> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LightLogsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _plantIdMeta = const VerificationMeta(
    'plantId',
  );
  @override
  late final GeneratedColumn<int> plantId = GeneratedColumn<int>(
    'plant_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES plants (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _recordedAtMeta = const VerificationMeta(
    'recordedAt',
  );
  @override
  late final GeneratedColumn<DateTime> recordedAt = GeneratedColumn<DateTime>(
    'recorded_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _hoursOfLightMeta = const VerificationMeta(
    'hoursOfLight',
  );
  @override
  late final GeneratedColumn<double> hoursOfLight = GeneratedColumn<double>(
    'hours_of_light',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _intensityLuxMeta = const VerificationMeta(
    'intensityLux',
  );
  @override
  late final GeneratedColumn<int> intensityLux = GeneratedColumn<int>(
    'intensity_lux',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _locationMeta = const VerificationMeta(
    'location',
  );
  @override
  late final GeneratedColumn<String> location = GeneratedColumn<String>(
    'location',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
    'note',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    plantId,
    recordedAt,
    hoursOfLight,
    intensityLux,
    location,
    note,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'light_logs';
  @override
  VerificationContext validateIntegrity(
    Insertable<LightLog> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('plant_id')) {
      context.handle(
        _plantIdMeta,
        plantId.isAcceptableOrUnknown(data['plant_id']!, _plantIdMeta),
      );
    } else if (isInserting) {
      context.missing(_plantIdMeta);
    }
    if (data.containsKey('recorded_at')) {
      context.handle(
        _recordedAtMeta,
        recordedAt.isAcceptableOrUnknown(data['recorded_at']!, _recordedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_recordedAtMeta);
    }
    if (data.containsKey('hours_of_light')) {
      context.handle(
        _hoursOfLightMeta,
        hoursOfLight.isAcceptableOrUnknown(
          data['hours_of_light']!,
          _hoursOfLightMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_hoursOfLightMeta);
    }
    if (data.containsKey('intensity_lux')) {
      context.handle(
        _intensityLuxMeta,
        intensityLux.isAcceptableOrUnknown(
          data['intensity_lux']!,
          _intensityLuxMeta,
        ),
      );
    }
    if (data.containsKey('location')) {
      context.handle(
        _locationMeta,
        location.isAcceptableOrUnknown(data['location']!, _locationMeta),
      );
    }
    if (data.containsKey('note')) {
      context.handle(
        _noteMeta,
        note.isAcceptableOrUnknown(data['note']!, _noteMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  LightLog map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LightLog(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      plantId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}plant_id'],
      )!,
      recordedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}recorded_at'],
      )!,
      hoursOfLight: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}hours_of_light'],
      )!,
      intensityLux: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}intensity_lux'],
      ),
      location: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}location'],
      ),
      note: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}note'],
      ),
    );
  }

  @override
  $LightLogsTable createAlias(String alias) {
    return $LightLogsTable(attachedDatabase, alias);
  }
}

class LightLog extends DataClass implements Insertable<LightLog> {
  final int id;
  final int plantId;
  final DateTime recordedAt;
  final double hoursOfLight;
  final int? intensityLux;
  final String? location;
  final String? note;
  const LightLog({
    required this.id,
    required this.plantId,
    required this.recordedAt,
    required this.hoursOfLight,
    this.intensityLux,
    this.location,
    this.note,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['plant_id'] = Variable<int>(plantId);
    map['recorded_at'] = Variable<DateTime>(recordedAt);
    map['hours_of_light'] = Variable<double>(hoursOfLight);
    if (!nullToAbsent || intensityLux != null) {
      map['intensity_lux'] = Variable<int>(intensityLux);
    }
    if (!nullToAbsent || location != null) {
      map['location'] = Variable<String>(location);
    }
    if (!nullToAbsent || note != null) {
      map['note'] = Variable<String>(note);
    }
    return map;
  }

  LightLogsCompanion toCompanion(bool nullToAbsent) {
    return LightLogsCompanion(
      id: Value(id),
      plantId: Value(plantId),
      recordedAt: Value(recordedAt),
      hoursOfLight: Value(hoursOfLight),
      intensityLux: intensityLux == null && nullToAbsent
          ? const Value.absent()
          : Value(intensityLux),
      location: location == null && nullToAbsent
          ? const Value.absent()
          : Value(location),
      note: note == null && nullToAbsent ? const Value.absent() : Value(note),
    );
  }

  factory LightLog.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LightLog(
      id: serializer.fromJson<int>(json['id']),
      plantId: serializer.fromJson<int>(json['plantId']),
      recordedAt: serializer.fromJson<DateTime>(json['recordedAt']),
      hoursOfLight: serializer.fromJson<double>(json['hoursOfLight']),
      intensityLux: serializer.fromJson<int?>(json['intensityLux']),
      location: serializer.fromJson<String?>(json['location']),
      note: serializer.fromJson<String?>(json['note']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'plantId': serializer.toJson<int>(plantId),
      'recordedAt': serializer.toJson<DateTime>(recordedAt),
      'hoursOfLight': serializer.toJson<double>(hoursOfLight),
      'intensityLux': serializer.toJson<int?>(intensityLux),
      'location': serializer.toJson<String?>(location),
      'note': serializer.toJson<String?>(note),
    };
  }

  LightLog copyWith({
    int? id,
    int? plantId,
    DateTime? recordedAt,
    double? hoursOfLight,
    Value<int?> intensityLux = const Value.absent(),
    Value<String?> location = const Value.absent(),
    Value<String?> note = const Value.absent(),
  }) => LightLog(
    id: id ?? this.id,
    plantId: plantId ?? this.plantId,
    recordedAt: recordedAt ?? this.recordedAt,
    hoursOfLight: hoursOfLight ?? this.hoursOfLight,
    intensityLux: intensityLux.present ? intensityLux.value : this.intensityLux,
    location: location.present ? location.value : this.location,
    note: note.present ? note.value : this.note,
  );
  LightLog copyWithCompanion(LightLogsCompanion data) {
    return LightLog(
      id: data.id.present ? data.id.value : this.id,
      plantId: data.plantId.present ? data.plantId.value : this.plantId,
      recordedAt: data.recordedAt.present
          ? data.recordedAt.value
          : this.recordedAt,
      hoursOfLight: data.hoursOfLight.present
          ? data.hoursOfLight.value
          : this.hoursOfLight,
      intensityLux: data.intensityLux.present
          ? data.intensityLux.value
          : this.intensityLux,
      location: data.location.present ? data.location.value : this.location,
      note: data.note.present ? data.note.value : this.note,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LightLog(')
          ..write('id: $id, ')
          ..write('plantId: $plantId, ')
          ..write('recordedAt: $recordedAt, ')
          ..write('hoursOfLight: $hoursOfLight, ')
          ..write('intensityLux: $intensityLux, ')
          ..write('location: $location, ')
          ..write('note: $note')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    plantId,
    recordedAt,
    hoursOfLight,
    intensityLux,
    location,
    note,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LightLog &&
          other.id == this.id &&
          other.plantId == this.plantId &&
          other.recordedAt == this.recordedAt &&
          other.hoursOfLight == this.hoursOfLight &&
          other.intensityLux == this.intensityLux &&
          other.location == this.location &&
          other.note == this.note);
}

class LightLogsCompanion extends UpdateCompanion<LightLog> {
  final Value<int> id;
  final Value<int> plantId;
  final Value<DateTime> recordedAt;
  final Value<double> hoursOfLight;
  final Value<int?> intensityLux;
  final Value<String?> location;
  final Value<String?> note;
  const LightLogsCompanion({
    this.id = const Value.absent(),
    this.plantId = const Value.absent(),
    this.recordedAt = const Value.absent(),
    this.hoursOfLight = const Value.absent(),
    this.intensityLux = const Value.absent(),
    this.location = const Value.absent(),
    this.note = const Value.absent(),
  });
  LightLogsCompanion.insert({
    this.id = const Value.absent(),
    required int plantId,
    required DateTime recordedAt,
    required double hoursOfLight,
    this.intensityLux = const Value.absent(),
    this.location = const Value.absent(),
    this.note = const Value.absent(),
  }) : plantId = Value(plantId),
       recordedAt = Value(recordedAt),
       hoursOfLight = Value(hoursOfLight);
  static Insertable<LightLog> custom({
    Expression<int>? id,
    Expression<int>? plantId,
    Expression<DateTime>? recordedAt,
    Expression<double>? hoursOfLight,
    Expression<int>? intensityLux,
    Expression<String>? location,
    Expression<String>? note,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (plantId != null) 'plant_id': plantId,
      if (recordedAt != null) 'recorded_at': recordedAt,
      if (hoursOfLight != null) 'hours_of_light': hoursOfLight,
      if (intensityLux != null) 'intensity_lux': intensityLux,
      if (location != null) 'location': location,
      if (note != null) 'note': note,
    });
  }

  LightLogsCompanion copyWith({
    Value<int>? id,
    Value<int>? plantId,
    Value<DateTime>? recordedAt,
    Value<double>? hoursOfLight,
    Value<int?>? intensityLux,
    Value<String?>? location,
    Value<String?>? note,
  }) {
    return LightLogsCompanion(
      id: id ?? this.id,
      plantId: plantId ?? this.plantId,
      recordedAt: recordedAt ?? this.recordedAt,
      hoursOfLight: hoursOfLight ?? this.hoursOfLight,
      intensityLux: intensityLux ?? this.intensityLux,
      location: location ?? this.location,
      note: note ?? this.note,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (plantId.present) {
      map['plant_id'] = Variable<int>(plantId.value);
    }
    if (recordedAt.present) {
      map['recorded_at'] = Variable<DateTime>(recordedAt.value);
    }
    if (hoursOfLight.present) {
      map['hours_of_light'] = Variable<double>(hoursOfLight.value);
    }
    if (intensityLux.present) {
      map['intensity_lux'] = Variable<int>(intensityLux.value);
    }
    if (location.present) {
      map['location'] = Variable<String>(location.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LightLogsCompanion(')
          ..write('id: $id, ')
          ..write('plantId: $plantId, ')
          ..write('recordedAt: $recordedAt, ')
          ..write('hoursOfLight: $hoursOfLight, ')
          ..write('intensityLux: $intensityLux, ')
          ..write('location: $location, ')
          ..write('note: $note')
          ..write(')'))
        .toString();
  }
}

class $PestIncidentsTable extends PestIncidents
    with TableInfo<$PestIncidentsTable, PestIncident> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PestIncidentsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _plantIdMeta = const VerificationMeta(
    'plantId',
  );
  @override
  late final GeneratedColumn<int> plantId = GeneratedColumn<int>(
    'plant_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES plants (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _detectedAtMeta = const VerificationMeta(
    'detectedAt',
  );
  @override
  late final GeneratedColumn<DateTime> detectedAt = GeneratedColumn<DateTime>(
    'detected_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _pestNameMeta = const VerificationMeta(
    'pestName',
  );
  @override
  late final GeneratedColumn<String> pestName = GeneratedColumn<String>(
    'pest_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _severityMeta = const VerificationMeta(
    'severity',
  );
  @override
  late final GeneratedColumn<String> severity = GeneratedColumn<String>(
    'severity',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
    'note',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _resolvedAtMeta = const VerificationMeta(
    'resolvedAt',
  );
  @override
  late final GeneratedColumn<DateTime> resolvedAt = GeneratedColumn<DateTime>(
    'resolved_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    plantId,
    detectedAt,
    pestName,
    severity,
    status,
    note,
    resolvedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'pest_incidents';
  @override
  VerificationContext validateIntegrity(
    Insertable<PestIncident> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('plant_id')) {
      context.handle(
        _plantIdMeta,
        plantId.isAcceptableOrUnknown(data['plant_id']!, _plantIdMeta),
      );
    } else if (isInserting) {
      context.missing(_plantIdMeta);
    }
    if (data.containsKey('detected_at')) {
      context.handle(
        _detectedAtMeta,
        detectedAt.isAcceptableOrUnknown(data['detected_at']!, _detectedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_detectedAtMeta);
    }
    if (data.containsKey('pest_name')) {
      context.handle(
        _pestNameMeta,
        pestName.isAcceptableOrUnknown(data['pest_name']!, _pestNameMeta),
      );
    } else if (isInserting) {
      context.missing(_pestNameMeta);
    }
    if (data.containsKey('severity')) {
      context.handle(
        _severityMeta,
        severity.isAcceptableOrUnknown(data['severity']!, _severityMeta),
      );
    } else if (isInserting) {
      context.missing(_severityMeta);
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    } else if (isInserting) {
      context.missing(_statusMeta);
    }
    if (data.containsKey('note')) {
      context.handle(
        _noteMeta,
        note.isAcceptableOrUnknown(data['note']!, _noteMeta),
      );
    }
    if (data.containsKey('resolved_at')) {
      context.handle(
        _resolvedAtMeta,
        resolvedAt.isAcceptableOrUnknown(data['resolved_at']!, _resolvedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PestIncident map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PestIncident(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      plantId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}plant_id'],
      )!,
      detectedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}detected_at'],
      )!,
      pestName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}pest_name'],
      )!,
      severity: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}severity'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      note: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}note'],
      ),
      resolvedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}resolved_at'],
      ),
    );
  }

  @override
  $PestIncidentsTable createAlias(String alias) {
    return $PestIncidentsTable(attachedDatabase, alias);
  }
}

class PestIncident extends DataClass implements Insertable<PestIncident> {
  final int id;
  final int plantId;
  final DateTime detectedAt;
  final String pestName;
  final String severity;
  final String status;
  final String? note;
  final DateTime? resolvedAt;
  const PestIncident({
    required this.id,
    required this.plantId,
    required this.detectedAt,
    required this.pestName,
    required this.severity,
    required this.status,
    this.note,
    this.resolvedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['plant_id'] = Variable<int>(plantId);
    map['detected_at'] = Variable<DateTime>(detectedAt);
    map['pest_name'] = Variable<String>(pestName);
    map['severity'] = Variable<String>(severity);
    map['status'] = Variable<String>(status);
    if (!nullToAbsent || note != null) {
      map['note'] = Variable<String>(note);
    }
    if (!nullToAbsent || resolvedAt != null) {
      map['resolved_at'] = Variable<DateTime>(resolvedAt);
    }
    return map;
  }

  PestIncidentsCompanion toCompanion(bool nullToAbsent) {
    return PestIncidentsCompanion(
      id: Value(id),
      plantId: Value(plantId),
      detectedAt: Value(detectedAt),
      pestName: Value(pestName),
      severity: Value(severity),
      status: Value(status),
      note: note == null && nullToAbsent ? const Value.absent() : Value(note),
      resolvedAt: resolvedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(resolvedAt),
    );
  }

  factory PestIncident.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PestIncident(
      id: serializer.fromJson<int>(json['id']),
      plantId: serializer.fromJson<int>(json['plantId']),
      detectedAt: serializer.fromJson<DateTime>(json['detectedAt']),
      pestName: serializer.fromJson<String>(json['pestName']),
      severity: serializer.fromJson<String>(json['severity']),
      status: serializer.fromJson<String>(json['status']),
      note: serializer.fromJson<String?>(json['note']),
      resolvedAt: serializer.fromJson<DateTime?>(json['resolvedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'plantId': serializer.toJson<int>(plantId),
      'detectedAt': serializer.toJson<DateTime>(detectedAt),
      'pestName': serializer.toJson<String>(pestName),
      'severity': serializer.toJson<String>(severity),
      'status': serializer.toJson<String>(status),
      'note': serializer.toJson<String?>(note),
      'resolvedAt': serializer.toJson<DateTime?>(resolvedAt),
    };
  }

  PestIncident copyWith({
    int? id,
    int? plantId,
    DateTime? detectedAt,
    String? pestName,
    String? severity,
    String? status,
    Value<String?> note = const Value.absent(),
    Value<DateTime?> resolvedAt = const Value.absent(),
  }) => PestIncident(
    id: id ?? this.id,
    plantId: plantId ?? this.plantId,
    detectedAt: detectedAt ?? this.detectedAt,
    pestName: pestName ?? this.pestName,
    severity: severity ?? this.severity,
    status: status ?? this.status,
    note: note.present ? note.value : this.note,
    resolvedAt: resolvedAt.present ? resolvedAt.value : this.resolvedAt,
  );
  PestIncident copyWithCompanion(PestIncidentsCompanion data) {
    return PestIncident(
      id: data.id.present ? data.id.value : this.id,
      plantId: data.plantId.present ? data.plantId.value : this.plantId,
      detectedAt: data.detectedAt.present
          ? data.detectedAt.value
          : this.detectedAt,
      pestName: data.pestName.present ? data.pestName.value : this.pestName,
      severity: data.severity.present ? data.severity.value : this.severity,
      status: data.status.present ? data.status.value : this.status,
      note: data.note.present ? data.note.value : this.note,
      resolvedAt: data.resolvedAt.present
          ? data.resolvedAt.value
          : this.resolvedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PestIncident(')
          ..write('id: $id, ')
          ..write('plantId: $plantId, ')
          ..write('detectedAt: $detectedAt, ')
          ..write('pestName: $pestName, ')
          ..write('severity: $severity, ')
          ..write('status: $status, ')
          ..write('note: $note, ')
          ..write('resolvedAt: $resolvedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    plantId,
    detectedAt,
    pestName,
    severity,
    status,
    note,
    resolvedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PestIncident &&
          other.id == this.id &&
          other.plantId == this.plantId &&
          other.detectedAt == this.detectedAt &&
          other.pestName == this.pestName &&
          other.severity == this.severity &&
          other.status == this.status &&
          other.note == this.note &&
          other.resolvedAt == this.resolvedAt);
}

class PestIncidentsCompanion extends UpdateCompanion<PestIncident> {
  final Value<int> id;
  final Value<int> plantId;
  final Value<DateTime> detectedAt;
  final Value<String> pestName;
  final Value<String> severity;
  final Value<String> status;
  final Value<String?> note;
  final Value<DateTime?> resolvedAt;
  const PestIncidentsCompanion({
    this.id = const Value.absent(),
    this.plantId = const Value.absent(),
    this.detectedAt = const Value.absent(),
    this.pestName = const Value.absent(),
    this.severity = const Value.absent(),
    this.status = const Value.absent(),
    this.note = const Value.absent(),
    this.resolvedAt = const Value.absent(),
  });
  PestIncidentsCompanion.insert({
    this.id = const Value.absent(),
    required int plantId,
    required DateTime detectedAt,
    required String pestName,
    required String severity,
    required String status,
    this.note = const Value.absent(),
    this.resolvedAt = const Value.absent(),
  }) : plantId = Value(plantId),
       detectedAt = Value(detectedAt),
       pestName = Value(pestName),
       severity = Value(severity),
       status = Value(status);
  static Insertable<PestIncident> custom({
    Expression<int>? id,
    Expression<int>? plantId,
    Expression<DateTime>? detectedAt,
    Expression<String>? pestName,
    Expression<String>? severity,
    Expression<String>? status,
    Expression<String>? note,
    Expression<DateTime>? resolvedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (plantId != null) 'plant_id': plantId,
      if (detectedAt != null) 'detected_at': detectedAt,
      if (pestName != null) 'pest_name': pestName,
      if (severity != null) 'severity': severity,
      if (status != null) 'status': status,
      if (note != null) 'note': note,
      if (resolvedAt != null) 'resolved_at': resolvedAt,
    });
  }

  PestIncidentsCompanion copyWith({
    Value<int>? id,
    Value<int>? plantId,
    Value<DateTime>? detectedAt,
    Value<String>? pestName,
    Value<String>? severity,
    Value<String>? status,
    Value<String?>? note,
    Value<DateTime?>? resolvedAt,
  }) {
    return PestIncidentsCompanion(
      id: id ?? this.id,
      plantId: plantId ?? this.plantId,
      detectedAt: detectedAt ?? this.detectedAt,
      pestName: pestName ?? this.pestName,
      severity: severity ?? this.severity,
      status: status ?? this.status,
      note: note ?? this.note,
      resolvedAt: resolvedAt ?? this.resolvedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (plantId.present) {
      map['plant_id'] = Variable<int>(plantId.value);
    }
    if (detectedAt.present) {
      map['detected_at'] = Variable<DateTime>(detectedAt.value);
    }
    if (pestName.present) {
      map['pest_name'] = Variable<String>(pestName.value);
    }
    if (severity.present) {
      map['severity'] = Variable<String>(severity.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    if (resolvedAt.present) {
      map['resolved_at'] = Variable<DateTime>(resolvedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PestIncidentsCompanion(')
          ..write('id: $id, ')
          ..write('plantId: $plantId, ')
          ..write('detectedAt: $detectedAt, ')
          ..write('pestName: $pestName, ')
          ..write('severity: $severity, ')
          ..write('status: $status, ')
          ..write('note: $note, ')
          ..write('resolvedAt: $resolvedAt')
          ..write(')'))
        .toString();
  }
}

class $PestTreatmentsTable extends PestTreatments
    with TableInfo<$PestTreatmentsTable, PestTreatment> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PestTreatmentsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _incidentIdMeta = const VerificationMeta(
    'incidentId',
  );
  @override
  late final GeneratedColumn<int> incidentId = GeneratedColumn<int>(
    'incident_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES pest_incidents (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _treatedAtMeta = const VerificationMeta(
    'treatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> treatedAt = GeneratedColumn<DateTime>(
    'treated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _treatmentMeta = const VerificationMeta(
    'treatment',
  );
  @override
  late final GeneratedColumn<String> treatment = GeneratedColumn<String>(
    'treatment',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
    'note',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    incidentId,
    treatedAt,
    treatment,
    note,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'pest_treatments';
  @override
  VerificationContext validateIntegrity(
    Insertable<PestTreatment> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('incident_id')) {
      context.handle(
        _incidentIdMeta,
        incidentId.isAcceptableOrUnknown(data['incident_id']!, _incidentIdMeta),
      );
    } else if (isInserting) {
      context.missing(_incidentIdMeta);
    }
    if (data.containsKey('treated_at')) {
      context.handle(
        _treatedAtMeta,
        treatedAt.isAcceptableOrUnknown(data['treated_at']!, _treatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_treatedAtMeta);
    }
    if (data.containsKey('treatment')) {
      context.handle(
        _treatmentMeta,
        treatment.isAcceptableOrUnknown(data['treatment']!, _treatmentMeta),
      );
    } else if (isInserting) {
      context.missing(_treatmentMeta);
    }
    if (data.containsKey('note')) {
      context.handle(
        _noteMeta,
        note.isAcceptableOrUnknown(data['note']!, _noteMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PestTreatment map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PestTreatment(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      incidentId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}incident_id'],
      )!,
      treatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}treated_at'],
      )!,
      treatment: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}treatment'],
      )!,
      note: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}note'],
      ),
    );
  }

  @override
  $PestTreatmentsTable createAlias(String alias) {
    return $PestTreatmentsTable(attachedDatabase, alias);
  }
}

class PestTreatment extends DataClass implements Insertable<PestTreatment> {
  final int id;
  final int incidentId;
  final DateTime treatedAt;
  final String treatment;
  final String? note;
  const PestTreatment({
    required this.id,
    required this.incidentId,
    required this.treatedAt,
    required this.treatment,
    this.note,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['incident_id'] = Variable<int>(incidentId);
    map['treated_at'] = Variable<DateTime>(treatedAt);
    map['treatment'] = Variable<String>(treatment);
    if (!nullToAbsent || note != null) {
      map['note'] = Variable<String>(note);
    }
    return map;
  }

  PestTreatmentsCompanion toCompanion(bool nullToAbsent) {
    return PestTreatmentsCompanion(
      id: Value(id),
      incidentId: Value(incidentId),
      treatedAt: Value(treatedAt),
      treatment: Value(treatment),
      note: note == null && nullToAbsent ? const Value.absent() : Value(note),
    );
  }

  factory PestTreatment.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PestTreatment(
      id: serializer.fromJson<int>(json['id']),
      incidentId: serializer.fromJson<int>(json['incidentId']),
      treatedAt: serializer.fromJson<DateTime>(json['treatedAt']),
      treatment: serializer.fromJson<String>(json['treatment']),
      note: serializer.fromJson<String?>(json['note']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'incidentId': serializer.toJson<int>(incidentId),
      'treatedAt': serializer.toJson<DateTime>(treatedAt),
      'treatment': serializer.toJson<String>(treatment),
      'note': serializer.toJson<String?>(note),
    };
  }

  PestTreatment copyWith({
    int? id,
    int? incidentId,
    DateTime? treatedAt,
    String? treatment,
    Value<String?> note = const Value.absent(),
  }) => PestTreatment(
    id: id ?? this.id,
    incidentId: incidentId ?? this.incidentId,
    treatedAt: treatedAt ?? this.treatedAt,
    treatment: treatment ?? this.treatment,
    note: note.present ? note.value : this.note,
  );
  PestTreatment copyWithCompanion(PestTreatmentsCompanion data) {
    return PestTreatment(
      id: data.id.present ? data.id.value : this.id,
      incidentId: data.incidentId.present
          ? data.incidentId.value
          : this.incidentId,
      treatedAt: data.treatedAt.present ? data.treatedAt.value : this.treatedAt,
      treatment: data.treatment.present ? data.treatment.value : this.treatment,
      note: data.note.present ? data.note.value : this.note,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PestTreatment(')
          ..write('id: $id, ')
          ..write('incidentId: $incidentId, ')
          ..write('treatedAt: $treatedAt, ')
          ..write('treatment: $treatment, ')
          ..write('note: $note')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, incidentId, treatedAt, treatment, note);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PestTreatment &&
          other.id == this.id &&
          other.incidentId == this.incidentId &&
          other.treatedAt == this.treatedAt &&
          other.treatment == this.treatment &&
          other.note == this.note);
}

class PestTreatmentsCompanion extends UpdateCompanion<PestTreatment> {
  final Value<int> id;
  final Value<int> incidentId;
  final Value<DateTime> treatedAt;
  final Value<String> treatment;
  final Value<String?> note;
  const PestTreatmentsCompanion({
    this.id = const Value.absent(),
    this.incidentId = const Value.absent(),
    this.treatedAt = const Value.absent(),
    this.treatment = const Value.absent(),
    this.note = const Value.absent(),
  });
  PestTreatmentsCompanion.insert({
    this.id = const Value.absent(),
    required int incidentId,
    required DateTime treatedAt,
    required String treatment,
    this.note = const Value.absent(),
  }) : incidentId = Value(incidentId),
       treatedAt = Value(treatedAt),
       treatment = Value(treatment);
  static Insertable<PestTreatment> custom({
    Expression<int>? id,
    Expression<int>? incidentId,
    Expression<DateTime>? treatedAt,
    Expression<String>? treatment,
    Expression<String>? note,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (incidentId != null) 'incident_id': incidentId,
      if (treatedAt != null) 'treated_at': treatedAt,
      if (treatment != null) 'treatment': treatment,
      if (note != null) 'note': note,
    });
  }

  PestTreatmentsCompanion copyWith({
    Value<int>? id,
    Value<int>? incidentId,
    Value<DateTime>? treatedAt,
    Value<String>? treatment,
    Value<String?>? note,
  }) {
    return PestTreatmentsCompanion(
      id: id ?? this.id,
      incidentId: incidentId ?? this.incidentId,
      treatedAt: treatedAt ?? this.treatedAt,
      treatment: treatment ?? this.treatment,
      note: note ?? this.note,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (incidentId.present) {
      map['incident_id'] = Variable<int>(incidentId.value);
    }
    if (treatedAt.present) {
      map['treated_at'] = Variable<DateTime>(treatedAt.value);
    }
    if (treatment.present) {
      map['treatment'] = Variable<String>(treatment.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PestTreatmentsCompanion(')
          ..write('id: $id, ')
          ..write('incidentId: $incidentId, ')
          ..write('treatedAt: $treatedAt, ')
          ..write('treatment: $treatment, ')
          ..write('note: $note')
          ..write(')'))
        .toString();
  }
}

class $PropagationsTable extends Propagations
    with TableInfo<$PropagationsTable, Propagation> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PropagationsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _parentPlantIdMeta = const VerificationMeta(
    'parentPlantId',
  );
  @override
  late final GeneratedColumn<int> parentPlantId = GeneratedColumn<int>(
    'parent_plant_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES plants (id) ON DELETE SET NULL',
    ),
  );
  static const VerificationMeta _methodMeta = const VerificationMeta('method');
  @override
  late final GeneratedColumn<String> method = GeneratedColumn<String>(
    'method',
    aliasedName,
    false,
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
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _rootedAtMeta = const VerificationMeta(
    'rootedAt',
  );
  @override
  late final GeneratedColumn<DateTime> rootedAt = GeneratedColumn<DateTime>(
    'rooted_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _pottedAtMeta = const VerificationMeta(
    'pottedAt',
  );
  @override
  late final GeneratedColumn<DateTime> pottedAt = GeneratedColumn<DateTime>(
    'potted_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
    'note',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    parentPlantId,
    method,
    startedAt,
    status,
    rootedAt,
    pottedAt,
    note,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'propagations';
  @override
  VerificationContext validateIntegrity(
    Insertable<Propagation> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('parent_plant_id')) {
      context.handle(
        _parentPlantIdMeta,
        parentPlantId.isAcceptableOrUnknown(
          data['parent_plant_id']!,
          _parentPlantIdMeta,
        ),
      );
    }
    if (data.containsKey('method')) {
      context.handle(
        _methodMeta,
        method.isAcceptableOrUnknown(data['method']!, _methodMeta),
      );
    } else if (isInserting) {
      context.missing(_methodMeta);
    }
    if (data.containsKey('started_at')) {
      context.handle(
        _startedAtMeta,
        startedAt.isAcceptableOrUnknown(data['started_at']!, _startedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_startedAtMeta);
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    } else if (isInserting) {
      context.missing(_statusMeta);
    }
    if (data.containsKey('rooted_at')) {
      context.handle(
        _rootedAtMeta,
        rootedAt.isAcceptableOrUnknown(data['rooted_at']!, _rootedAtMeta),
      );
    }
    if (data.containsKey('potted_at')) {
      context.handle(
        _pottedAtMeta,
        pottedAt.isAcceptableOrUnknown(data['potted_at']!, _pottedAtMeta),
      );
    }
    if (data.containsKey('note')) {
      context.handle(
        _noteMeta,
        note.isAcceptableOrUnknown(data['note']!, _noteMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Propagation map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Propagation(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      parentPlantId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}parent_plant_id'],
      ),
      method: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}method'],
      )!,
      startedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}started_at'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      rootedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}rooted_at'],
      ),
      pottedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}potted_at'],
      ),
      note: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}note'],
      ),
    );
  }

  @override
  $PropagationsTable createAlias(String alias) {
    return $PropagationsTable(attachedDatabase, alias);
  }
}

class Propagation extends DataClass implements Insertable<Propagation> {
  final int id;
  final int? parentPlantId;
  final String method;
  final DateTime startedAt;
  final String status;
  final DateTime? rootedAt;
  final DateTime? pottedAt;
  final String? note;
  const Propagation({
    required this.id,
    this.parentPlantId,
    required this.method,
    required this.startedAt,
    required this.status,
    this.rootedAt,
    this.pottedAt,
    this.note,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    if (!nullToAbsent || parentPlantId != null) {
      map['parent_plant_id'] = Variable<int>(parentPlantId);
    }
    map['method'] = Variable<String>(method);
    map['started_at'] = Variable<DateTime>(startedAt);
    map['status'] = Variable<String>(status);
    if (!nullToAbsent || rootedAt != null) {
      map['rooted_at'] = Variable<DateTime>(rootedAt);
    }
    if (!nullToAbsent || pottedAt != null) {
      map['potted_at'] = Variable<DateTime>(pottedAt);
    }
    if (!nullToAbsent || note != null) {
      map['note'] = Variable<String>(note);
    }
    return map;
  }

  PropagationsCompanion toCompanion(bool nullToAbsent) {
    return PropagationsCompanion(
      id: Value(id),
      parentPlantId: parentPlantId == null && nullToAbsent
          ? const Value.absent()
          : Value(parentPlantId),
      method: Value(method),
      startedAt: Value(startedAt),
      status: Value(status),
      rootedAt: rootedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(rootedAt),
      pottedAt: pottedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(pottedAt),
      note: note == null && nullToAbsent ? const Value.absent() : Value(note),
    );
  }

  factory Propagation.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Propagation(
      id: serializer.fromJson<int>(json['id']),
      parentPlantId: serializer.fromJson<int?>(json['parentPlantId']),
      method: serializer.fromJson<String>(json['method']),
      startedAt: serializer.fromJson<DateTime>(json['startedAt']),
      status: serializer.fromJson<String>(json['status']),
      rootedAt: serializer.fromJson<DateTime?>(json['rootedAt']),
      pottedAt: serializer.fromJson<DateTime?>(json['pottedAt']),
      note: serializer.fromJson<String?>(json['note']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'parentPlantId': serializer.toJson<int?>(parentPlantId),
      'method': serializer.toJson<String>(method),
      'startedAt': serializer.toJson<DateTime>(startedAt),
      'status': serializer.toJson<String>(status),
      'rootedAt': serializer.toJson<DateTime?>(rootedAt),
      'pottedAt': serializer.toJson<DateTime?>(pottedAt),
      'note': serializer.toJson<String?>(note),
    };
  }

  Propagation copyWith({
    int? id,
    Value<int?> parentPlantId = const Value.absent(),
    String? method,
    DateTime? startedAt,
    String? status,
    Value<DateTime?> rootedAt = const Value.absent(),
    Value<DateTime?> pottedAt = const Value.absent(),
    Value<String?> note = const Value.absent(),
  }) => Propagation(
    id: id ?? this.id,
    parentPlantId: parentPlantId.present
        ? parentPlantId.value
        : this.parentPlantId,
    method: method ?? this.method,
    startedAt: startedAt ?? this.startedAt,
    status: status ?? this.status,
    rootedAt: rootedAt.present ? rootedAt.value : this.rootedAt,
    pottedAt: pottedAt.present ? pottedAt.value : this.pottedAt,
    note: note.present ? note.value : this.note,
  );
  Propagation copyWithCompanion(PropagationsCompanion data) {
    return Propagation(
      id: data.id.present ? data.id.value : this.id,
      parentPlantId: data.parentPlantId.present
          ? data.parentPlantId.value
          : this.parentPlantId,
      method: data.method.present ? data.method.value : this.method,
      startedAt: data.startedAt.present ? data.startedAt.value : this.startedAt,
      status: data.status.present ? data.status.value : this.status,
      rootedAt: data.rootedAt.present ? data.rootedAt.value : this.rootedAt,
      pottedAt: data.pottedAt.present ? data.pottedAt.value : this.pottedAt,
      note: data.note.present ? data.note.value : this.note,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Propagation(')
          ..write('id: $id, ')
          ..write('parentPlantId: $parentPlantId, ')
          ..write('method: $method, ')
          ..write('startedAt: $startedAt, ')
          ..write('status: $status, ')
          ..write('rootedAt: $rootedAt, ')
          ..write('pottedAt: $pottedAt, ')
          ..write('note: $note')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    parentPlantId,
    method,
    startedAt,
    status,
    rootedAt,
    pottedAt,
    note,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Propagation &&
          other.id == this.id &&
          other.parentPlantId == this.parentPlantId &&
          other.method == this.method &&
          other.startedAt == this.startedAt &&
          other.status == this.status &&
          other.rootedAt == this.rootedAt &&
          other.pottedAt == this.pottedAt &&
          other.note == this.note);
}

class PropagationsCompanion extends UpdateCompanion<Propagation> {
  final Value<int> id;
  final Value<int?> parentPlantId;
  final Value<String> method;
  final Value<DateTime> startedAt;
  final Value<String> status;
  final Value<DateTime?> rootedAt;
  final Value<DateTime?> pottedAt;
  final Value<String?> note;
  const PropagationsCompanion({
    this.id = const Value.absent(),
    this.parentPlantId = const Value.absent(),
    this.method = const Value.absent(),
    this.startedAt = const Value.absent(),
    this.status = const Value.absent(),
    this.rootedAt = const Value.absent(),
    this.pottedAt = const Value.absent(),
    this.note = const Value.absent(),
  });
  PropagationsCompanion.insert({
    this.id = const Value.absent(),
    this.parentPlantId = const Value.absent(),
    required String method,
    required DateTime startedAt,
    required String status,
    this.rootedAt = const Value.absent(),
    this.pottedAt = const Value.absent(),
    this.note = const Value.absent(),
  }) : method = Value(method),
       startedAt = Value(startedAt),
       status = Value(status);
  static Insertable<Propagation> custom({
    Expression<int>? id,
    Expression<int>? parentPlantId,
    Expression<String>? method,
    Expression<DateTime>? startedAt,
    Expression<String>? status,
    Expression<DateTime>? rootedAt,
    Expression<DateTime>? pottedAt,
    Expression<String>? note,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (parentPlantId != null) 'parent_plant_id': parentPlantId,
      if (method != null) 'method': method,
      if (startedAt != null) 'started_at': startedAt,
      if (status != null) 'status': status,
      if (rootedAt != null) 'rooted_at': rootedAt,
      if (pottedAt != null) 'potted_at': pottedAt,
      if (note != null) 'note': note,
    });
  }

  PropagationsCompanion copyWith({
    Value<int>? id,
    Value<int?>? parentPlantId,
    Value<String>? method,
    Value<DateTime>? startedAt,
    Value<String>? status,
    Value<DateTime?>? rootedAt,
    Value<DateTime?>? pottedAt,
    Value<String?>? note,
  }) {
    return PropagationsCompanion(
      id: id ?? this.id,
      parentPlantId: parentPlantId ?? this.parentPlantId,
      method: method ?? this.method,
      startedAt: startedAt ?? this.startedAt,
      status: status ?? this.status,
      rootedAt: rootedAt ?? this.rootedAt,
      pottedAt: pottedAt ?? this.pottedAt,
      note: note ?? this.note,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (parentPlantId.present) {
      map['parent_plant_id'] = Variable<int>(parentPlantId.value);
    }
    if (method.present) {
      map['method'] = Variable<String>(method.value);
    }
    if (startedAt.present) {
      map['started_at'] = Variable<DateTime>(startedAt.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (rootedAt.present) {
      map['rooted_at'] = Variable<DateTime>(rootedAt.value);
    }
    if (pottedAt.present) {
      map['potted_at'] = Variable<DateTime>(pottedAt.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PropagationsCompanion(')
          ..write('id: $id, ')
          ..write('parentPlantId: $parentPlantId, ')
          ..write('method: $method, ')
          ..write('startedAt: $startedAt, ')
          ..write('status: $status, ')
          ..write('rootedAt: $rootedAt, ')
          ..write('pottedAt: $pottedAt, ')
          ..write('note: $note')
          ..write(')'))
        .toString();
  }
}

class $PlantTagsTable extends PlantTags
    with TableInfo<$PlantTagsTable, PlantTag> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PlantTagsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _plantIdMeta = const VerificationMeta(
    'plantId',
  );
  @override
  late final GeneratedColumn<int> plantId = GeneratedColumn<int>(
    'plant_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES plants (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _tagMeta = const VerificationMeta('tag');
  @override
  late final GeneratedColumn<String> tag = GeneratedColumn<String>(
    'tag',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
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
  @override
  List<GeneratedColumn> get $columns => [id, plantId, tag, createdAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'plant_tags';
  @override
  VerificationContext validateIntegrity(
    Insertable<PlantTag> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('plant_id')) {
      context.handle(
        _plantIdMeta,
        plantId.isAcceptableOrUnknown(data['plant_id']!, _plantIdMeta),
      );
    } else if (isInserting) {
      context.missing(_plantIdMeta);
    }
    if (data.containsKey('tag')) {
      context.handle(
        _tagMeta,
        tag.isAcceptableOrUnknown(data['tag']!, _tagMeta),
      );
    } else if (isInserting) {
      context.missing(_tagMeta);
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
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PlantTag map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PlantTag(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      plantId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}plant_id'],
      )!,
      tag: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tag'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $PlantTagsTable createAlias(String alias) {
    return $PlantTagsTable(attachedDatabase, alias);
  }
}

class PlantTag extends DataClass implements Insertable<PlantTag> {
  final int id;
  final int plantId;
  final String tag;
  final DateTime createdAt;
  const PlantTag({
    required this.id,
    required this.plantId,
    required this.tag,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['plant_id'] = Variable<int>(plantId);
    map['tag'] = Variable<String>(tag);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  PlantTagsCompanion toCompanion(bool nullToAbsent) {
    return PlantTagsCompanion(
      id: Value(id),
      plantId: Value(plantId),
      tag: Value(tag),
      createdAt: Value(createdAt),
    );
  }

  factory PlantTag.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PlantTag(
      id: serializer.fromJson<int>(json['id']),
      plantId: serializer.fromJson<int>(json['plantId']),
      tag: serializer.fromJson<String>(json['tag']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'plantId': serializer.toJson<int>(plantId),
      'tag': serializer.toJson<String>(tag),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  PlantTag copyWith({
    int? id,
    int? plantId,
    String? tag,
    DateTime? createdAt,
  }) => PlantTag(
    id: id ?? this.id,
    plantId: plantId ?? this.plantId,
    tag: tag ?? this.tag,
    createdAt: createdAt ?? this.createdAt,
  );
  PlantTag copyWithCompanion(PlantTagsCompanion data) {
    return PlantTag(
      id: data.id.present ? data.id.value : this.id,
      plantId: data.plantId.present ? data.plantId.value : this.plantId,
      tag: data.tag.present ? data.tag.value : this.tag,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PlantTag(')
          ..write('id: $id, ')
          ..write('plantId: $plantId, ')
          ..write('tag: $tag, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, plantId, tag, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PlantTag &&
          other.id == this.id &&
          other.plantId == this.plantId &&
          other.tag == this.tag &&
          other.createdAt == this.createdAt);
}

class PlantTagsCompanion extends UpdateCompanion<PlantTag> {
  final Value<int> id;
  final Value<int> plantId;
  final Value<String> tag;
  final Value<DateTime> createdAt;
  const PlantTagsCompanion({
    this.id = const Value.absent(),
    this.plantId = const Value.absent(),
    this.tag = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  PlantTagsCompanion.insert({
    this.id = const Value.absent(),
    required int plantId,
    required String tag,
    required DateTime createdAt,
  }) : plantId = Value(plantId),
       tag = Value(tag),
       createdAt = Value(createdAt);
  static Insertable<PlantTag> custom({
    Expression<int>? id,
    Expression<int>? plantId,
    Expression<String>? tag,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (plantId != null) 'plant_id': plantId,
      if (tag != null) 'tag': tag,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  PlantTagsCompanion copyWith({
    Value<int>? id,
    Value<int>? plantId,
    Value<String>? tag,
    Value<DateTime>? createdAt,
  }) {
    return PlantTagsCompanion(
      id: id ?? this.id,
      plantId: plantId ?? this.plantId,
      tag: tag ?? this.tag,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (plantId.present) {
      map['plant_id'] = Variable<int>(plantId.value);
    }
    if (tag.present) {
      map['tag'] = Variable<String>(tag.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PlantTagsCompanion(')
          ..write('id: $id, ')
          ..write('plantId: $plantId, ')
          ..write('tag: $tag, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $WishlistItemsTable extends WishlistItems
    with TableInfo<$WishlistItemsTable, WishlistItem> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $WishlistItemsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _speciesMeta = const VerificationMeta(
    'species',
  );
  @override
  late final GeneratedColumn<String> species = GeneratedColumn<String>(
    'species',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _priorityMeta = const VerificationMeta(
    'priority',
  );
  @override
  late final GeneratedColumn<String> priority = GeneratedColumn<String>(
    'priority',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _targetPriceCentsMeta = const VerificationMeta(
    'targetPriceCents',
  );
  @override
  late final GeneratedColumn<int> targetPriceCents = GeneratedColumn<int>(
    'target_price_cents',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isAcquiredMeta = const VerificationMeta(
    'isAcquired',
  );
  @override
  late final GeneratedColumn<bool> isAcquired = GeneratedColumn<bool>(
    'is_acquired',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_acquired" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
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
  static const VerificationMeta _acquiredAtMeta = const VerificationMeta(
    'acquiredAt',
  );
  @override
  late final GeneratedColumn<DateTime> acquiredAt = GeneratedColumn<DateTime>(
    'acquired_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    species,
    priority,
    targetPriceCents,
    notes,
    isAcquired,
    createdAt,
    acquiredAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'wishlist_items';
  @override
  VerificationContext validateIntegrity(
    Insertable<WishlistItem> instance, {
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
    if (data.containsKey('species')) {
      context.handle(
        _speciesMeta,
        species.isAcceptableOrUnknown(data['species']!, _speciesMeta),
      );
    }
    if (data.containsKey('priority')) {
      context.handle(
        _priorityMeta,
        priority.isAcceptableOrUnknown(data['priority']!, _priorityMeta),
      );
    } else if (isInserting) {
      context.missing(_priorityMeta);
    }
    if (data.containsKey('target_price_cents')) {
      context.handle(
        _targetPriceCentsMeta,
        targetPriceCents.isAcceptableOrUnknown(
          data['target_price_cents']!,
          _targetPriceCentsMeta,
        ),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('is_acquired')) {
      context.handle(
        _isAcquiredMeta,
        isAcquired.isAcceptableOrUnknown(data['is_acquired']!, _isAcquiredMeta),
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
    if (data.containsKey('acquired_at')) {
      context.handle(
        _acquiredAtMeta,
        acquiredAt.isAcceptableOrUnknown(data['acquired_at']!, _acquiredAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  WishlistItem map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return WishlistItem(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      species: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}species'],
      ),
      priority: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}priority'],
      )!,
      targetPriceCents: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}target_price_cents'],
      ),
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
      isAcquired: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_acquired'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      acquiredAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}acquired_at'],
      ),
    );
  }

  @override
  $WishlistItemsTable createAlias(String alias) {
    return $WishlistItemsTable(attachedDatabase, alias);
  }
}

class WishlistItem extends DataClass implements Insertable<WishlistItem> {
  final int id;
  final String name;
  final String? species;
  final String priority;
  final int? targetPriceCents;
  final String? notes;
  final bool isAcquired;
  final DateTime createdAt;
  final DateTime? acquiredAt;
  const WishlistItem({
    required this.id,
    required this.name,
    this.species,
    required this.priority,
    this.targetPriceCents,
    this.notes,
    required this.isAcquired,
    required this.createdAt,
    this.acquiredAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || species != null) {
      map['species'] = Variable<String>(species);
    }
    map['priority'] = Variable<String>(priority);
    if (!nullToAbsent || targetPriceCents != null) {
      map['target_price_cents'] = Variable<int>(targetPriceCents);
    }
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    map['is_acquired'] = Variable<bool>(isAcquired);
    map['created_at'] = Variable<DateTime>(createdAt);
    if (!nullToAbsent || acquiredAt != null) {
      map['acquired_at'] = Variable<DateTime>(acquiredAt);
    }
    return map;
  }

  WishlistItemsCompanion toCompanion(bool nullToAbsent) {
    return WishlistItemsCompanion(
      id: Value(id),
      name: Value(name),
      species: species == null && nullToAbsent
          ? const Value.absent()
          : Value(species),
      priority: Value(priority),
      targetPriceCents: targetPriceCents == null && nullToAbsent
          ? const Value.absent()
          : Value(targetPriceCents),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
      isAcquired: Value(isAcquired),
      createdAt: Value(createdAt),
      acquiredAt: acquiredAt == null && nullToAbsent
          ? const Value.absent()
          : Value(acquiredAt),
    );
  }

  factory WishlistItem.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return WishlistItem(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      species: serializer.fromJson<String?>(json['species']),
      priority: serializer.fromJson<String>(json['priority']),
      targetPriceCents: serializer.fromJson<int?>(json['targetPriceCents']),
      notes: serializer.fromJson<String?>(json['notes']),
      isAcquired: serializer.fromJson<bool>(json['isAcquired']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      acquiredAt: serializer.fromJson<DateTime?>(json['acquiredAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'species': serializer.toJson<String?>(species),
      'priority': serializer.toJson<String>(priority),
      'targetPriceCents': serializer.toJson<int?>(targetPriceCents),
      'notes': serializer.toJson<String?>(notes),
      'isAcquired': serializer.toJson<bool>(isAcquired),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'acquiredAt': serializer.toJson<DateTime?>(acquiredAt),
    };
  }

  WishlistItem copyWith({
    int? id,
    String? name,
    Value<String?> species = const Value.absent(),
    String? priority,
    Value<int?> targetPriceCents = const Value.absent(),
    Value<String?> notes = const Value.absent(),
    bool? isAcquired,
    DateTime? createdAt,
    Value<DateTime?> acquiredAt = const Value.absent(),
  }) => WishlistItem(
    id: id ?? this.id,
    name: name ?? this.name,
    species: species.present ? species.value : this.species,
    priority: priority ?? this.priority,
    targetPriceCents: targetPriceCents.present
        ? targetPriceCents.value
        : this.targetPriceCents,
    notes: notes.present ? notes.value : this.notes,
    isAcquired: isAcquired ?? this.isAcquired,
    createdAt: createdAt ?? this.createdAt,
    acquiredAt: acquiredAt.present ? acquiredAt.value : this.acquiredAt,
  );
  WishlistItem copyWithCompanion(WishlistItemsCompanion data) {
    return WishlistItem(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      species: data.species.present ? data.species.value : this.species,
      priority: data.priority.present ? data.priority.value : this.priority,
      targetPriceCents: data.targetPriceCents.present
          ? data.targetPriceCents.value
          : this.targetPriceCents,
      notes: data.notes.present ? data.notes.value : this.notes,
      isAcquired: data.isAcquired.present
          ? data.isAcquired.value
          : this.isAcquired,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      acquiredAt: data.acquiredAt.present
          ? data.acquiredAt.value
          : this.acquiredAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('WishlistItem(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('species: $species, ')
          ..write('priority: $priority, ')
          ..write('targetPriceCents: $targetPriceCents, ')
          ..write('notes: $notes, ')
          ..write('isAcquired: $isAcquired, ')
          ..write('createdAt: $createdAt, ')
          ..write('acquiredAt: $acquiredAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    species,
    priority,
    targetPriceCents,
    notes,
    isAcquired,
    createdAt,
    acquiredAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is WishlistItem &&
          other.id == this.id &&
          other.name == this.name &&
          other.species == this.species &&
          other.priority == this.priority &&
          other.targetPriceCents == this.targetPriceCents &&
          other.notes == this.notes &&
          other.isAcquired == this.isAcquired &&
          other.createdAt == this.createdAt &&
          other.acquiredAt == this.acquiredAt);
}

class WishlistItemsCompanion extends UpdateCompanion<WishlistItem> {
  final Value<int> id;
  final Value<String> name;
  final Value<String?> species;
  final Value<String> priority;
  final Value<int?> targetPriceCents;
  final Value<String?> notes;
  final Value<bool> isAcquired;
  final Value<DateTime> createdAt;
  final Value<DateTime?> acquiredAt;
  const WishlistItemsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.species = const Value.absent(),
    this.priority = const Value.absent(),
    this.targetPriceCents = const Value.absent(),
    this.notes = const Value.absent(),
    this.isAcquired = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.acquiredAt = const Value.absent(),
  });
  WishlistItemsCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    this.species = const Value.absent(),
    required String priority,
    this.targetPriceCents = const Value.absent(),
    this.notes = const Value.absent(),
    this.isAcquired = const Value.absent(),
    required DateTime createdAt,
    this.acquiredAt = const Value.absent(),
  }) : name = Value(name),
       priority = Value(priority),
       createdAt = Value(createdAt);
  static Insertable<WishlistItem> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<String>? species,
    Expression<String>? priority,
    Expression<int>? targetPriceCents,
    Expression<String>? notes,
    Expression<bool>? isAcquired,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? acquiredAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (species != null) 'species': species,
      if (priority != null) 'priority': priority,
      if (targetPriceCents != null) 'target_price_cents': targetPriceCents,
      if (notes != null) 'notes': notes,
      if (isAcquired != null) 'is_acquired': isAcquired,
      if (createdAt != null) 'created_at': createdAt,
      if (acquiredAt != null) 'acquired_at': acquiredAt,
    });
  }

  WishlistItemsCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<String?>? species,
    Value<String>? priority,
    Value<int?>? targetPriceCents,
    Value<String?>? notes,
    Value<bool>? isAcquired,
    Value<DateTime>? createdAt,
    Value<DateTime?>? acquiredAt,
  }) {
    return WishlistItemsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      species: species ?? this.species,
      priority: priority ?? this.priority,
      targetPriceCents: targetPriceCents ?? this.targetPriceCents,
      notes: notes ?? this.notes,
      isAcquired: isAcquired ?? this.isAcquired,
      createdAt: createdAt ?? this.createdAt,
      acquiredAt: acquiredAt ?? this.acquiredAt,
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
    if (species.present) {
      map['species'] = Variable<String>(species.value);
    }
    if (priority.present) {
      map['priority'] = Variable<String>(priority.value);
    }
    if (targetPriceCents.present) {
      map['target_price_cents'] = Variable<int>(targetPriceCents.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (isAcquired.present) {
      map['is_acquired'] = Variable<bool>(isAcquired.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (acquiredAt.present) {
      map['acquired_at'] = Variable<DateTime>(acquiredAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('WishlistItemsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('species: $species, ')
          ..write('priority: $priority, ')
          ..write('targetPriceCents: $targetPriceCents, ')
          ..write('notes: $notes, ')
          ..write('isAcquired: $isAcquired, ')
          ..write('createdAt: $createdAt, ')
          ..write('acquiredAt: $acquiredAt')
          ..write(')'))
        .toString();
  }
}

class $AchievementUnlocksTable extends AchievementUnlocks
    with TableInfo<$AchievementUnlocksTable, AchievementUnlock> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AchievementUnlocksTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _achievementKeyMeta = const VerificationMeta(
    'achievementKey',
  );
  @override
  late final GeneratedColumn<String> achievementKey = GeneratedColumn<String>(
    'achievement_key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _unlockedAtMeta = const VerificationMeta(
    'unlockedAt',
  );
  @override
  late final GeneratedColumn<DateTime> unlockedAt = GeneratedColumn<DateTime>(
    'unlocked_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, achievementKey, unlockedAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'achievement_unlocks';
  @override
  VerificationContext validateIntegrity(
    Insertable<AchievementUnlock> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('achievement_key')) {
      context.handle(
        _achievementKeyMeta,
        achievementKey.isAcceptableOrUnknown(
          data['achievement_key']!,
          _achievementKeyMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_achievementKeyMeta);
    }
    if (data.containsKey('unlocked_at')) {
      context.handle(
        _unlockedAtMeta,
        unlockedAt.isAcceptableOrUnknown(data['unlocked_at']!, _unlockedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_unlockedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AchievementUnlock map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AchievementUnlock(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      achievementKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}achievement_key'],
      )!,
      unlockedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}unlocked_at'],
      )!,
    );
  }

  @override
  $AchievementUnlocksTable createAlias(String alias) {
    return $AchievementUnlocksTable(attachedDatabase, alias);
  }
}

class AchievementUnlock extends DataClass
    implements Insertable<AchievementUnlock> {
  final int id;
  final String achievementKey;
  final DateTime unlockedAt;
  const AchievementUnlock({
    required this.id,
    required this.achievementKey,
    required this.unlockedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['achievement_key'] = Variable<String>(achievementKey);
    map['unlocked_at'] = Variable<DateTime>(unlockedAt);
    return map;
  }

  AchievementUnlocksCompanion toCompanion(bool nullToAbsent) {
    return AchievementUnlocksCompanion(
      id: Value(id),
      achievementKey: Value(achievementKey),
      unlockedAt: Value(unlockedAt),
    );
  }

  factory AchievementUnlock.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AchievementUnlock(
      id: serializer.fromJson<int>(json['id']),
      achievementKey: serializer.fromJson<String>(json['achievementKey']),
      unlockedAt: serializer.fromJson<DateTime>(json['unlockedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'achievementKey': serializer.toJson<String>(achievementKey),
      'unlockedAt': serializer.toJson<DateTime>(unlockedAt),
    };
  }

  AchievementUnlock copyWith({
    int? id,
    String? achievementKey,
    DateTime? unlockedAt,
  }) => AchievementUnlock(
    id: id ?? this.id,
    achievementKey: achievementKey ?? this.achievementKey,
    unlockedAt: unlockedAt ?? this.unlockedAt,
  );
  AchievementUnlock copyWithCompanion(AchievementUnlocksCompanion data) {
    return AchievementUnlock(
      id: data.id.present ? data.id.value : this.id,
      achievementKey: data.achievementKey.present
          ? data.achievementKey.value
          : this.achievementKey,
      unlockedAt: data.unlockedAt.present
          ? data.unlockedAt.value
          : this.unlockedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AchievementUnlock(')
          ..write('id: $id, ')
          ..write('achievementKey: $achievementKey, ')
          ..write('unlockedAt: $unlockedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, achievementKey, unlockedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AchievementUnlock &&
          other.id == this.id &&
          other.achievementKey == this.achievementKey &&
          other.unlockedAt == this.unlockedAt);
}

class AchievementUnlocksCompanion extends UpdateCompanion<AchievementUnlock> {
  final Value<int> id;
  final Value<String> achievementKey;
  final Value<DateTime> unlockedAt;
  const AchievementUnlocksCompanion({
    this.id = const Value.absent(),
    this.achievementKey = const Value.absent(),
    this.unlockedAt = const Value.absent(),
  });
  AchievementUnlocksCompanion.insert({
    this.id = const Value.absent(),
    required String achievementKey,
    required DateTime unlockedAt,
  }) : achievementKey = Value(achievementKey),
       unlockedAt = Value(unlockedAt);
  static Insertable<AchievementUnlock> custom({
    Expression<int>? id,
    Expression<String>? achievementKey,
    Expression<DateTime>? unlockedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (achievementKey != null) 'achievement_key': achievementKey,
      if (unlockedAt != null) 'unlocked_at': unlockedAt,
    });
  }

  AchievementUnlocksCompanion copyWith({
    Value<int>? id,
    Value<String>? achievementKey,
    Value<DateTime>? unlockedAt,
  }) {
    return AchievementUnlocksCompanion(
      id: id ?? this.id,
      achievementKey: achievementKey ?? this.achievementKey,
      unlockedAt: unlockedAt ?? this.unlockedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (achievementKey.present) {
      map['achievement_key'] = Variable<String>(achievementKey.value);
    }
    if (unlockedAt.present) {
      map['unlocked_at'] = Variable<DateTime>(unlockedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AchievementUnlocksCompanion(')
          ..write('id: $id, ')
          ..write('achievementKey: $achievementKey, ')
          ..write('unlockedAt: $unlockedAt')
          ..write(')'))
        .toString();
  }
}

class $SavedFiltersTable extends SavedFilters
    with TableInfo<$SavedFiltersTable, SavedFilter> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SavedFiltersTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _queryMeta = const VerificationMeta('query');
  @override
  late final GeneratedColumn<String> query = GeneratedColumn<String>(
    'query',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _roomMeta = const VerificationMeta('room');
  @override
  late final GeneratedColumn<String> room = GeneratedColumn<String>(
    'room',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _lightLevelMeta = const VerificationMeta(
    'lightLevel',
  );
  @override
  late final GeneratedColumn<String> lightLevel = GeneratedColumn<String>(
    'light_level',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sortKeyMeta = const VerificationMeta(
    'sortKey',
  );
  @override
  late final GeneratedColumn<String> sortKey = GeneratedColumn<String>(
    'sort_key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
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
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    query,
    room,
    lightLevel,
    sortKey,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'saved_filters';
  @override
  VerificationContext validateIntegrity(
    Insertable<SavedFilter> instance, {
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
    if (data.containsKey('query')) {
      context.handle(
        _queryMeta,
        query.isAcceptableOrUnknown(data['query']!, _queryMeta),
      );
    } else if (isInserting) {
      context.missing(_queryMeta);
    }
    if (data.containsKey('room')) {
      context.handle(
        _roomMeta,
        room.isAcceptableOrUnknown(data['room']!, _roomMeta),
      );
    }
    if (data.containsKey('light_level')) {
      context.handle(
        _lightLevelMeta,
        lightLevel.isAcceptableOrUnknown(data['light_level']!, _lightLevelMeta),
      );
    }
    if (data.containsKey('sort_key')) {
      context.handle(
        _sortKeyMeta,
        sortKey.isAcceptableOrUnknown(data['sort_key']!, _sortKeyMeta),
      );
    } else if (isInserting) {
      context.missing(_sortKeyMeta);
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
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SavedFilter map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SavedFilter(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      query: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}query'],
      )!,
      room: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}room'],
      ),
      lightLevel: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}light_level'],
      ),
      sortKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sort_key'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $SavedFiltersTable createAlias(String alias) {
    return $SavedFiltersTable(attachedDatabase, alias);
  }
}

class SavedFilter extends DataClass implements Insertable<SavedFilter> {
  final int id;
  final String name;
  final String query;
  final String? room;
  final String? lightLevel;
  final String sortKey;
  final DateTime createdAt;
  const SavedFilter({
    required this.id,
    required this.name,
    required this.query,
    this.room,
    this.lightLevel,
    required this.sortKey,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['query'] = Variable<String>(query);
    if (!nullToAbsent || room != null) {
      map['room'] = Variable<String>(room);
    }
    if (!nullToAbsent || lightLevel != null) {
      map['light_level'] = Variable<String>(lightLevel);
    }
    map['sort_key'] = Variable<String>(sortKey);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  SavedFiltersCompanion toCompanion(bool nullToAbsent) {
    return SavedFiltersCompanion(
      id: Value(id),
      name: Value(name),
      query: Value(query),
      room: room == null && nullToAbsent ? const Value.absent() : Value(room),
      lightLevel: lightLevel == null && nullToAbsent
          ? const Value.absent()
          : Value(lightLevel),
      sortKey: Value(sortKey),
      createdAt: Value(createdAt),
    );
  }

  factory SavedFilter.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SavedFilter(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      query: serializer.fromJson<String>(json['query']),
      room: serializer.fromJson<String?>(json['room']),
      lightLevel: serializer.fromJson<String?>(json['lightLevel']),
      sortKey: serializer.fromJson<String>(json['sortKey']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'query': serializer.toJson<String>(query),
      'room': serializer.toJson<String?>(room),
      'lightLevel': serializer.toJson<String?>(lightLevel),
      'sortKey': serializer.toJson<String>(sortKey),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  SavedFilter copyWith({
    int? id,
    String? name,
    String? query,
    Value<String?> room = const Value.absent(),
    Value<String?> lightLevel = const Value.absent(),
    String? sortKey,
    DateTime? createdAt,
  }) => SavedFilter(
    id: id ?? this.id,
    name: name ?? this.name,
    query: query ?? this.query,
    room: room.present ? room.value : this.room,
    lightLevel: lightLevel.present ? lightLevel.value : this.lightLevel,
    sortKey: sortKey ?? this.sortKey,
    createdAt: createdAt ?? this.createdAt,
  );
  SavedFilter copyWithCompanion(SavedFiltersCompanion data) {
    return SavedFilter(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      query: data.query.present ? data.query.value : this.query,
      room: data.room.present ? data.room.value : this.room,
      lightLevel: data.lightLevel.present
          ? data.lightLevel.value
          : this.lightLevel,
      sortKey: data.sortKey.present ? data.sortKey.value : this.sortKey,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SavedFilter(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('query: $query, ')
          ..write('room: $room, ')
          ..write('lightLevel: $lightLevel, ')
          ..write('sortKey: $sortKey, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, name, query, room, lightLevel, sortKey, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SavedFilter &&
          other.id == this.id &&
          other.name == this.name &&
          other.query == this.query &&
          other.room == this.room &&
          other.lightLevel == this.lightLevel &&
          other.sortKey == this.sortKey &&
          other.createdAt == this.createdAt);
}

class SavedFiltersCompanion extends UpdateCompanion<SavedFilter> {
  final Value<int> id;
  final Value<String> name;
  final Value<String> query;
  final Value<String?> room;
  final Value<String?> lightLevel;
  final Value<String> sortKey;
  final Value<DateTime> createdAt;
  const SavedFiltersCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.query = const Value.absent(),
    this.room = const Value.absent(),
    this.lightLevel = const Value.absent(),
    this.sortKey = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  SavedFiltersCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    required String query,
    this.room = const Value.absent(),
    this.lightLevel = const Value.absent(),
    required String sortKey,
    required DateTime createdAt,
  }) : name = Value(name),
       query = Value(query),
       sortKey = Value(sortKey),
       createdAt = Value(createdAt);
  static Insertable<SavedFilter> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<String>? query,
    Expression<String>? room,
    Expression<String>? lightLevel,
    Expression<String>? sortKey,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (query != null) 'query': query,
      if (room != null) 'room': room,
      if (lightLevel != null) 'light_level': lightLevel,
      if (sortKey != null) 'sort_key': sortKey,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  SavedFiltersCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<String>? query,
    Value<String?>? room,
    Value<String?>? lightLevel,
    Value<String>? sortKey,
    Value<DateTime>? createdAt,
  }) {
    return SavedFiltersCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      query: query ?? this.query,
      room: room ?? this.room,
      lightLevel: lightLevel ?? this.lightLevel,
      sortKey: sortKey ?? this.sortKey,
      createdAt: createdAt ?? this.createdAt,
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
    if (query.present) {
      map['query'] = Variable<String>(query.value);
    }
    if (room.present) {
      map['room'] = Variable<String>(room.value);
    }
    if (lightLevel.present) {
      map['light_level'] = Variable<String>(lightLevel.value);
    }
    if (sortKey.present) {
      map['sort_key'] = Variable<String>(sortKey.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SavedFiltersCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('query: $query, ')
          ..write('room: $room, ')
          ..write('lightLevel: $lightLevel, ')
          ..write('sortKey: $sortKey, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $PlantPhotosTable extends PlantPhotos
    with TableInfo<$PlantPhotosTable, PlantPhoto> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PlantPhotosTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _plantIdMeta = const VerificationMeta(
    'plantId',
  );
  @override
  late final GeneratedColumn<int> plantId = GeneratedColumn<int>(
    'plant_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES plants (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _photoPathMeta = const VerificationMeta(
    'photoPath',
  );
  @override
  late final GeneratedColumn<String> photoPath = GeneratedColumn<String>(
    'photo_path',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _takenAtMeta = const VerificationMeta(
    'takenAt',
  );
  @override
  late final GeneratedColumn<DateTime> takenAt = GeneratedColumn<DateTime>(
    'taken_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _captionMeta = const VerificationMeta(
    'caption',
  );
  @override
  late final GeneratedColumn<String> caption = GeneratedColumn<String>(
    'caption',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    plantId,
    photoPath,
    takenAt,
    caption,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'plant_photos';
  @override
  VerificationContext validateIntegrity(
    Insertable<PlantPhoto> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('plant_id')) {
      context.handle(
        _plantIdMeta,
        plantId.isAcceptableOrUnknown(data['plant_id']!, _plantIdMeta),
      );
    } else if (isInserting) {
      context.missing(_plantIdMeta);
    }
    if (data.containsKey('photo_path')) {
      context.handle(
        _photoPathMeta,
        photoPath.isAcceptableOrUnknown(data['photo_path']!, _photoPathMeta),
      );
    } else if (isInserting) {
      context.missing(_photoPathMeta);
    }
    if (data.containsKey('taken_at')) {
      context.handle(
        _takenAtMeta,
        takenAt.isAcceptableOrUnknown(data['taken_at']!, _takenAtMeta),
      );
    } else if (isInserting) {
      context.missing(_takenAtMeta);
    }
    if (data.containsKey('caption')) {
      context.handle(
        _captionMeta,
        caption.isAcceptableOrUnknown(data['caption']!, _captionMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PlantPhoto map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PlantPhoto(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      plantId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}plant_id'],
      )!,
      photoPath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}photo_path'],
      )!,
      takenAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}taken_at'],
      )!,
      caption: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}caption'],
      ),
    );
  }

  @override
  $PlantPhotosTable createAlias(String alias) {
    return $PlantPhotosTable(attachedDatabase, alias);
  }
}

class PlantPhoto extends DataClass implements Insertable<PlantPhoto> {
  final int id;
  final int plantId;
  final String photoPath;
  final DateTime takenAt;
  final String? caption;
  const PlantPhoto({
    required this.id,
    required this.plantId,
    required this.photoPath,
    required this.takenAt,
    this.caption,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['plant_id'] = Variable<int>(plantId);
    map['photo_path'] = Variable<String>(photoPath);
    map['taken_at'] = Variable<DateTime>(takenAt);
    if (!nullToAbsent || caption != null) {
      map['caption'] = Variable<String>(caption);
    }
    return map;
  }

  PlantPhotosCompanion toCompanion(bool nullToAbsent) {
    return PlantPhotosCompanion(
      id: Value(id),
      plantId: Value(plantId),
      photoPath: Value(photoPath),
      takenAt: Value(takenAt),
      caption: caption == null && nullToAbsent
          ? const Value.absent()
          : Value(caption),
    );
  }

  factory PlantPhoto.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PlantPhoto(
      id: serializer.fromJson<int>(json['id']),
      plantId: serializer.fromJson<int>(json['plantId']),
      photoPath: serializer.fromJson<String>(json['photoPath']),
      takenAt: serializer.fromJson<DateTime>(json['takenAt']),
      caption: serializer.fromJson<String?>(json['caption']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'plantId': serializer.toJson<int>(plantId),
      'photoPath': serializer.toJson<String>(photoPath),
      'takenAt': serializer.toJson<DateTime>(takenAt),
      'caption': serializer.toJson<String?>(caption),
    };
  }

  PlantPhoto copyWith({
    int? id,
    int? plantId,
    String? photoPath,
    DateTime? takenAt,
    Value<String?> caption = const Value.absent(),
  }) => PlantPhoto(
    id: id ?? this.id,
    plantId: plantId ?? this.plantId,
    photoPath: photoPath ?? this.photoPath,
    takenAt: takenAt ?? this.takenAt,
    caption: caption.present ? caption.value : this.caption,
  );
  PlantPhoto copyWithCompanion(PlantPhotosCompanion data) {
    return PlantPhoto(
      id: data.id.present ? data.id.value : this.id,
      plantId: data.plantId.present ? data.plantId.value : this.plantId,
      photoPath: data.photoPath.present ? data.photoPath.value : this.photoPath,
      takenAt: data.takenAt.present ? data.takenAt.value : this.takenAt,
      caption: data.caption.present ? data.caption.value : this.caption,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PlantPhoto(')
          ..write('id: $id, ')
          ..write('plantId: $plantId, ')
          ..write('photoPath: $photoPath, ')
          ..write('takenAt: $takenAt, ')
          ..write('caption: $caption')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, plantId, photoPath, takenAt, caption);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PlantPhoto &&
          other.id == this.id &&
          other.plantId == this.plantId &&
          other.photoPath == this.photoPath &&
          other.takenAt == this.takenAt &&
          other.caption == this.caption);
}

class PlantPhotosCompanion extends UpdateCompanion<PlantPhoto> {
  final Value<int> id;
  final Value<int> plantId;
  final Value<String> photoPath;
  final Value<DateTime> takenAt;
  final Value<String?> caption;
  const PlantPhotosCompanion({
    this.id = const Value.absent(),
    this.plantId = const Value.absent(),
    this.photoPath = const Value.absent(),
    this.takenAt = const Value.absent(),
    this.caption = const Value.absent(),
  });
  PlantPhotosCompanion.insert({
    this.id = const Value.absent(),
    required int plantId,
    required String photoPath,
    required DateTime takenAt,
    this.caption = const Value.absent(),
  }) : plantId = Value(plantId),
       photoPath = Value(photoPath),
       takenAt = Value(takenAt);
  static Insertable<PlantPhoto> custom({
    Expression<int>? id,
    Expression<int>? plantId,
    Expression<String>? photoPath,
    Expression<DateTime>? takenAt,
    Expression<String>? caption,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (plantId != null) 'plant_id': plantId,
      if (photoPath != null) 'photo_path': photoPath,
      if (takenAt != null) 'taken_at': takenAt,
      if (caption != null) 'caption': caption,
    });
  }

  PlantPhotosCompanion copyWith({
    Value<int>? id,
    Value<int>? plantId,
    Value<String>? photoPath,
    Value<DateTime>? takenAt,
    Value<String?>? caption,
  }) {
    return PlantPhotosCompanion(
      id: id ?? this.id,
      plantId: plantId ?? this.plantId,
      photoPath: photoPath ?? this.photoPath,
      takenAt: takenAt ?? this.takenAt,
      caption: caption ?? this.caption,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (plantId.present) {
      map['plant_id'] = Variable<int>(plantId.value);
    }
    if (photoPath.present) {
      map['photo_path'] = Variable<String>(photoPath.value);
    }
    if (takenAt.present) {
      map['taken_at'] = Variable<DateTime>(takenAt.value);
    }
    if (caption.present) {
      map['caption'] = Variable<String>(caption.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PlantPhotosCompanion(')
          ..write('id: $id, ')
          ..write('plantId: $plantId, ')
          ..write('photoPath: $photoPath, ')
          ..write('takenAt: $takenAt, ')
          ..write('caption: $caption')
          ..write(')'))
        .toString();
  }
}

abstract class _$LeafLogDatabase extends GeneratedDatabase {
  _$LeafLogDatabase(QueryExecutor e) : super(e);
  $LeafLogDatabaseManager get managers => $LeafLogDatabaseManager(this);
  late final $PlantsTable plants = $PlantsTable(this);
  late final $CareSchedulesTable careSchedules = $CareSchedulesTable(this);
  late final $CareLogsTable careLogs = $CareLogsTable(this);
  late final $GrowthNotesTable growthNotes = $GrowthNotesTable(this);
  late final $AppSettingsTable appSettings = $AppSettingsTable(this);
  late final $HealthSnapshotsTable healthSnapshots = $HealthSnapshotsTable(
    this,
  );
  late final $WeatherEntriesTable weatherEntries = $WeatherEntriesTable(this);
  late final $FertilizerLogsTable fertilizerLogs = $FertilizerLogsTable(this);
  late final $LightLogsTable lightLogs = $LightLogsTable(this);
  late final $PestIncidentsTable pestIncidents = $PestIncidentsTable(this);
  late final $PestTreatmentsTable pestTreatments = $PestTreatmentsTable(this);
  late final $PropagationsTable propagations = $PropagationsTable(this);
  late final $PlantTagsTable plantTags = $PlantTagsTable(this);
  late final $WishlistItemsTable wishlistItems = $WishlistItemsTable(this);
  late final $AchievementUnlocksTable achievementUnlocks =
      $AchievementUnlocksTable(this);
  late final $SavedFiltersTable savedFilters = $SavedFiltersTable(this);
  late final $PlantPhotosTable plantPhotos = $PlantPhotosTable(this);
  late final Index idxPlantsArchived = Index(
    'idx_plants_archived',
    'CREATE INDEX idx_plants_archived ON plants (is_archived)',
  );
  late final Index idxPlantsRoom = Index(
    'idx_plants_room',
    'CREATE INDEX idx_plants_room ON plants (room)',
  );
  late final Index idxPlantsName = Index(
    'idx_plants_name',
    'CREATE INDEX idx_plants_name ON plants (name)',
  );
  late final Index idxSchedulesPlantActionUnique = Index(
    'idx_schedules_plant_action_unique',
    'CREATE UNIQUE INDEX idx_schedules_plant_action_unique ON care_schedules (plant_id, action_type)',
  );
  late final Index idxSchedulesNextDue = Index(
    'idx_schedules_next_due',
    'CREATE INDEX idx_schedules_next_due ON care_schedules (next_due_at)',
  );
  late final Index idxLogsPlantId = Index(
    'idx_logs_plant_id',
    'CREATE INDEX idx_logs_plant_id ON care_logs (plant_id)',
  );
  late final Index idxLogsPerformedAt = Index(
    'idx_logs_performed_at',
    'CREATE INDEX idx_logs_performed_at ON care_logs (performed_at)',
  );
  late final Index idxLogsActionType = Index(
    'idx_logs_action_type',
    'CREATE INDEX idx_logs_action_type ON care_logs (action_type)',
  );
  late final Index idxGrowthPlantId = Index(
    'idx_growth_plant_id',
    'CREATE INDEX idx_growth_plant_id ON growth_notes (plant_id)',
  );
  late final Index idxGrowthRecordedAt = Index(
    'idx_growth_recorded_at',
    'CREATE INDEX idx_growth_recorded_at ON growth_notes (recorded_at)',
  );
  late final Index idxHealthSnapshotsPlantId = Index(
    'idx_health_snapshots_plant_id',
    'CREATE INDEX idx_health_snapshots_plant_id ON health_snapshots (plant_id)',
  );
  late final Index idxHealthSnapshotsRecordedAt = Index(
    'idx_health_snapshots_recorded_at',
    'CREATE INDEX idx_health_snapshots_recorded_at ON health_snapshots (recorded_at)',
  );
  late final Index idxWeatherEntriesRecordedAt = Index(
    'idx_weather_entries_recorded_at',
    'CREATE INDEX idx_weather_entries_recorded_at ON weather_entries (recorded_at)',
  );
  late final Index idxFertilizerLogsPlantId = Index(
    'idx_fertilizer_logs_plant_id',
    'CREATE INDEX idx_fertilizer_logs_plant_id ON fertilizer_logs (plant_id)',
  );
  late final Index idxFertilizerLogsAppliedAt = Index(
    'idx_fertilizer_logs_applied_at',
    'CREATE INDEX idx_fertilizer_logs_applied_at ON fertilizer_logs (applied_at)',
  );
  late final Index idxLightLogsPlantId = Index(
    'idx_light_logs_plant_id',
    'CREATE INDEX idx_light_logs_plant_id ON light_logs (plant_id)',
  );
  late final Index idxLightLogsRecordedAt = Index(
    'idx_light_logs_recorded_at',
    'CREATE INDEX idx_light_logs_recorded_at ON light_logs (recorded_at)',
  );
  late final Index idxPestIncidentsPlantId = Index(
    'idx_pest_incidents_plant_id',
    'CREATE INDEX idx_pest_incidents_plant_id ON pest_incidents (plant_id)',
  );
  late final Index idxPestIncidentsDetectedAt = Index(
    'idx_pest_incidents_detected_at',
    'CREATE INDEX idx_pest_incidents_detected_at ON pest_incidents (detected_at)',
  );
  late final Index idxPestTreatmentsIncidentId = Index(
    'idx_pest_treatments_incident_id',
    'CREATE INDEX idx_pest_treatments_incident_id ON pest_treatments (incident_id)',
  );
  late final Index idxPestTreatmentsTreatedAt = Index(
    'idx_pest_treatments_treated_at',
    'CREATE INDEX idx_pest_treatments_treated_at ON pest_treatments (treated_at)',
  );
  late final Index idxPropagationsParentPlantId = Index(
    'idx_propagations_parent_plant_id',
    'CREATE INDEX idx_propagations_parent_plant_id ON propagations (parent_plant_id)',
  );
  late final Index idxPropagationsStartedAt = Index(
    'idx_propagations_started_at',
    'CREATE INDEX idx_propagations_started_at ON propagations (started_at)',
  );
  late final Index idxPlantTagsPlantTagUnique = Index(
    'idx_plant_tags_plant_tag_unique',
    'CREATE UNIQUE INDEX idx_plant_tags_plant_tag_unique ON plant_tags (plant_id, tag)',
  );
  late final Index idxPlantTagsPlantId = Index(
    'idx_plant_tags_plant_id',
    'CREATE INDEX idx_plant_tags_plant_id ON plant_tags (plant_id)',
  );
  late final Index idxWishlistItemsCreatedAt = Index(
    'idx_wishlist_items_created_at',
    'CREATE INDEX idx_wishlist_items_created_at ON wishlist_items (created_at)',
  );
  late final Index idxAchievementUnlocksUnlockedAt = Index(
    'idx_achievement_unlocks_unlocked_at',
    'CREATE INDEX idx_achievement_unlocks_unlocked_at ON achievement_unlocks (unlocked_at)',
  );
  late final Index idxSavedFiltersCreatedAt = Index(
    'idx_saved_filters_created_at',
    'CREATE INDEX idx_saved_filters_created_at ON saved_filters (created_at)',
  );
  late final Index idxPlantPhotosPlantId = Index(
    'idx_plant_photos_plant_id',
    'CREATE INDEX idx_plant_photos_plant_id ON plant_photos (plant_id)',
  );
  late final Index idxPlantPhotosTakenAt = Index(
    'idx_plant_photos_taken_at',
    'CREATE INDEX idx_plant_photos_taken_at ON plant_photos (taken_at)',
  );
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    plants,
    careSchedules,
    careLogs,
    growthNotes,
    appSettings,
    healthSnapshots,
    weatherEntries,
    fertilizerLogs,
    lightLogs,
    pestIncidents,
    pestTreatments,
    propagations,
    plantTags,
    wishlistItems,
    achievementUnlocks,
    savedFilters,
    plantPhotos,
    idxPlantsArchived,
    idxPlantsRoom,
    idxPlantsName,
    idxSchedulesPlantActionUnique,
    idxSchedulesNextDue,
    idxLogsPlantId,
    idxLogsPerformedAt,
    idxLogsActionType,
    idxGrowthPlantId,
    idxGrowthRecordedAt,
    idxHealthSnapshotsPlantId,
    idxHealthSnapshotsRecordedAt,
    idxWeatherEntriesRecordedAt,
    idxFertilizerLogsPlantId,
    idxFertilizerLogsAppliedAt,
    idxLightLogsPlantId,
    idxLightLogsRecordedAt,
    idxPestIncidentsPlantId,
    idxPestIncidentsDetectedAt,
    idxPestTreatmentsIncidentId,
    idxPestTreatmentsTreatedAt,
    idxPropagationsParentPlantId,
    idxPropagationsStartedAt,
    idxPlantTagsPlantTagUnique,
    idxPlantTagsPlantId,
    idxWishlistItemsCreatedAt,
    idxAchievementUnlocksUnlockedAt,
    idxSavedFiltersCreatedAt,
    idxPlantPhotosPlantId,
    idxPlantPhotosTakenAt,
  ];
  @override
  StreamQueryUpdateRules get streamUpdateRules => const StreamQueryUpdateRules([
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'plants',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('care_schedules', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'plants',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('care_logs', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'plants',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('growth_notes', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'plants',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('health_snapshots', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'plants',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('fertilizer_logs', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'plants',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('light_logs', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'plants',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('pest_incidents', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'pest_incidents',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('pest_treatments', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'plants',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('propagations', kind: UpdateKind.update)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'plants',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('plant_tags', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'plants',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('plant_photos', kind: UpdateKind.delete)],
    ),
  ]);
}

typedef $$PlantsTableCreateCompanionBuilder = PlantsCompanion Function({
  Value<int> id,
  required String name,
  Value<String?> species,
  Value<String?> room,
  required String lightLevel,
  required int waterIntervalDays,
  Value<int?> fertilizeIntervalDays,
  Value<int?> pruneIntervalDays,
  Value<int?> mistIntervalDays,
  Value<double?> targetTempC,
  Value<int?> targetHumidityPct,
  Value<String?> photoPath,
  Value<String?> notes,
  Value<DateTime?> lastWateredAt,
  Value<DateTime?> lastFertilizedAt,
  Value<DateTime?> lastPrunedAt,
  Value<DateTime?> lastMistedAt,
  Value<bool> isArchived,
  required DateTime createdAt,
  required DateTime updatedAt,
});
typedef $$PlantsTableUpdateCompanionBuilder = PlantsCompanion Function({
  Value<int> id,
  Value<String> name,
  Value<String?> species,
  Value<String?> room,
  Value<String> lightLevel,
  Value<int> waterIntervalDays,
  Value<int?> fertilizeIntervalDays,
  Value<int?> pruneIntervalDays,
  Value<int?> mistIntervalDays,
  Value<double?> targetTempC,
  Value<int?> targetHumidityPct,
  Value<String?> photoPath,
  Value<String?> notes,
  Value<DateTime?> lastWateredAt,
  Value<DateTime?> lastFertilizedAt,
  Value<DateTime?> lastPrunedAt,
  Value<DateTime?> lastMistedAt,
  Value<bool> isArchived,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
});

final class $$PlantsTableReferences
    extends BaseReferences<_$LeafLogDatabase, $PlantsTable, Plant> {
  $$PlantsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$CareSchedulesTable, List<CareSchedule>>
  _careSchedulesRefsTable(_$LeafLogDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.careSchedules,
        aliasName: 'plants__id__care_schedules__plant_id',
      );

  $$CareSchedulesTableProcessedTableManager get careSchedulesRefs {
    final manager = $$CareSchedulesTableTableManager(
      $_db,
      $_db.careSchedules,
    ).filter((f) => f.plantId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_careSchedulesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$CareLogsTable, List<CareLog>> _careLogsRefsTable(
    _$LeafLogDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.careLogs,
    aliasName: 'plants__id__care_logs__plant_id',
  );

  $$CareLogsTableProcessedTableManager get careLogsRefs {
    final manager = $$CareLogsTableTableManager(
      $_db,
      $_db.careLogs,
    ).filter((f) => f.plantId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_careLogsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$GrowthNotesTable, List<GrowthNote>>
  _growthNotesRefsTable(_$LeafLogDatabase db) => MultiTypedResultKey.fromTable(
    db.growthNotes,
    aliasName: 'plants__id__growth_notes__plant_id',
  );

  $$GrowthNotesTableProcessedTableManager get growthNotesRefs {
    final manager = $$GrowthNotesTableTableManager(
      $_db,
      $_db.growthNotes,
    ).filter((f) => f.plantId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_growthNotesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$HealthSnapshotsTable, List<HealthSnapshot>>
  _healthSnapshotsRefsTable(_$LeafLogDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.healthSnapshots,
        aliasName: 'plants__id__health_snapshots__plant_id',
      );

  $$HealthSnapshotsTableProcessedTableManager get healthSnapshotsRefs {
    final manager = $$HealthSnapshotsTableTableManager(
      $_db,
      $_db.healthSnapshots,
    ).filter((f) => f.plantId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _healthSnapshotsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$FertilizerLogsTable, List<FertilizerLog>>
  _fertilizerLogsRefsTable(_$LeafLogDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.fertilizerLogs,
        aliasName: 'plants__id__fertilizer_logs__plant_id',
      );

  $$FertilizerLogsTableProcessedTableManager get fertilizerLogsRefs {
    final manager = $$FertilizerLogsTableTableManager(
      $_db,
      $_db.fertilizerLogs,
    ).filter((f) => f.plantId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_fertilizerLogsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$LightLogsTable, List<LightLog>>
  _lightLogsRefsTable(_$LeafLogDatabase db) => MultiTypedResultKey.fromTable(
    db.lightLogs,
    aliasName: 'plants__id__light_logs__plant_id',
  );

  $$LightLogsTableProcessedTableManager get lightLogsRefs {
    final manager = $$LightLogsTableTableManager(
      $_db,
      $_db.lightLogs,
    ).filter((f) => f.plantId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_lightLogsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$PestIncidentsTable, List<PestIncident>>
  _pestIncidentsRefsTable(_$LeafLogDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.pestIncidents,
        aliasName: 'plants__id__pest_incidents__plant_id',
      );

  $$PestIncidentsTableProcessedTableManager get pestIncidentsRefs {
    final manager = $$PestIncidentsTableTableManager(
      $_db,
      $_db.pestIncidents,
    ).filter((f) => f.plantId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_pestIncidentsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$PropagationsTable, List<Propagation>>
  _propagationsRefsTable(_$LeafLogDatabase db) => MultiTypedResultKey.fromTable(
    db.propagations,
    aliasName: 'plants__id__propagations__parent_plant_id',
  );

  $$PropagationsTableProcessedTableManager get propagationsRefs {
    final manager = $$PropagationsTableTableManager(
      $_db,
      $_db.propagations,
    ).filter((f) => f.parentPlantId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_propagationsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$PlantTagsTable, List<PlantTag>>
  _plantTagsRefsTable(_$LeafLogDatabase db) => MultiTypedResultKey.fromTable(
    db.plantTags,
    aliasName: 'plants__id__plant_tags__plant_id',
  );

  $$PlantTagsTableProcessedTableManager get plantTagsRefs {
    final manager = $$PlantTagsTableTableManager(
      $_db,
      $_db.plantTags,
    ).filter((f) => f.plantId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_plantTagsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$PlantPhotosTable, List<PlantPhoto>>
  _plantPhotosRefsTable(_$LeafLogDatabase db) => MultiTypedResultKey.fromTable(
    db.plantPhotos,
    aliasName: 'plants__id__plant_photos__plant_id',
  );

  $$PlantPhotosTableProcessedTableManager get plantPhotosRefs {
    final manager = $$PlantPhotosTableTableManager(
      $_db,
      $_db.plantPhotos,
    ).filter((f) => f.plantId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_plantPhotosRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$PlantsTableFilterComposer
    extends Composer<_$LeafLogDatabase, $PlantsTable> {
  $$PlantsTableFilterComposer({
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

  ColumnFilters<String> get species => $composableBuilder(
    column: $table.species,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get room => $composableBuilder(
    column: $table.room,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get lightLevel => $composableBuilder(
    column: $table.lightLevel,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get waterIntervalDays => $composableBuilder(
    column: $table.waterIntervalDays,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get fertilizeIntervalDays => $composableBuilder(
    column: $table.fertilizeIntervalDays,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get pruneIntervalDays => $composableBuilder(
    column: $table.pruneIntervalDays,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get mistIntervalDays => $composableBuilder(
    column: $table.mistIntervalDays,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get targetTempC => $composableBuilder(
    column: $table.targetTempC,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get targetHumidityPct => $composableBuilder(
    column: $table.targetHumidityPct,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get photoPath => $composableBuilder(
    column: $table.photoPath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get lastWateredAt => $composableBuilder(
    column: $table.lastWateredAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get lastFertilizedAt => $composableBuilder(
    column: $table.lastFertilizedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get lastPrunedAt => $composableBuilder(
    column: $table.lastPrunedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get lastMistedAt => $composableBuilder(
    column: $table.lastMistedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isArchived => $composableBuilder(
    column: $table.isArchived,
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

  Expression<bool> careSchedulesRefs(
    Expression<bool> Function($$CareSchedulesTableFilterComposer f) f,
  ) {
    final $$CareSchedulesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.careSchedules,
      getReferencedColumn: (t) => t.plantId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CareSchedulesTableFilterComposer(
            $db: $db,
            $table: $db.careSchedules,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> careLogsRefs(
    Expression<bool> Function($$CareLogsTableFilterComposer f) f,
  ) {
    final $$CareLogsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.careLogs,
      getReferencedColumn: (t) => t.plantId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CareLogsTableFilterComposer(
            $db: $db,
            $table: $db.careLogs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> growthNotesRefs(
    Expression<bool> Function($$GrowthNotesTableFilterComposer f) f,
  ) {
    final $$GrowthNotesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.growthNotes,
      getReferencedColumn: (t) => t.plantId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$GrowthNotesTableFilterComposer(
            $db: $db,
            $table: $db.growthNotes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> healthSnapshotsRefs(
    Expression<bool> Function($$HealthSnapshotsTableFilterComposer f) f,
  ) {
    final $$HealthSnapshotsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.healthSnapshots,
      getReferencedColumn: (t) => t.plantId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$HealthSnapshotsTableFilterComposer(
            $db: $db,
            $table: $db.healthSnapshots,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> fertilizerLogsRefs(
    Expression<bool> Function($$FertilizerLogsTableFilterComposer f) f,
  ) {
    final $$FertilizerLogsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.fertilizerLogs,
      getReferencedColumn: (t) => t.plantId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FertilizerLogsTableFilterComposer(
            $db: $db,
            $table: $db.fertilizerLogs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> lightLogsRefs(
    Expression<bool> Function($$LightLogsTableFilterComposer f) f,
  ) {
    final $$LightLogsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.lightLogs,
      getReferencedColumn: (t) => t.plantId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LightLogsTableFilterComposer(
            $db: $db,
            $table: $db.lightLogs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> pestIncidentsRefs(
    Expression<bool> Function($$PestIncidentsTableFilterComposer f) f,
  ) {
    final $$PestIncidentsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.pestIncidents,
      getReferencedColumn: (t) => t.plantId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PestIncidentsTableFilterComposer(
            $db: $db,
            $table: $db.pestIncidents,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> propagationsRefs(
    Expression<bool> Function($$PropagationsTableFilterComposer f) f,
  ) {
    final $$PropagationsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.propagations,
      getReferencedColumn: (t) => t.parentPlantId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PropagationsTableFilterComposer(
            $db: $db,
            $table: $db.propagations,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> plantTagsRefs(
    Expression<bool> Function($$PlantTagsTableFilterComposer f) f,
  ) {
    final $$PlantTagsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.plantTags,
      getReferencedColumn: (t) => t.plantId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PlantTagsTableFilterComposer(
            $db: $db,
            $table: $db.plantTags,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> plantPhotosRefs(
    Expression<bool> Function($$PlantPhotosTableFilterComposer f) f,
  ) {
    final $$PlantPhotosTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.plantPhotos,
      getReferencedColumn: (t) => t.plantId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PlantPhotosTableFilterComposer(
            $db: $db,
            $table: $db.plantPhotos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$PlantsTableOrderingComposer
    extends Composer<_$LeafLogDatabase, $PlantsTable> {
  $$PlantsTableOrderingComposer({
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

  ColumnOrderings<String> get species => $composableBuilder(
    column: $table.species,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get room => $composableBuilder(
    column: $table.room,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get lightLevel => $composableBuilder(
    column: $table.lightLevel,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get waterIntervalDays => $composableBuilder(
    column: $table.waterIntervalDays,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get fertilizeIntervalDays => $composableBuilder(
    column: $table.fertilizeIntervalDays,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get pruneIntervalDays => $composableBuilder(
    column: $table.pruneIntervalDays,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get mistIntervalDays => $composableBuilder(
    column: $table.mistIntervalDays,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get targetTempC => $composableBuilder(
    column: $table.targetTempC,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get targetHumidityPct => $composableBuilder(
    column: $table.targetHumidityPct,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get photoPath => $composableBuilder(
    column: $table.photoPath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get lastWateredAt => $composableBuilder(
    column: $table.lastWateredAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get lastFertilizedAt => $composableBuilder(
    column: $table.lastFertilizedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get lastPrunedAt => $composableBuilder(
    column: $table.lastPrunedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get lastMistedAt => $composableBuilder(
    column: $table.lastMistedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isArchived => $composableBuilder(
    column: $table.isArchived,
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

class $$PlantsTableAnnotationComposer
    extends Composer<_$LeafLogDatabase, $PlantsTable> {
  $$PlantsTableAnnotationComposer({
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

  GeneratedColumn<String> get species =>
      $composableBuilder(column: $table.species, builder: (column) => column);

  GeneratedColumn<String> get room =>
      $composableBuilder(column: $table.room, builder: (column) => column);

  GeneratedColumn<String> get lightLevel => $composableBuilder(
    column: $table.lightLevel,
    builder: (column) => column,
  );

  GeneratedColumn<int> get waterIntervalDays => $composableBuilder(
    column: $table.waterIntervalDays,
    builder: (column) => column,
  );

  GeneratedColumn<int> get fertilizeIntervalDays => $composableBuilder(
    column: $table.fertilizeIntervalDays,
    builder: (column) => column,
  );

  GeneratedColumn<int> get pruneIntervalDays => $composableBuilder(
    column: $table.pruneIntervalDays,
    builder: (column) => column,
  );

  GeneratedColumn<int> get mistIntervalDays => $composableBuilder(
    column: $table.mistIntervalDays,
    builder: (column) => column,
  );

  GeneratedColumn<double> get targetTempC => $composableBuilder(
    column: $table.targetTempC,
    builder: (column) => column,
  );

  GeneratedColumn<int> get targetHumidityPct => $composableBuilder(
    column: $table.targetHumidityPct,
    builder: (column) => column,
  );

  GeneratedColumn<String> get photoPath =>
      $composableBuilder(column: $table.photoPath, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<DateTime> get lastWateredAt => $composableBuilder(
    column: $table.lastWateredAt,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get lastFertilizedAt => $composableBuilder(
    column: $table.lastFertilizedAt,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get lastPrunedAt => $composableBuilder(
    column: $table.lastPrunedAt,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get lastMistedAt => $composableBuilder(
    column: $table.lastMistedAt,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isArchived => $composableBuilder(
    column: $table.isArchived,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  Expression<T> careSchedulesRefs<T extends Object>(
    Expression<T> Function($$CareSchedulesTableAnnotationComposer a) f,
  ) {
    final $$CareSchedulesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.careSchedules,
      getReferencedColumn: (t) => t.plantId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CareSchedulesTableAnnotationComposer(
            $db: $db,
            $table: $db.careSchedules,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> careLogsRefs<T extends Object>(
    Expression<T> Function($$CareLogsTableAnnotationComposer a) f,
  ) {
    final $$CareLogsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.careLogs,
      getReferencedColumn: (t) => t.plantId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CareLogsTableAnnotationComposer(
            $db: $db,
            $table: $db.careLogs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> growthNotesRefs<T extends Object>(
    Expression<T> Function($$GrowthNotesTableAnnotationComposer a) f,
  ) {
    final $$GrowthNotesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.growthNotes,
      getReferencedColumn: (t) => t.plantId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$GrowthNotesTableAnnotationComposer(
            $db: $db,
            $table: $db.growthNotes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> healthSnapshotsRefs<T extends Object>(
    Expression<T> Function($$HealthSnapshotsTableAnnotationComposer a) f,
  ) {
    final $$HealthSnapshotsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.healthSnapshots,
      getReferencedColumn: (t) => t.plantId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$HealthSnapshotsTableAnnotationComposer(
            $db: $db,
            $table: $db.healthSnapshots,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> fertilizerLogsRefs<T extends Object>(
    Expression<T> Function($$FertilizerLogsTableAnnotationComposer a) f,
  ) {
    final $$FertilizerLogsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.fertilizerLogs,
      getReferencedColumn: (t) => t.plantId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FertilizerLogsTableAnnotationComposer(
            $db: $db,
            $table: $db.fertilizerLogs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> lightLogsRefs<T extends Object>(
    Expression<T> Function($$LightLogsTableAnnotationComposer a) f,
  ) {
    final $$LightLogsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.lightLogs,
      getReferencedColumn: (t) => t.plantId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LightLogsTableAnnotationComposer(
            $db: $db,
            $table: $db.lightLogs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> pestIncidentsRefs<T extends Object>(
    Expression<T> Function($$PestIncidentsTableAnnotationComposer a) f,
  ) {
    final $$PestIncidentsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.pestIncidents,
      getReferencedColumn: (t) => t.plantId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PestIncidentsTableAnnotationComposer(
            $db: $db,
            $table: $db.pestIncidents,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> propagationsRefs<T extends Object>(
    Expression<T> Function($$PropagationsTableAnnotationComposer a) f,
  ) {
    final $$PropagationsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.propagations,
      getReferencedColumn: (t) => t.parentPlantId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PropagationsTableAnnotationComposer(
            $db: $db,
            $table: $db.propagations,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> plantTagsRefs<T extends Object>(
    Expression<T> Function($$PlantTagsTableAnnotationComposer a) f,
  ) {
    final $$PlantTagsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.plantTags,
      getReferencedColumn: (t) => t.plantId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PlantTagsTableAnnotationComposer(
            $db: $db,
            $table: $db.plantTags,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> plantPhotosRefs<T extends Object>(
    Expression<T> Function($$PlantPhotosTableAnnotationComposer a) f,
  ) {
    final $$PlantPhotosTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.plantPhotos,
      getReferencedColumn: (t) => t.plantId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PlantPhotosTableAnnotationComposer(
            $db: $db,
            $table: $db.plantPhotos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$PlantsTableTableManager
    extends
        RootTableManager<
          _$LeafLogDatabase,
          $PlantsTable,
          Plant,
          $$PlantsTableFilterComposer,
          $$PlantsTableOrderingComposer,
          $$PlantsTableAnnotationComposer,
          $$PlantsTableCreateCompanionBuilder,
          $$PlantsTableUpdateCompanionBuilder,
          (Plant, $$PlantsTableReferences),
          Plant,
          PrefetchHooks Function({
            bool careSchedulesRefs,
            bool careLogsRefs,
            bool growthNotesRefs,
            bool healthSnapshotsRefs,
            bool fertilizerLogsRefs,
            bool lightLogsRefs,
            bool pestIncidentsRefs,
            bool propagationsRefs,
            bool plantTagsRefs,
            bool plantPhotosRefs,
          })
        > {
  $$PlantsTableTableManager(_$LeafLogDatabase db, $PlantsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PlantsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PlantsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PlantsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String?> species = const Value.absent(),
                Value<String?> room = const Value.absent(),
                Value<String> lightLevel = const Value.absent(),
                Value<int> waterIntervalDays = const Value.absent(),
                Value<int?> fertilizeIntervalDays = const Value.absent(),
                Value<int?> pruneIntervalDays = const Value.absent(),
                Value<int?> mistIntervalDays = const Value.absent(),
                Value<double?> targetTempC = const Value.absent(),
                Value<int?> targetHumidityPct = const Value.absent(),
                Value<String?> photoPath = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<DateTime?> lastWateredAt = const Value.absent(),
                Value<DateTime?> lastFertilizedAt = const Value.absent(),
                Value<DateTime?> lastPrunedAt = const Value.absent(),
                Value<DateTime?> lastMistedAt = const Value.absent(),
                Value<bool> isArchived = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => PlantsCompanion(
                id: id,
                name: name,
                species: species,
                room: room,
                lightLevel: lightLevel,
                waterIntervalDays: waterIntervalDays,
                fertilizeIntervalDays: fertilizeIntervalDays,
                pruneIntervalDays: pruneIntervalDays,
                mistIntervalDays: mistIntervalDays,
                targetTempC: targetTempC,
                targetHumidityPct: targetHumidityPct,
                photoPath: photoPath,
                notes: notes,
                lastWateredAt: lastWateredAt,
                lastFertilizedAt: lastFertilizedAt,
                lastPrunedAt: lastPrunedAt,
                lastMistedAt: lastMistedAt,
                isArchived: isArchived,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                Value<String?> species = const Value.absent(),
                Value<String?> room = const Value.absent(),
                required String lightLevel,
                required int waterIntervalDays,
                Value<int?> fertilizeIntervalDays = const Value.absent(),
                Value<int?> pruneIntervalDays = const Value.absent(),
                Value<int?> mistIntervalDays = const Value.absent(),
                Value<double?> targetTempC = const Value.absent(),
                Value<int?> targetHumidityPct = const Value.absent(),
                Value<String?> photoPath = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<DateTime?> lastWateredAt = const Value.absent(),
                Value<DateTime?> lastFertilizedAt = const Value.absent(),
                Value<DateTime?> lastPrunedAt = const Value.absent(),
                Value<DateTime?> lastMistedAt = const Value.absent(),
                Value<bool> isArchived = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
              }) => PlantsCompanion.insert(
                id: id,
                name: name,
                species: species,
                room: room,
                lightLevel: lightLevel,
                waterIntervalDays: waterIntervalDays,
                fertilizeIntervalDays: fertilizeIntervalDays,
                pruneIntervalDays: pruneIntervalDays,
                mistIntervalDays: mistIntervalDays,
                targetTempC: targetTempC,
                targetHumidityPct: targetHumidityPct,
                photoPath: photoPath,
                notes: notes,
                lastWateredAt: lastWateredAt,
                lastFertilizedAt: lastFertilizedAt,
                lastPrunedAt: lastPrunedAt,
                lastMistedAt: lastMistedAt,
                isArchived: isArchived,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$PlantsTable, Plant>(table),
                  $$PlantsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                careSchedulesRefs = false,
                careLogsRefs = false,
                growthNotesRefs = false,
                healthSnapshotsRefs = false,
                fertilizerLogsRefs = false,
                lightLogsRefs = false,
                pestIncidentsRefs = false,
                propagationsRefs = false,
                plantTagsRefs = false,
                plantPhotosRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (careSchedulesRefs) db.careSchedules,
                    if (careLogsRefs) db.careLogs,
                    if (growthNotesRefs) db.growthNotes,
                    if (healthSnapshotsRefs) db.healthSnapshots,
                    if (fertilizerLogsRefs) db.fertilizerLogs,
                    if (lightLogsRefs) db.lightLogs,
                    if (pestIncidentsRefs) db.pestIncidents,
                    if (propagationsRefs) db.propagations,
                    if (plantTagsRefs) db.plantTags,
                    if (plantPhotosRefs) db.plantPhotos,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (careSchedulesRefs)
                        await $_getPrefetchedDataByColumns<
                          Plant,
                          $PlantsTable,
                          CareSchedule,
                          $CareSchedulesTable
                        >(
                          currentTable: table,
                          referencedTable: $$PlantsTableReferences
                              ._careSchedulesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$PlantsTableReferences(
                                db,
                                table,
                                p0,
                              ).careSchedulesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'plant_id',
                          typedResults: items,
                        ),
                      if (careLogsRefs)
                        await $_getPrefetchedDataByColumns<
                          Plant,
                          $PlantsTable,
                          CareLog,
                          $CareLogsTable
                        >(
                          currentTable: table,
                          referencedTable: $$PlantsTableReferences
                              ._careLogsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$PlantsTableReferences(
                                db,
                                table,
                                p0,
                              ).careLogsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'plant_id',
                          typedResults: items,
                        ),
                      if (growthNotesRefs)
                        await $_getPrefetchedDataByColumns<
                          Plant,
                          $PlantsTable,
                          GrowthNote,
                          $GrowthNotesTable
                        >(
                          currentTable: table,
                          referencedTable: $$PlantsTableReferences
                              ._growthNotesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$PlantsTableReferences(
                                db,
                                table,
                                p0,
                              ).growthNotesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'plant_id',
                          typedResults: items,
                        ),
                      if (healthSnapshotsRefs)
                        await $_getPrefetchedDataByColumns<
                          Plant,
                          $PlantsTable,
                          HealthSnapshot,
                          $HealthSnapshotsTable
                        >(
                          currentTable: table,
                          referencedTable: $$PlantsTableReferences
                              ._healthSnapshotsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$PlantsTableReferences(
                                db,
                                table,
                                p0,
                              ).healthSnapshotsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'plant_id',
                          typedResults: items,
                        ),
                      if (fertilizerLogsRefs)
                        await $_getPrefetchedDataByColumns<
                          Plant,
                          $PlantsTable,
                          FertilizerLog,
                          $FertilizerLogsTable
                        >(
                          currentTable: table,
                          referencedTable: $$PlantsTableReferences
                              ._fertilizerLogsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$PlantsTableReferences(
                                db,
                                table,
                                p0,
                              ).fertilizerLogsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'plant_id',
                          typedResults: items,
                        ),
                      if (lightLogsRefs)
                        await $_getPrefetchedDataByColumns<
                          Plant,
                          $PlantsTable,
                          LightLog,
                          $LightLogsTable
                        >(
                          currentTable: table,
                          referencedTable: $$PlantsTableReferences
                              ._lightLogsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$PlantsTableReferences(
                                db,
                                table,
                                p0,
                              ).lightLogsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'plant_id',
                          typedResults: items,
                        ),
                      if (pestIncidentsRefs)
                        await $_getPrefetchedDataByColumns<
                          Plant,
                          $PlantsTable,
                          PestIncident,
                          $PestIncidentsTable
                        >(
                          currentTable: table,
                          referencedTable: $$PlantsTableReferences
                              ._pestIncidentsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$PlantsTableReferences(
                                db,
                                table,
                                p0,
                              ).pestIncidentsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'plant_id',
                          typedResults: items,
                        ),
                      if (propagationsRefs)
                        await $_getPrefetchedDataByColumns<
                          Plant,
                          $PlantsTable,
                          Propagation,
                          $PropagationsTable
                        >(
                          currentTable: table,
                          referencedTable: $$PlantsTableReferences
                              ._propagationsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$PlantsTableReferences(
                                db,
                                table,
                                p0,
                              ).propagationsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'parent_plant_id',
                          typedResults: items,
                        ),
                      if (plantTagsRefs)
                        await $_getPrefetchedDataByColumns<
                          Plant,
                          $PlantsTable,
                          PlantTag,
                          $PlantTagsTable
                        >(
                          currentTable: table,
                          referencedTable: $$PlantsTableReferences
                              ._plantTagsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$PlantsTableReferences(
                                db,
                                table,
                                p0,
                              ).plantTagsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'plant_id',
                          typedResults: items,
                        ),
                      if (plantPhotosRefs)
                        await $_getPrefetchedDataByColumns<
                          Plant,
                          $PlantsTable,
                          PlantPhoto,
                          $PlantPhotosTable
                        >(
                          currentTable: table,
                          referencedTable: $$PlantsTableReferences
                              ._plantPhotosRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$PlantsTableReferences(
                                db,
                                table,
                                p0,
                              ).plantPhotosRefs,
                          currentColumn: 'id',
                          referencedColumn: 'plant_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$PlantsTableProcessedTableManager =
    ProcessedTableManager<
      _$LeafLogDatabase,
      $PlantsTable,
      Plant,
      $$PlantsTableFilterComposer,
      $$PlantsTableOrderingComposer,
      $$PlantsTableAnnotationComposer,
      $$PlantsTableCreateCompanionBuilder,
      $$PlantsTableUpdateCompanionBuilder,
      (Plant, $$PlantsTableReferences),
      Plant,
      PrefetchHooks Function({
        bool careSchedulesRefs,
        bool careLogsRefs,
        bool growthNotesRefs,
        bool healthSnapshotsRefs,
        bool fertilizerLogsRefs,
        bool lightLogsRefs,
        bool pestIncidentsRefs,
        bool propagationsRefs,
        bool plantTagsRefs,
        bool plantPhotosRefs,
      })
    >;
typedef $$CareSchedulesTableCreateCompanionBuilder =
    CareSchedulesCompanion Function({
      Value<int> id,
      required int plantId,
      required String actionType,
      required int intervalDays,
      Value<DateTime?> lastCompletedAt,
      required DateTime nextDueAt,
      Value<DateTime?> snoozedUntil,
      Value<bool> isEnabled,
    });
typedef $$CareSchedulesTableUpdateCompanionBuilder =
    CareSchedulesCompanion Function({
      Value<int> id,
      Value<int> plantId,
      Value<String> actionType,
      Value<int> intervalDays,
      Value<DateTime?> lastCompletedAt,
      Value<DateTime> nextDueAt,
      Value<DateTime?> snoozedUntil,
      Value<bool> isEnabled,
    });

final class $$CareSchedulesTableReferences
    extends
        BaseReferences<_$LeafLogDatabase, $CareSchedulesTable, CareSchedule> {
  $$CareSchedulesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $PlantsTable _plantIdTable(_$LeafLogDatabase db) =>
      db.plants.createAlias('care_schedules__plant_id__plants__id');

  $$PlantsTableProcessedTableManager get plantId {
    final $_column = $_itemColumn<int>('plant_id')!;

    final manager = $$PlantsTableTableManager(
      $_db,
      $_db.plants,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_plantIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$CareSchedulesTableFilterComposer
    extends Composer<_$LeafLogDatabase, $CareSchedulesTable> {
  $$CareSchedulesTableFilterComposer({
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

  ColumnFilters<String> get actionType => $composableBuilder(
    column: $table.actionType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get intervalDays => $composableBuilder(
    column: $table.intervalDays,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get lastCompletedAt => $composableBuilder(
    column: $table.lastCompletedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get nextDueAt => $composableBuilder(
    column: $table.nextDueAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get snoozedUntil => $composableBuilder(
    column: $table.snoozedUntil,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isEnabled => $composableBuilder(
    column: $table.isEnabled,
    builder: (column) => ColumnFilters(column),
  );

  $$PlantsTableFilterComposer get plantId {
    final $$PlantsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.plantId,
      referencedTable: $db.plants,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PlantsTableFilterComposer(
            $db: $db,
            $table: $db.plants,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CareSchedulesTableOrderingComposer
    extends Composer<_$LeafLogDatabase, $CareSchedulesTable> {
  $$CareSchedulesTableOrderingComposer({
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

  ColumnOrderings<String> get actionType => $composableBuilder(
    column: $table.actionType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get intervalDays => $composableBuilder(
    column: $table.intervalDays,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get lastCompletedAt => $composableBuilder(
    column: $table.lastCompletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get nextDueAt => $composableBuilder(
    column: $table.nextDueAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get snoozedUntil => $composableBuilder(
    column: $table.snoozedUntil,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isEnabled => $composableBuilder(
    column: $table.isEnabled,
    builder: (column) => ColumnOrderings(column),
  );

  $$PlantsTableOrderingComposer get plantId {
    final $$PlantsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.plantId,
      referencedTable: $db.plants,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PlantsTableOrderingComposer(
            $db: $db,
            $table: $db.plants,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CareSchedulesTableAnnotationComposer
    extends Composer<_$LeafLogDatabase, $CareSchedulesTable> {
  $$CareSchedulesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get actionType => $composableBuilder(
    column: $table.actionType,
    builder: (column) => column,
  );

  GeneratedColumn<int> get intervalDays => $composableBuilder(
    column: $table.intervalDays,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get lastCompletedAt => $composableBuilder(
    column: $table.lastCompletedAt,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get nextDueAt =>
      $composableBuilder(column: $table.nextDueAt, builder: (column) => column);

  GeneratedColumn<DateTime> get snoozedUntil => $composableBuilder(
    column: $table.snoozedUntil,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isEnabled =>
      $composableBuilder(column: $table.isEnabled, builder: (column) => column);

  $$PlantsTableAnnotationComposer get plantId {
    final $$PlantsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.plantId,
      referencedTable: $db.plants,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PlantsTableAnnotationComposer(
            $db: $db,
            $table: $db.plants,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CareSchedulesTableTableManager
    extends
        RootTableManager<
          _$LeafLogDatabase,
          $CareSchedulesTable,
          CareSchedule,
          $$CareSchedulesTableFilterComposer,
          $$CareSchedulesTableOrderingComposer,
          $$CareSchedulesTableAnnotationComposer,
          $$CareSchedulesTableCreateCompanionBuilder,
          $$CareSchedulesTableUpdateCompanionBuilder,
          (CareSchedule, $$CareSchedulesTableReferences),
          CareSchedule,
          PrefetchHooks Function({bool plantId})
        > {
  $$CareSchedulesTableTableManager(
    _$LeafLogDatabase db,
    $CareSchedulesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CareSchedulesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CareSchedulesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CareSchedulesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> plantId = const Value.absent(),
                Value<String> actionType = const Value.absent(),
                Value<int> intervalDays = const Value.absent(),
                Value<DateTime?> lastCompletedAt = const Value.absent(),
                Value<DateTime> nextDueAt = const Value.absent(),
                Value<DateTime?> snoozedUntil = const Value.absent(),
                Value<bool> isEnabled = const Value.absent(),
              }) => CareSchedulesCompanion(
                id: id,
                plantId: plantId,
                actionType: actionType,
                intervalDays: intervalDays,
                lastCompletedAt: lastCompletedAt,
                nextDueAt: nextDueAt,
                snoozedUntil: snoozedUntil,
                isEnabled: isEnabled,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int plantId,
                required String actionType,
                required int intervalDays,
                Value<DateTime?> lastCompletedAt = const Value.absent(),
                required DateTime nextDueAt,
                Value<DateTime?> snoozedUntil = const Value.absent(),
                Value<bool> isEnabled = const Value.absent(),
              }) => CareSchedulesCompanion.insert(
                id: id,
                plantId: plantId,
                actionType: actionType,
                intervalDays: intervalDays,
                lastCompletedAt: lastCompletedAt,
                nextDueAt: nextDueAt,
                snoozedUntil: snoozedUntil,
                isEnabled: isEnabled,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$CareSchedulesTable, CareSchedule>(table),
                  $$CareSchedulesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({plantId = false}) {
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
                    if (plantId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.plantId,
                        referencedTable: $$CareSchedulesTableReferences
                            ._plantIdTable(db),
                        referencedColumn: $$CareSchedulesTableReferences
                            ._plantIdTable(db)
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

typedef $$CareSchedulesTableProcessedTableManager =
    ProcessedTableManager<
      _$LeafLogDatabase,
      $CareSchedulesTable,
      CareSchedule,
      $$CareSchedulesTableFilterComposer,
      $$CareSchedulesTableOrderingComposer,
      $$CareSchedulesTableAnnotationComposer,
      $$CareSchedulesTableCreateCompanionBuilder,
      $$CareSchedulesTableUpdateCompanionBuilder,
      (CareSchedule, $$CareSchedulesTableReferences),
      CareSchedule,
      PrefetchHooks Function({bool plantId})
    >;
typedef $$CareLogsTableCreateCompanionBuilder = CareLogsCompanion Function({
  Value<int> id,
  required int plantId,
  required String actionType,
  required DateTime performedAt,
  Value<String?> notes,
  Value<bool> wasSkipped,
  Value<DateTime?> previousDueAt,
  Value<DateTime?> previousLastCompletedAt,
});
typedef $$CareLogsTableUpdateCompanionBuilder = CareLogsCompanion Function({
  Value<int> id,
  Value<int> plantId,
  Value<String> actionType,
  Value<DateTime> performedAt,
  Value<String?> notes,
  Value<bool> wasSkipped,
  Value<DateTime?> previousDueAt,
  Value<DateTime?> previousLastCompletedAt,
});

final class $$CareLogsTableReferences
    extends BaseReferences<_$LeafLogDatabase, $CareLogsTable, CareLog> {
  $$CareLogsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $PlantsTable _plantIdTable(_$LeafLogDatabase db) =>
      db.plants.createAlias('care_logs__plant_id__plants__id');

  $$PlantsTableProcessedTableManager get plantId {
    final $_column = $_itemColumn<int>('plant_id')!;

    final manager = $$PlantsTableTableManager(
      $_db,
      $_db.plants,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_plantIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$CareLogsTableFilterComposer
    extends Composer<_$LeafLogDatabase, $CareLogsTable> {
  $$CareLogsTableFilterComposer({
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

  ColumnFilters<String> get actionType => $composableBuilder(
    column: $table.actionType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get performedAt => $composableBuilder(
    column: $table.performedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get wasSkipped => $composableBuilder(
    column: $table.wasSkipped,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get previousDueAt => $composableBuilder(
    column: $table.previousDueAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get previousLastCompletedAt => $composableBuilder(
    column: $table.previousLastCompletedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$PlantsTableFilterComposer get plantId {
    final $$PlantsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.plantId,
      referencedTable: $db.plants,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PlantsTableFilterComposer(
            $db: $db,
            $table: $db.plants,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CareLogsTableOrderingComposer
    extends Composer<_$LeafLogDatabase, $CareLogsTable> {
  $$CareLogsTableOrderingComposer({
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

  ColumnOrderings<String> get actionType => $composableBuilder(
    column: $table.actionType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get performedAt => $composableBuilder(
    column: $table.performedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get wasSkipped => $composableBuilder(
    column: $table.wasSkipped,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get previousDueAt => $composableBuilder(
    column: $table.previousDueAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get previousLastCompletedAt => $composableBuilder(
    column: $table.previousLastCompletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$PlantsTableOrderingComposer get plantId {
    final $$PlantsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.plantId,
      referencedTable: $db.plants,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PlantsTableOrderingComposer(
            $db: $db,
            $table: $db.plants,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CareLogsTableAnnotationComposer
    extends Composer<_$LeafLogDatabase, $CareLogsTable> {
  $$CareLogsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get actionType => $composableBuilder(
    column: $table.actionType,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get performedAt => $composableBuilder(
    column: $table.performedAt,
    builder: (column) => column,
  );

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<bool> get wasSkipped => $composableBuilder(
    column: $table.wasSkipped,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get previousDueAt => $composableBuilder(
    column: $table.previousDueAt,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get previousLastCompletedAt => $composableBuilder(
    column: $table.previousLastCompletedAt,
    builder: (column) => column,
  );

  $$PlantsTableAnnotationComposer get plantId {
    final $$PlantsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.plantId,
      referencedTable: $db.plants,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PlantsTableAnnotationComposer(
            $db: $db,
            $table: $db.plants,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CareLogsTableTableManager
    extends
        RootTableManager<
          _$LeafLogDatabase,
          $CareLogsTable,
          CareLog,
          $$CareLogsTableFilterComposer,
          $$CareLogsTableOrderingComposer,
          $$CareLogsTableAnnotationComposer,
          $$CareLogsTableCreateCompanionBuilder,
          $$CareLogsTableUpdateCompanionBuilder,
          (CareLog, $$CareLogsTableReferences),
          CareLog,
          PrefetchHooks Function({bool plantId})
        > {
  $$CareLogsTableTableManager(_$LeafLogDatabase db, $CareLogsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CareLogsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CareLogsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CareLogsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> plantId = const Value.absent(),
                Value<String> actionType = const Value.absent(),
                Value<DateTime> performedAt = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<bool> wasSkipped = const Value.absent(),
                Value<DateTime?> previousDueAt = const Value.absent(),
                Value<DateTime?> previousLastCompletedAt = const Value.absent(),
              }) => CareLogsCompanion(
                id: id,
                plantId: plantId,
                actionType: actionType,
                performedAt: performedAt,
                notes: notes,
                wasSkipped: wasSkipped,
                previousDueAt: previousDueAt,
                previousLastCompletedAt: previousLastCompletedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int plantId,
                required String actionType,
                required DateTime performedAt,
                Value<String?> notes = const Value.absent(),
                Value<bool> wasSkipped = const Value.absent(),
                Value<DateTime?> previousDueAt = const Value.absent(),
                Value<DateTime?> previousLastCompletedAt = const Value.absent(),
              }) => CareLogsCompanion.insert(
                id: id,
                plantId: plantId,
                actionType: actionType,
                performedAt: performedAt,
                notes: notes,
                wasSkipped: wasSkipped,
                previousDueAt: previousDueAt,
                previousLastCompletedAt: previousLastCompletedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$CareLogsTable, CareLog>(table),
                  $$CareLogsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({plantId = false}) {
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
                    if (plantId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.plantId,
                        referencedTable: $$CareLogsTableReferences
                            ._plantIdTable(db),
                        referencedColumn: $$CareLogsTableReferences
                            ._plantIdTable(db)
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

typedef $$CareLogsTableProcessedTableManager =
    ProcessedTableManager<
      _$LeafLogDatabase,
      $CareLogsTable,
      CareLog,
      $$CareLogsTableFilterComposer,
      $$CareLogsTableOrderingComposer,
      $$CareLogsTableAnnotationComposer,
      $$CareLogsTableCreateCompanionBuilder,
      $$CareLogsTableUpdateCompanionBuilder,
      (CareLog, $$CareLogsTableReferences),
      CareLog,
      PrefetchHooks Function({bool plantId})
    >;
typedef $$GrowthNotesTableCreateCompanionBuilder =
    GrowthNotesCompanion Function({
      Value<int> id,
      required int plantId,
      required DateTime recordedAt,
      Value<double?> heightCm,
      Value<int?> leafCount,
      Value<String?> note,
    });
typedef $$GrowthNotesTableUpdateCompanionBuilder =
    GrowthNotesCompanion Function({
      Value<int> id,
      Value<int> plantId,
      Value<DateTime> recordedAt,
      Value<double?> heightCm,
      Value<int?> leafCount,
      Value<String?> note,
    });

final class $$GrowthNotesTableReferences
    extends BaseReferences<_$LeafLogDatabase, $GrowthNotesTable, GrowthNote> {
  $$GrowthNotesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $PlantsTable _plantIdTable(_$LeafLogDatabase db) =>
      db.plants.createAlias('growth_notes__plant_id__plants__id');

  $$PlantsTableProcessedTableManager get plantId {
    final $_column = $_itemColumn<int>('plant_id')!;

    final manager = $$PlantsTableTableManager(
      $_db,
      $_db.plants,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_plantIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$GrowthNotesTableFilterComposer
    extends Composer<_$LeafLogDatabase, $GrowthNotesTable> {
  $$GrowthNotesTableFilterComposer({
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

  ColumnFilters<DateTime> get recordedAt => $composableBuilder(
    column: $table.recordedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get heightCm => $composableBuilder(
    column: $table.heightCm,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get leafCount => $composableBuilder(
    column: $table.leafCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnFilters(column),
  );

  $$PlantsTableFilterComposer get plantId {
    final $$PlantsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.plantId,
      referencedTable: $db.plants,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PlantsTableFilterComposer(
            $db: $db,
            $table: $db.plants,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$GrowthNotesTableOrderingComposer
    extends Composer<_$LeafLogDatabase, $GrowthNotesTable> {
  $$GrowthNotesTableOrderingComposer({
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

  ColumnOrderings<DateTime> get recordedAt => $composableBuilder(
    column: $table.recordedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get heightCm => $composableBuilder(
    column: $table.heightCm,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get leafCount => $composableBuilder(
    column: $table.leafCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnOrderings(column),
  );

  $$PlantsTableOrderingComposer get plantId {
    final $$PlantsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.plantId,
      referencedTable: $db.plants,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PlantsTableOrderingComposer(
            $db: $db,
            $table: $db.plants,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$GrowthNotesTableAnnotationComposer
    extends Composer<_$LeafLogDatabase, $GrowthNotesTable> {
  $$GrowthNotesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get recordedAt => $composableBuilder(
    column: $table.recordedAt,
    builder: (column) => column,
  );

  GeneratedColumn<double> get heightCm =>
      $composableBuilder(column: $table.heightCm, builder: (column) => column);

  GeneratedColumn<int> get leafCount =>
      $composableBuilder(column: $table.leafCount, builder: (column) => column);

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);

  $$PlantsTableAnnotationComposer get plantId {
    final $$PlantsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.plantId,
      referencedTable: $db.plants,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PlantsTableAnnotationComposer(
            $db: $db,
            $table: $db.plants,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$GrowthNotesTableTableManager
    extends
        RootTableManager<
          _$LeafLogDatabase,
          $GrowthNotesTable,
          GrowthNote,
          $$GrowthNotesTableFilterComposer,
          $$GrowthNotesTableOrderingComposer,
          $$GrowthNotesTableAnnotationComposer,
          $$GrowthNotesTableCreateCompanionBuilder,
          $$GrowthNotesTableUpdateCompanionBuilder,
          (GrowthNote, $$GrowthNotesTableReferences),
          GrowthNote,
          PrefetchHooks Function({bool plantId})
        > {
  $$GrowthNotesTableTableManager(_$LeafLogDatabase db, $GrowthNotesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$GrowthNotesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$GrowthNotesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$GrowthNotesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> plantId = const Value.absent(),
                Value<DateTime> recordedAt = const Value.absent(),
                Value<double?> heightCm = const Value.absent(),
                Value<int?> leafCount = const Value.absent(),
                Value<String?> note = const Value.absent(),
              }) => GrowthNotesCompanion(
                id: id,
                plantId: plantId,
                recordedAt: recordedAt,
                heightCm: heightCm,
                leafCount: leafCount,
                note: note,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int plantId,
                required DateTime recordedAt,
                Value<double?> heightCm = const Value.absent(),
                Value<int?> leafCount = const Value.absent(),
                Value<String?> note = const Value.absent(),
              }) => GrowthNotesCompanion.insert(
                id: id,
                plantId: plantId,
                recordedAt: recordedAt,
                heightCm: heightCm,
                leafCount: leafCount,
                note: note,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$GrowthNotesTable, GrowthNote>(table),
                  $$GrowthNotesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({plantId = false}) {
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
                    if (plantId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.plantId,
                        referencedTable: $$GrowthNotesTableReferences
                            ._plantIdTable(db),
                        referencedColumn: $$GrowthNotesTableReferences
                            ._plantIdTable(db)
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

typedef $$GrowthNotesTableProcessedTableManager =
    ProcessedTableManager<
      _$LeafLogDatabase,
      $GrowthNotesTable,
      GrowthNote,
      $$GrowthNotesTableFilterComposer,
      $$GrowthNotesTableOrderingComposer,
      $$GrowthNotesTableAnnotationComposer,
      $$GrowthNotesTableCreateCompanionBuilder,
      $$GrowthNotesTableUpdateCompanionBuilder,
      (GrowthNote, $$GrowthNotesTableReferences),
      GrowthNote,
      PrefetchHooks Function({bool plantId})
    >;
typedef $$AppSettingsTableCreateCompanionBuilder =
    AppSettingsCompanion Function({
      Value<int> id,
      Value<String> themeMode,
      Value<String> unitSystem,
      Value<bool> notificationsEnabled,
      Value<int> reminderHour,
      Value<int> reminderMinute,
      Value<bool> onboardingCompleted,
      Value<String?> defaultGreetingName,
      Value<bool> quietHoursEnabled,
      Value<int> quietStartHour,
      Value<int> quietStartMinute,
      Value<int> quietEndHour,
      Value<int> quietEndMinute,
      Value<bool> digestEnabled,
      Value<String> hemisphere,
    });
typedef $$AppSettingsTableUpdateCompanionBuilder =
    AppSettingsCompanion Function({
      Value<int> id,
      Value<String> themeMode,
      Value<String> unitSystem,
      Value<bool> notificationsEnabled,
      Value<int> reminderHour,
      Value<int> reminderMinute,
      Value<bool> onboardingCompleted,
      Value<String?> defaultGreetingName,
      Value<bool> quietHoursEnabled,
      Value<int> quietStartHour,
      Value<int> quietStartMinute,
      Value<int> quietEndHour,
      Value<int> quietEndMinute,
      Value<bool> digestEnabled,
      Value<String> hemisphere,
    });

class $$AppSettingsTableFilterComposer
    extends Composer<_$LeafLogDatabase, $AppSettingsTable> {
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

  ColumnFilters<String> get themeMode => $composableBuilder(
    column: $table.themeMode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get unitSystem => $composableBuilder(
    column: $table.unitSystem,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get notificationsEnabled => $composableBuilder(
    column: $table.notificationsEnabled,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get reminderHour => $composableBuilder(
    column: $table.reminderHour,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get reminderMinute => $composableBuilder(
    column: $table.reminderMinute,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get onboardingCompleted => $composableBuilder(
    column: $table.onboardingCompleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get defaultGreetingName => $composableBuilder(
    column: $table.defaultGreetingName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get quietHoursEnabled => $composableBuilder(
    column: $table.quietHoursEnabled,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get quietStartHour => $composableBuilder(
    column: $table.quietStartHour,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get quietStartMinute => $composableBuilder(
    column: $table.quietStartMinute,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get quietEndHour => $composableBuilder(
    column: $table.quietEndHour,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get quietEndMinute => $composableBuilder(
    column: $table.quietEndMinute,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get digestEnabled => $composableBuilder(
    column: $table.digestEnabled,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get hemisphere => $composableBuilder(
    column: $table.hemisphere,
    builder: (column) => ColumnFilters(column),
  );
}

class $$AppSettingsTableOrderingComposer
    extends Composer<_$LeafLogDatabase, $AppSettingsTable> {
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

  ColumnOrderings<String> get themeMode => $composableBuilder(
    column: $table.themeMode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get unitSystem => $composableBuilder(
    column: $table.unitSystem,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get notificationsEnabled => $composableBuilder(
    column: $table.notificationsEnabled,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get reminderHour => $composableBuilder(
    column: $table.reminderHour,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get reminderMinute => $composableBuilder(
    column: $table.reminderMinute,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get onboardingCompleted => $composableBuilder(
    column: $table.onboardingCompleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get defaultGreetingName => $composableBuilder(
    column: $table.defaultGreetingName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get quietHoursEnabled => $composableBuilder(
    column: $table.quietHoursEnabled,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get quietStartHour => $composableBuilder(
    column: $table.quietStartHour,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get quietStartMinute => $composableBuilder(
    column: $table.quietStartMinute,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get quietEndHour => $composableBuilder(
    column: $table.quietEndHour,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get quietEndMinute => $composableBuilder(
    column: $table.quietEndMinute,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get digestEnabled => $composableBuilder(
    column: $table.digestEnabled,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get hemisphere => $composableBuilder(
    column: $table.hemisphere,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AppSettingsTableAnnotationComposer
    extends Composer<_$LeafLogDatabase, $AppSettingsTable> {
  $$AppSettingsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get themeMode =>
      $composableBuilder(column: $table.themeMode, builder: (column) => column);

  GeneratedColumn<String> get unitSystem => $composableBuilder(
    column: $table.unitSystem,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get notificationsEnabled => $composableBuilder(
    column: $table.notificationsEnabled,
    builder: (column) => column,
  );

  GeneratedColumn<int> get reminderHour => $composableBuilder(
    column: $table.reminderHour,
    builder: (column) => column,
  );

  GeneratedColumn<int> get reminderMinute => $composableBuilder(
    column: $table.reminderMinute,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get onboardingCompleted => $composableBuilder(
    column: $table.onboardingCompleted,
    builder: (column) => column,
  );

  GeneratedColumn<String> get defaultGreetingName => $composableBuilder(
    column: $table.defaultGreetingName,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get quietHoursEnabled => $composableBuilder(
    column: $table.quietHoursEnabled,
    builder: (column) => column,
  );

  GeneratedColumn<int> get quietStartHour => $composableBuilder(
    column: $table.quietStartHour,
    builder: (column) => column,
  );

  GeneratedColumn<int> get quietStartMinute => $composableBuilder(
    column: $table.quietStartMinute,
    builder: (column) => column,
  );

  GeneratedColumn<int> get quietEndHour => $composableBuilder(
    column: $table.quietEndHour,
    builder: (column) => column,
  );

  GeneratedColumn<int> get quietEndMinute => $composableBuilder(
    column: $table.quietEndMinute,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get digestEnabled => $composableBuilder(
    column: $table.digestEnabled,
    builder: (column) => column,
  );

  GeneratedColumn<String> get hemisphere => $composableBuilder(
    column: $table.hemisphere,
    builder: (column) => column,
  );
}

class $$AppSettingsTableTableManager
    extends
        RootTableManager<
          _$LeafLogDatabase,
          $AppSettingsTable,
          AppSetting,
          $$AppSettingsTableFilterComposer,
          $$AppSettingsTableOrderingComposer,
          $$AppSettingsTableAnnotationComposer,
          $$AppSettingsTableCreateCompanionBuilder,
          $$AppSettingsTableUpdateCompanionBuilder,
          (
            AppSetting,
            BaseReferences<_$LeafLogDatabase, $AppSettingsTable, AppSetting>,
          ),
          AppSetting,
          PrefetchHooks Function()
        > {
  $$AppSettingsTableTableManager(_$LeafLogDatabase db, $AppSettingsTable table)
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
                Value<String> themeMode = const Value.absent(),
                Value<String> unitSystem = const Value.absent(),
                Value<bool> notificationsEnabled = const Value.absent(),
                Value<int> reminderHour = const Value.absent(),
                Value<int> reminderMinute = const Value.absent(),
                Value<bool> onboardingCompleted = const Value.absent(),
                Value<String?> defaultGreetingName = const Value.absent(),
                Value<bool> quietHoursEnabled = const Value.absent(),
                Value<int> quietStartHour = const Value.absent(),
                Value<int> quietStartMinute = const Value.absent(),
                Value<int> quietEndHour = const Value.absent(),
                Value<int> quietEndMinute = const Value.absent(),
                Value<bool> digestEnabled = const Value.absent(),
                Value<String> hemisphere = const Value.absent(),
              }) => AppSettingsCompanion(
                id: id,
                themeMode: themeMode,
                unitSystem: unitSystem,
                notificationsEnabled: notificationsEnabled,
                reminderHour: reminderHour,
                reminderMinute: reminderMinute,
                onboardingCompleted: onboardingCompleted,
                defaultGreetingName: defaultGreetingName,
                quietHoursEnabled: quietHoursEnabled,
                quietStartHour: quietStartHour,
                quietStartMinute: quietStartMinute,
                quietEndHour: quietEndHour,
                quietEndMinute: quietEndMinute,
                digestEnabled: digestEnabled,
                hemisphere: hemisphere,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> themeMode = const Value.absent(),
                Value<String> unitSystem = const Value.absent(),
                Value<bool> notificationsEnabled = const Value.absent(),
                Value<int> reminderHour = const Value.absent(),
                Value<int> reminderMinute = const Value.absent(),
                Value<bool> onboardingCompleted = const Value.absent(),
                Value<String?> defaultGreetingName = const Value.absent(),
                Value<bool> quietHoursEnabled = const Value.absent(),
                Value<int> quietStartHour = const Value.absent(),
                Value<int> quietStartMinute = const Value.absent(),
                Value<int> quietEndHour = const Value.absent(),
                Value<int> quietEndMinute = const Value.absent(),
                Value<bool> digestEnabled = const Value.absent(),
                Value<String> hemisphere = const Value.absent(),
              }) => AppSettingsCompanion.insert(
                id: id,
                themeMode: themeMode,
                unitSystem: unitSystem,
                notificationsEnabled: notificationsEnabled,
                reminderHour: reminderHour,
                reminderMinute: reminderMinute,
                onboardingCompleted: onboardingCompleted,
                defaultGreetingName: defaultGreetingName,
                quietHoursEnabled: quietHoursEnabled,
                quietStartHour: quietStartHour,
                quietStartMinute: quietStartMinute,
                quietEndHour: quietEndHour,
                quietEndMinute: quietEndMinute,
                digestEnabled: digestEnabled,
                hemisphere: hemisphere,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$AppSettingsTable, AppSetting>(table),
                  BaseReferences<
                    _$LeafLogDatabase,
                    $AppSettingsTable,
                    AppSetting
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$AppSettingsTableProcessedTableManager =
    ProcessedTableManager<
      _$LeafLogDatabase,
      $AppSettingsTable,
      AppSetting,
      $$AppSettingsTableFilterComposer,
      $$AppSettingsTableOrderingComposer,
      $$AppSettingsTableAnnotationComposer,
      $$AppSettingsTableCreateCompanionBuilder,
      $$AppSettingsTableUpdateCompanionBuilder,
      (
        AppSetting,
        BaseReferences<_$LeafLogDatabase, $AppSettingsTable, AppSetting>,
      ),
      AppSetting,
      PrefetchHooks Function()
    >;
typedef $$HealthSnapshotsTableCreateCompanionBuilder =
    HealthSnapshotsCompanion Function({
      Value<int> id,
      required int plantId,
      required DateTime recordedAt,
      required int scorePercent,
      Value<String?> note,
    });
typedef $$HealthSnapshotsTableUpdateCompanionBuilder =
    HealthSnapshotsCompanion Function({
      Value<int> id,
      Value<int> plantId,
      Value<DateTime> recordedAt,
      Value<int> scorePercent,
      Value<String?> note,
    });

final class $$HealthSnapshotsTableReferences
    extends
        BaseReferences<
          _$LeafLogDatabase,
          $HealthSnapshotsTable,
          HealthSnapshot
        > {
  $$HealthSnapshotsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $PlantsTable _plantIdTable(_$LeafLogDatabase db) =>
      db.plants.createAlias('health_snapshots__plant_id__plants__id');

  $$PlantsTableProcessedTableManager get plantId {
    final $_column = $_itemColumn<int>('plant_id')!;

    final manager = $$PlantsTableTableManager(
      $_db,
      $_db.plants,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_plantIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$HealthSnapshotsTableFilterComposer
    extends Composer<_$LeafLogDatabase, $HealthSnapshotsTable> {
  $$HealthSnapshotsTableFilterComposer({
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

  ColumnFilters<DateTime> get recordedAt => $composableBuilder(
    column: $table.recordedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get scorePercent => $composableBuilder(
    column: $table.scorePercent,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnFilters(column),
  );

  $$PlantsTableFilterComposer get plantId {
    final $$PlantsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.plantId,
      referencedTable: $db.plants,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PlantsTableFilterComposer(
            $db: $db,
            $table: $db.plants,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$HealthSnapshotsTableOrderingComposer
    extends Composer<_$LeafLogDatabase, $HealthSnapshotsTable> {
  $$HealthSnapshotsTableOrderingComposer({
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

  ColumnOrderings<DateTime> get recordedAt => $composableBuilder(
    column: $table.recordedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get scorePercent => $composableBuilder(
    column: $table.scorePercent,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnOrderings(column),
  );

  $$PlantsTableOrderingComposer get plantId {
    final $$PlantsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.plantId,
      referencedTable: $db.plants,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PlantsTableOrderingComposer(
            $db: $db,
            $table: $db.plants,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$HealthSnapshotsTableAnnotationComposer
    extends Composer<_$LeafLogDatabase, $HealthSnapshotsTable> {
  $$HealthSnapshotsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get recordedAt => $composableBuilder(
    column: $table.recordedAt,
    builder: (column) => column,
  );

  GeneratedColumn<int> get scorePercent => $composableBuilder(
    column: $table.scorePercent,
    builder: (column) => column,
  );

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);

  $$PlantsTableAnnotationComposer get plantId {
    final $$PlantsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.plantId,
      referencedTable: $db.plants,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PlantsTableAnnotationComposer(
            $db: $db,
            $table: $db.plants,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$HealthSnapshotsTableTableManager
    extends
        RootTableManager<
          _$LeafLogDatabase,
          $HealthSnapshotsTable,
          HealthSnapshot,
          $$HealthSnapshotsTableFilterComposer,
          $$HealthSnapshotsTableOrderingComposer,
          $$HealthSnapshotsTableAnnotationComposer,
          $$HealthSnapshotsTableCreateCompanionBuilder,
          $$HealthSnapshotsTableUpdateCompanionBuilder,
          (HealthSnapshot, $$HealthSnapshotsTableReferences),
          HealthSnapshot,
          PrefetchHooks Function({bool plantId})
        > {
  $$HealthSnapshotsTableTableManager(
    _$LeafLogDatabase db,
    $HealthSnapshotsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$HealthSnapshotsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$HealthSnapshotsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$HealthSnapshotsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> plantId = const Value.absent(),
                Value<DateTime> recordedAt = const Value.absent(),
                Value<int> scorePercent = const Value.absent(),
                Value<String?> note = const Value.absent(),
              }) => HealthSnapshotsCompanion(
                id: id,
                plantId: plantId,
                recordedAt: recordedAt,
                scorePercent: scorePercent,
                note: note,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int plantId,
                required DateTime recordedAt,
                required int scorePercent,
                Value<String?> note = const Value.absent(),
              }) => HealthSnapshotsCompanion.insert(
                id: id,
                plantId: plantId,
                recordedAt: recordedAt,
                scorePercent: scorePercent,
                note: note,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$HealthSnapshotsTable, HealthSnapshot>(table),
                  $$HealthSnapshotsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({plantId = false}) {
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
                    if (plantId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.plantId,
                        referencedTable: $$HealthSnapshotsTableReferences
                            ._plantIdTable(db),
                        referencedColumn: $$HealthSnapshotsTableReferences
                            ._plantIdTable(db)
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

typedef $$HealthSnapshotsTableProcessedTableManager =
    ProcessedTableManager<
      _$LeafLogDatabase,
      $HealthSnapshotsTable,
      HealthSnapshot,
      $$HealthSnapshotsTableFilterComposer,
      $$HealthSnapshotsTableOrderingComposer,
      $$HealthSnapshotsTableAnnotationComposer,
      $$HealthSnapshotsTableCreateCompanionBuilder,
      $$HealthSnapshotsTableUpdateCompanionBuilder,
      (HealthSnapshot, $$HealthSnapshotsTableReferences),
      HealthSnapshot,
      PrefetchHooks Function({bool plantId})
    >;
typedef $$WeatherEntriesTableCreateCompanionBuilder =
    WeatherEntriesCompanion Function({
      Value<int> id,
      required DateTime recordedAt,
      required String condition,
      Value<double?> tempC,
      Value<int?> humidityPct,
      Value<double?> rainfallMm,
      Value<String?> note,
    });
typedef $$WeatherEntriesTableUpdateCompanionBuilder =
    WeatherEntriesCompanion Function({
      Value<int> id,
      Value<DateTime> recordedAt,
      Value<String> condition,
      Value<double?> tempC,
      Value<int?> humidityPct,
      Value<double?> rainfallMm,
      Value<String?> note,
    });

class $$WeatherEntriesTableFilterComposer
    extends Composer<_$LeafLogDatabase, $WeatherEntriesTable> {
  $$WeatherEntriesTableFilterComposer({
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

  ColumnFilters<DateTime> get recordedAt => $composableBuilder(
    column: $table.recordedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get condition => $composableBuilder(
    column: $table.condition,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get tempC => $composableBuilder(
    column: $table.tempC,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get humidityPct => $composableBuilder(
    column: $table.humidityPct,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get rainfallMm => $composableBuilder(
    column: $table.rainfallMm,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnFilters(column),
  );
}

class $$WeatherEntriesTableOrderingComposer
    extends Composer<_$LeafLogDatabase, $WeatherEntriesTable> {
  $$WeatherEntriesTableOrderingComposer({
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

  ColumnOrderings<DateTime> get recordedAt => $composableBuilder(
    column: $table.recordedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get condition => $composableBuilder(
    column: $table.condition,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get tempC => $composableBuilder(
    column: $table.tempC,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get humidityPct => $composableBuilder(
    column: $table.humidityPct,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get rainfallMm => $composableBuilder(
    column: $table.rainfallMm,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$WeatherEntriesTableAnnotationComposer
    extends Composer<_$LeafLogDatabase, $WeatherEntriesTable> {
  $$WeatherEntriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get recordedAt => $composableBuilder(
    column: $table.recordedAt,
    builder: (column) => column,
  );

  GeneratedColumn<String> get condition =>
      $composableBuilder(column: $table.condition, builder: (column) => column);

  GeneratedColumn<double> get tempC =>
      $composableBuilder(column: $table.tempC, builder: (column) => column);

  GeneratedColumn<int> get humidityPct => $composableBuilder(
    column: $table.humidityPct,
    builder: (column) => column,
  );

  GeneratedColumn<double> get rainfallMm => $composableBuilder(
    column: $table.rainfallMm,
    builder: (column) => column,
  );

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);
}

class $$WeatherEntriesTableTableManager
    extends
        RootTableManager<
          _$LeafLogDatabase,
          $WeatherEntriesTable,
          WeatherEntry,
          $$WeatherEntriesTableFilterComposer,
          $$WeatherEntriesTableOrderingComposer,
          $$WeatherEntriesTableAnnotationComposer,
          $$WeatherEntriesTableCreateCompanionBuilder,
          $$WeatherEntriesTableUpdateCompanionBuilder,
          (
            WeatherEntry,
            BaseReferences<
              _$LeafLogDatabase,
              $WeatherEntriesTable,
              WeatherEntry
            >,
          ),
          WeatherEntry,
          PrefetchHooks Function()
        > {
  $$WeatherEntriesTableTableManager(
    _$LeafLogDatabase db,
    $WeatherEntriesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$WeatherEntriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$WeatherEntriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$WeatherEntriesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<DateTime> recordedAt = const Value.absent(),
                Value<String> condition = const Value.absent(),
                Value<double?> tempC = const Value.absent(),
                Value<int?> humidityPct = const Value.absent(),
                Value<double?> rainfallMm = const Value.absent(),
                Value<String?> note = const Value.absent(),
              }) => WeatherEntriesCompanion(
                id: id,
                recordedAt: recordedAt,
                condition: condition,
                tempC: tempC,
                humidityPct: humidityPct,
                rainfallMm: rainfallMm,
                note: note,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required DateTime recordedAt,
                required String condition,
                Value<double?> tempC = const Value.absent(),
                Value<int?> humidityPct = const Value.absent(),
                Value<double?> rainfallMm = const Value.absent(),
                Value<String?> note = const Value.absent(),
              }) => WeatherEntriesCompanion.insert(
                id: id,
                recordedAt: recordedAt,
                condition: condition,
                tempC: tempC,
                humidityPct: humidityPct,
                rainfallMm: rainfallMm,
                note: note,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$WeatherEntriesTable, WeatherEntry>(table),
                  BaseReferences<
                    _$LeafLogDatabase,
                    $WeatherEntriesTable,
                    WeatherEntry
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$WeatherEntriesTableProcessedTableManager =
    ProcessedTableManager<
      _$LeafLogDatabase,
      $WeatherEntriesTable,
      WeatherEntry,
      $$WeatherEntriesTableFilterComposer,
      $$WeatherEntriesTableOrderingComposer,
      $$WeatherEntriesTableAnnotationComposer,
      $$WeatherEntriesTableCreateCompanionBuilder,
      $$WeatherEntriesTableUpdateCompanionBuilder,
      (
        WeatherEntry,
        BaseReferences<_$LeafLogDatabase, $WeatherEntriesTable, WeatherEntry>,
      ),
      WeatherEntry,
      PrefetchHooks Function()
    >;
typedef $$FertilizerLogsTableCreateCompanionBuilder =
    FertilizerLogsCompanion Function({
      Value<int> id,
      required int plantId,
      required DateTime appliedAt,
      required String productName,
      required double concentrationMlPerL,
      required double volumeMl,
      Value<double?> nitrogenPct,
      Value<double?> phosphorusPct,
      Value<double?> potassiumPct,
      Value<String?> note,
    });
typedef $$FertilizerLogsTableUpdateCompanionBuilder =
    FertilizerLogsCompanion Function({
      Value<int> id,
      Value<int> plantId,
      Value<DateTime> appliedAt,
      Value<String> productName,
      Value<double> concentrationMlPerL,
      Value<double> volumeMl,
      Value<double?> nitrogenPct,
      Value<double?> phosphorusPct,
      Value<double?> potassiumPct,
      Value<String?> note,
    });

final class $$FertilizerLogsTableReferences
    extends
        BaseReferences<_$LeafLogDatabase, $FertilizerLogsTable, FertilizerLog> {
  $$FertilizerLogsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $PlantsTable _plantIdTable(_$LeafLogDatabase db) =>
      db.plants.createAlias('fertilizer_logs__plant_id__plants__id');

  $$PlantsTableProcessedTableManager get plantId {
    final $_column = $_itemColumn<int>('plant_id')!;

    final manager = $$PlantsTableTableManager(
      $_db,
      $_db.plants,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_plantIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$FertilizerLogsTableFilterComposer
    extends Composer<_$LeafLogDatabase, $FertilizerLogsTable> {
  $$FertilizerLogsTableFilterComposer({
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

  ColumnFilters<DateTime> get appliedAt => $composableBuilder(
    column: $table.appliedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get productName => $composableBuilder(
    column: $table.productName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get concentrationMlPerL => $composableBuilder(
    column: $table.concentrationMlPerL,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get volumeMl => $composableBuilder(
    column: $table.volumeMl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get nitrogenPct => $composableBuilder(
    column: $table.nitrogenPct,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get phosphorusPct => $composableBuilder(
    column: $table.phosphorusPct,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get potassiumPct => $composableBuilder(
    column: $table.potassiumPct,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnFilters(column),
  );

  $$PlantsTableFilterComposer get plantId {
    final $$PlantsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.plantId,
      referencedTable: $db.plants,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PlantsTableFilterComposer(
            $db: $db,
            $table: $db.plants,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$FertilizerLogsTableOrderingComposer
    extends Composer<_$LeafLogDatabase, $FertilizerLogsTable> {
  $$FertilizerLogsTableOrderingComposer({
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

  ColumnOrderings<DateTime> get appliedAt => $composableBuilder(
    column: $table.appliedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get productName => $composableBuilder(
    column: $table.productName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get concentrationMlPerL => $composableBuilder(
    column: $table.concentrationMlPerL,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get volumeMl => $composableBuilder(
    column: $table.volumeMl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get nitrogenPct => $composableBuilder(
    column: $table.nitrogenPct,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get phosphorusPct => $composableBuilder(
    column: $table.phosphorusPct,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get potassiumPct => $composableBuilder(
    column: $table.potassiumPct,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnOrderings(column),
  );

  $$PlantsTableOrderingComposer get plantId {
    final $$PlantsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.plantId,
      referencedTable: $db.plants,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PlantsTableOrderingComposer(
            $db: $db,
            $table: $db.plants,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$FertilizerLogsTableAnnotationComposer
    extends Composer<_$LeafLogDatabase, $FertilizerLogsTable> {
  $$FertilizerLogsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get appliedAt =>
      $composableBuilder(column: $table.appliedAt, builder: (column) => column);

  GeneratedColumn<String> get productName => $composableBuilder(
    column: $table.productName,
    builder: (column) => column,
  );

  GeneratedColumn<double> get concentrationMlPerL => $composableBuilder(
    column: $table.concentrationMlPerL,
    builder: (column) => column,
  );

  GeneratedColumn<double> get volumeMl =>
      $composableBuilder(column: $table.volumeMl, builder: (column) => column);

  GeneratedColumn<double> get nitrogenPct => $composableBuilder(
    column: $table.nitrogenPct,
    builder: (column) => column,
  );

  GeneratedColumn<double> get phosphorusPct => $composableBuilder(
    column: $table.phosphorusPct,
    builder: (column) => column,
  );

  GeneratedColumn<double> get potassiumPct => $composableBuilder(
    column: $table.potassiumPct,
    builder: (column) => column,
  );

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);

  $$PlantsTableAnnotationComposer get plantId {
    final $$PlantsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.plantId,
      referencedTable: $db.plants,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PlantsTableAnnotationComposer(
            $db: $db,
            $table: $db.plants,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$FertilizerLogsTableTableManager
    extends
        RootTableManager<
          _$LeafLogDatabase,
          $FertilizerLogsTable,
          FertilizerLog,
          $$FertilizerLogsTableFilterComposer,
          $$FertilizerLogsTableOrderingComposer,
          $$FertilizerLogsTableAnnotationComposer,
          $$FertilizerLogsTableCreateCompanionBuilder,
          $$FertilizerLogsTableUpdateCompanionBuilder,
          (FertilizerLog, $$FertilizerLogsTableReferences),
          FertilizerLog,
          PrefetchHooks Function({bool plantId})
        > {
  $$FertilizerLogsTableTableManager(
    _$LeafLogDatabase db,
    $FertilizerLogsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$FertilizerLogsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$FertilizerLogsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$FertilizerLogsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> plantId = const Value.absent(),
                Value<DateTime> appliedAt = const Value.absent(),
                Value<String> productName = const Value.absent(),
                Value<double> concentrationMlPerL = const Value.absent(),
                Value<double> volumeMl = const Value.absent(),
                Value<double?> nitrogenPct = const Value.absent(),
                Value<double?> phosphorusPct = const Value.absent(),
                Value<double?> potassiumPct = const Value.absent(),
                Value<String?> note = const Value.absent(),
              }) => FertilizerLogsCompanion(
                id: id,
                plantId: plantId,
                appliedAt: appliedAt,
                productName: productName,
                concentrationMlPerL: concentrationMlPerL,
                volumeMl: volumeMl,
                nitrogenPct: nitrogenPct,
                phosphorusPct: phosphorusPct,
                potassiumPct: potassiumPct,
                note: note,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int plantId,
                required DateTime appliedAt,
                required String productName,
                required double concentrationMlPerL,
                required double volumeMl,
                Value<double?> nitrogenPct = const Value.absent(),
                Value<double?> phosphorusPct = const Value.absent(),
                Value<double?> potassiumPct = const Value.absent(),
                Value<String?> note = const Value.absent(),
              }) => FertilizerLogsCompanion.insert(
                id: id,
                plantId: plantId,
                appliedAt: appliedAt,
                productName: productName,
                concentrationMlPerL: concentrationMlPerL,
                volumeMl: volumeMl,
                nitrogenPct: nitrogenPct,
                phosphorusPct: phosphorusPct,
                potassiumPct: potassiumPct,
                note: note,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$FertilizerLogsTable, FertilizerLog>(table),
                  $$FertilizerLogsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({plantId = false}) {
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
                    if (plantId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.plantId,
                        referencedTable: $$FertilizerLogsTableReferences
                            ._plantIdTable(db),
                        referencedColumn: $$FertilizerLogsTableReferences
                            ._plantIdTable(db)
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

typedef $$FertilizerLogsTableProcessedTableManager =
    ProcessedTableManager<
      _$LeafLogDatabase,
      $FertilizerLogsTable,
      FertilizerLog,
      $$FertilizerLogsTableFilterComposer,
      $$FertilizerLogsTableOrderingComposer,
      $$FertilizerLogsTableAnnotationComposer,
      $$FertilizerLogsTableCreateCompanionBuilder,
      $$FertilizerLogsTableUpdateCompanionBuilder,
      (FertilizerLog, $$FertilizerLogsTableReferences),
      FertilizerLog,
      PrefetchHooks Function({bool plantId})
    >;
typedef $$LightLogsTableCreateCompanionBuilder = LightLogsCompanion Function({
  Value<int> id,
  required int plantId,
  required DateTime recordedAt,
  required double hoursOfLight,
  Value<int?> intensityLux,
  Value<String?> location,
  Value<String?> note,
});
typedef $$LightLogsTableUpdateCompanionBuilder = LightLogsCompanion Function({
  Value<int> id,
  Value<int> plantId,
  Value<DateTime> recordedAt,
  Value<double> hoursOfLight,
  Value<int?> intensityLux,
  Value<String?> location,
  Value<String?> note,
});

final class $$LightLogsTableReferences
    extends BaseReferences<_$LeafLogDatabase, $LightLogsTable, LightLog> {
  $$LightLogsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $PlantsTable _plantIdTable(_$LeafLogDatabase db) =>
      db.plants.createAlias('light_logs__plant_id__plants__id');

  $$PlantsTableProcessedTableManager get plantId {
    final $_column = $_itemColumn<int>('plant_id')!;

    final manager = $$PlantsTableTableManager(
      $_db,
      $_db.plants,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_plantIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$LightLogsTableFilterComposer
    extends Composer<_$LeafLogDatabase, $LightLogsTable> {
  $$LightLogsTableFilterComposer({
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

  ColumnFilters<DateTime> get recordedAt => $composableBuilder(
    column: $table.recordedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get hoursOfLight => $composableBuilder(
    column: $table.hoursOfLight,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get intensityLux => $composableBuilder(
    column: $table.intensityLux,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get location => $composableBuilder(
    column: $table.location,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnFilters(column),
  );

  $$PlantsTableFilterComposer get plantId {
    final $$PlantsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.plantId,
      referencedTable: $db.plants,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PlantsTableFilterComposer(
            $db: $db,
            $table: $db.plants,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$LightLogsTableOrderingComposer
    extends Composer<_$LeafLogDatabase, $LightLogsTable> {
  $$LightLogsTableOrderingComposer({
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

  ColumnOrderings<DateTime> get recordedAt => $composableBuilder(
    column: $table.recordedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get hoursOfLight => $composableBuilder(
    column: $table.hoursOfLight,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get intensityLux => $composableBuilder(
    column: $table.intensityLux,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get location => $composableBuilder(
    column: $table.location,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnOrderings(column),
  );

  $$PlantsTableOrderingComposer get plantId {
    final $$PlantsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.plantId,
      referencedTable: $db.plants,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PlantsTableOrderingComposer(
            $db: $db,
            $table: $db.plants,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$LightLogsTableAnnotationComposer
    extends Composer<_$LeafLogDatabase, $LightLogsTable> {
  $$LightLogsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get recordedAt => $composableBuilder(
    column: $table.recordedAt,
    builder: (column) => column,
  );

  GeneratedColumn<double> get hoursOfLight => $composableBuilder(
    column: $table.hoursOfLight,
    builder: (column) => column,
  );

  GeneratedColumn<int> get intensityLux => $composableBuilder(
    column: $table.intensityLux,
    builder: (column) => column,
  );

  GeneratedColumn<String> get location =>
      $composableBuilder(column: $table.location, builder: (column) => column);

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);

  $$PlantsTableAnnotationComposer get plantId {
    final $$PlantsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.plantId,
      referencedTable: $db.plants,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PlantsTableAnnotationComposer(
            $db: $db,
            $table: $db.plants,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$LightLogsTableTableManager
    extends
        RootTableManager<
          _$LeafLogDatabase,
          $LightLogsTable,
          LightLog,
          $$LightLogsTableFilterComposer,
          $$LightLogsTableOrderingComposer,
          $$LightLogsTableAnnotationComposer,
          $$LightLogsTableCreateCompanionBuilder,
          $$LightLogsTableUpdateCompanionBuilder,
          (LightLog, $$LightLogsTableReferences),
          LightLog,
          PrefetchHooks Function({bool plantId})
        > {
  $$LightLogsTableTableManager(_$LeafLogDatabase db, $LightLogsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LightLogsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LightLogsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LightLogsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> plantId = const Value.absent(),
                Value<DateTime> recordedAt = const Value.absent(),
                Value<double> hoursOfLight = const Value.absent(),
                Value<int?> intensityLux = const Value.absent(),
                Value<String?> location = const Value.absent(),
                Value<String?> note = const Value.absent(),
              }) => LightLogsCompanion(
                id: id,
                plantId: plantId,
                recordedAt: recordedAt,
                hoursOfLight: hoursOfLight,
                intensityLux: intensityLux,
                location: location,
                note: note,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int plantId,
                required DateTime recordedAt,
                required double hoursOfLight,
                Value<int?> intensityLux = const Value.absent(),
                Value<String?> location = const Value.absent(),
                Value<String?> note = const Value.absent(),
              }) => LightLogsCompanion.insert(
                id: id,
                plantId: plantId,
                recordedAt: recordedAt,
                hoursOfLight: hoursOfLight,
                intensityLux: intensityLux,
                location: location,
                note: note,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$LightLogsTable, LightLog>(table),
                  $$LightLogsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({plantId = false}) {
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
                    if (plantId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.plantId,
                        referencedTable: $$LightLogsTableReferences
                            ._plantIdTable(db),
                        referencedColumn: $$LightLogsTableReferences
                            ._plantIdTable(db)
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

typedef $$LightLogsTableProcessedTableManager =
    ProcessedTableManager<
      _$LeafLogDatabase,
      $LightLogsTable,
      LightLog,
      $$LightLogsTableFilterComposer,
      $$LightLogsTableOrderingComposer,
      $$LightLogsTableAnnotationComposer,
      $$LightLogsTableCreateCompanionBuilder,
      $$LightLogsTableUpdateCompanionBuilder,
      (LightLog, $$LightLogsTableReferences),
      LightLog,
      PrefetchHooks Function({bool plantId})
    >;
typedef $$PestIncidentsTableCreateCompanionBuilder =
    PestIncidentsCompanion Function({
      Value<int> id,
      required int plantId,
      required DateTime detectedAt,
      required String pestName,
      required String severity,
      required String status,
      Value<String?> note,
      Value<DateTime?> resolvedAt,
    });
typedef $$PestIncidentsTableUpdateCompanionBuilder =
    PestIncidentsCompanion Function({
      Value<int> id,
      Value<int> plantId,
      Value<DateTime> detectedAt,
      Value<String> pestName,
      Value<String> severity,
      Value<String> status,
      Value<String?> note,
      Value<DateTime?> resolvedAt,
    });

final class $$PestIncidentsTableReferences
    extends
        BaseReferences<_$LeafLogDatabase, $PestIncidentsTable, PestIncident> {
  $$PestIncidentsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $PlantsTable _plantIdTable(_$LeafLogDatabase db) =>
      db.plants.createAlias('pest_incidents__plant_id__plants__id');

  $$PlantsTableProcessedTableManager get plantId {
    final $_column = $_itemColumn<int>('plant_id')!;

    final manager = $$PlantsTableTableManager(
      $_db,
      $_db.plants,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_plantIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$PestTreatmentsTable, List<PestTreatment>>
  _pestTreatmentsRefsTable(_$LeafLogDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.pestTreatments,
        aliasName: 'pest_incidents__id__pest_treatments__incident_id',
      );

  $$PestTreatmentsTableProcessedTableManager get pestTreatmentsRefs {
    final manager = $$PestTreatmentsTableTableManager(
      $_db,
      $_db.pestTreatments,
    ).filter((f) => f.incidentId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_pestTreatmentsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$PestIncidentsTableFilterComposer
    extends Composer<_$LeafLogDatabase, $PestIncidentsTable> {
  $$PestIncidentsTableFilterComposer({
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

  ColumnFilters<DateTime> get detectedAt => $composableBuilder(
    column: $table.detectedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get pestName => $composableBuilder(
    column: $table.pestName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get severity => $composableBuilder(
    column: $table.severity,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get resolvedAt => $composableBuilder(
    column: $table.resolvedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$PlantsTableFilterComposer get plantId {
    final $$PlantsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.plantId,
      referencedTable: $db.plants,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PlantsTableFilterComposer(
            $db: $db,
            $table: $db.plants,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> pestTreatmentsRefs(
    Expression<bool> Function($$PestTreatmentsTableFilterComposer f) f,
  ) {
    final $$PestTreatmentsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.pestTreatments,
      getReferencedColumn: (t) => t.incidentId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PestTreatmentsTableFilterComposer(
            $db: $db,
            $table: $db.pestTreatments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$PestIncidentsTableOrderingComposer
    extends Composer<_$LeafLogDatabase, $PestIncidentsTable> {
  $$PestIncidentsTableOrderingComposer({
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

  ColumnOrderings<DateTime> get detectedAt => $composableBuilder(
    column: $table.detectedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get pestName => $composableBuilder(
    column: $table.pestName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get severity => $composableBuilder(
    column: $table.severity,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get resolvedAt => $composableBuilder(
    column: $table.resolvedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$PlantsTableOrderingComposer get plantId {
    final $$PlantsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.plantId,
      referencedTable: $db.plants,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PlantsTableOrderingComposer(
            $db: $db,
            $table: $db.plants,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PestIncidentsTableAnnotationComposer
    extends Composer<_$LeafLogDatabase, $PestIncidentsTable> {
  $$PestIncidentsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get detectedAt => $composableBuilder(
    column: $table.detectedAt,
    builder: (column) => column,
  );

  GeneratedColumn<String> get pestName =>
      $composableBuilder(column: $table.pestName, builder: (column) => column);

  GeneratedColumn<String> get severity =>
      $composableBuilder(column: $table.severity, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);

  GeneratedColumn<DateTime> get resolvedAt => $composableBuilder(
    column: $table.resolvedAt,
    builder: (column) => column,
  );

  $$PlantsTableAnnotationComposer get plantId {
    final $$PlantsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.plantId,
      referencedTable: $db.plants,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PlantsTableAnnotationComposer(
            $db: $db,
            $table: $db.plants,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> pestTreatmentsRefs<T extends Object>(
    Expression<T> Function($$PestTreatmentsTableAnnotationComposer a) f,
  ) {
    final $$PestTreatmentsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.pestTreatments,
      getReferencedColumn: (t) => t.incidentId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PestTreatmentsTableAnnotationComposer(
            $db: $db,
            $table: $db.pestTreatments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$PestIncidentsTableTableManager
    extends
        RootTableManager<
          _$LeafLogDatabase,
          $PestIncidentsTable,
          PestIncident,
          $$PestIncidentsTableFilterComposer,
          $$PestIncidentsTableOrderingComposer,
          $$PestIncidentsTableAnnotationComposer,
          $$PestIncidentsTableCreateCompanionBuilder,
          $$PestIncidentsTableUpdateCompanionBuilder,
          (PestIncident, $$PestIncidentsTableReferences),
          PestIncident,
          PrefetchHooks Function({bool plantId, bool pestTreatmentsRefs})
        > {
  $$PestIncidentsTableTableManager(
    _$LeafLogDatabase db,
    $PestIncidentsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PestIncidentsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PestIncidentsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PestIncidentsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> plantId = const Value.absent(),
                Value<DateTime> detectedAt = const Value.absent(),
                Value<String> pestName = const Value.absent(),
                Value<String> severity = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<String?> note = const Value.absent(),
                Value<DateTime?> resolvedAt = const Value.absent(),
              }) => PestIncidentsCompanion(
                id: id,
                plantId: plantId,
                detectedAt: detectedAt,
                pestName: pestName,
                severity: severity,
                status: status,
                note: note,
                resolvedAt: resolvedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int plantId,
                required DateTime detectedAt,
                required String pestName,
                required String severity,
                required String status,
                Value<String?> note = const Value.absent(),
                Value<DateTime?> resolvedAt = const Value.absent(),
              }) => PestIncidentsCompanion.insert(
                id: id,
                plantId: plantId,
                detectedAt: detectedAt,
                pestName: pestName,
                severity: severity,
                status: status,
                note: note,
                resolvedAt: resolvedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$PestIncidentsTable, PestIncident>(table),
                  $$PestIncidentsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({plantId = false, pestTreatmentsRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (pestTreatmentsRefs) db.pestTreatments,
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
                        if (plantId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.plantId,
                            referencedTable: $$PestIncidentsTableReferences
                                ._plantIdTable(db),
                            referencedColumn: $$PestIncidentsTableReferences
                                ._plantIdTable(db)
                                .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (pestTreatmentsRefs)
                        await $_getPrefetchedDataByColumns<
                          PestIncident,
                          $PestIncidentsTable,
                          PestTreatment,
                          $PestTreatmentsTable
                        >(
                          currentTable: table,
                          referencedTable: $$PestIncidentsTableReferences
                              ._pestTreatmentsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$PestIncidentsTableReferences(
                                db,
                                table,
                                p0,
                              ).pestTreatmentsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'incident_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$PestIncidentsTableProcessedTableManager =
    ProcessedTableManager<
      _$LeafLogDatabase,
      $PestIncidentsTable,
      PestIncident,
      $$PestIncidentsTableFilterComposer,
      $$PestIncidentsTableOrderingComposer,
      $$PestIncidentsTableAnnotationComposer,
      $$PestIncidentsTableCreateCompanionBuilder,
      $$PestIncidentsTableUpdateCompanionBuilder,
      (PestIncident, $$PestIncidentsTableReferences),
      PestIncident,
      PrefetchHooks Function({bool plantId, bool pestTreatmentsRefs})
    >;
typedef $$PestTreatmentsTableCreateCompanionBuilder =
    PestTreatmentsCompanion Function({
      Value<int> id,
      required int incidentId,
      required DateTime treatedAt,
      required String treatment,
      Value<String?> note,
    });
typedef $$PestTreatmentsTableUpdateCompanionBuilder =
    PestTreatmentsCompanion Function({
      Value<int> id,
      Value<int> incidentId,
      Value<DateTime> treatedAt,
      Value<String> treatment,
      Value<String?> note,
    });

final class $$PestTreatmentsTableReferences
    extends
        BaseReferences<_$LeafLogDatabase, $PestTreatmentsTable, PestTreatment> {
  $$PestTreatmentsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $PestIncidentsTable _incidentIdTable(_$LeafLogDatabase db) => db
      .pestIncidents
      .createAlias('pest_treatments__incident_id__pest_incidents__id');

  $$PestIncidentsTableProcessedTableManager get incidentId {
    final $_column = $_itemColumn<int>('incident_id')!;

    final manager = $$PestIncidentsTableTableManager(
      $_db,
      $_db.pestIncidents,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_incidentIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$PestTreatmentsTableFilterComposer
    extends Composer<_$LeafLogDatabase, $PestTreatmentsTable> {
  $$PestTreatmentsTableFilterComposer({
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

  ColumnFilters<DateTime> get treatedAt => $composableBuilder(
    column: $table.treatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get treatment => $composableBuilder(
    column: $table.treatment,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnFilters(column),
  );

  $$PestIncidentsTableFilterComposer get incidentId {
    final $$PestIncidentsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.incidentId,
      referencedTable: $db.pestIncidents,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PestIncidentsTableFilterComposer(
            $db: $db,
            $table: $db.pestIncidents,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PestTreatmentsTableOrderingComposer
    extends Composer<_$LeafLogDatabase, $PestTreatmentsTable> {
  $$PestTreatmentsTableOrderingComposer({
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

  ColumnOrderings<DateTime> get treatedAt => $composableBuilder(
    column: $table.treatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get treatment => $composableBuilder(
    column: $table.treatment,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnOrderings(column),
  );

  $$PestIncidentsTableOrderingComposer get incidentId {
    final $$PestIncidentsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.incidentId,
      referencedTable: $db.pestIncidents,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PestIncidentsTableOrderingComposer(
            $db: $db,
            $table: $db.pestIncidents,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PestTreatmentsTableAnnotationComposer
    extends Composer<_$LeafLogDatabase, $PestTreatmentsTable> {
  $$PestTreatmentsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get treatedAt =>
      $composableBuilder(column: $table.treatedAt, builder: (column) => column);

  GeneratedColumn<String> get treatment =>
      $composableBuilder(column: $table.treatment, builder: (column) => column);

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);

  $$PestIncidentsTableAnnotationComposer get incidentId {
    final $$PestIncidentsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.incidentId,
      referencedTable: $db.pestIncidents,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PestIncidentsTableAnnotationComposer(
            $db: $db,
            $table: $db.pestIncidents,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PestTreatmentsTableTableManager
    extends
        RootTableManager<
          _$LeafLogDatabase,
          $PestTreatmentsTable,
          PestTreatment,
          $$PestTreatmentsTableFilterComposer,
          $$PestTreatmentsTableOrderingComposer,
          $$PestTreatmentsTableAnnotationComposer,
          $$PestTreatmentsTableCreateCompanionBuilder,
          $$PestTreatmentsTableUpdateCompanionBuilder,
          (PestTreatment, $$PestTreatmentsTableReferences),
          PestTreatment,
          PrefetchHooks Function({bool incidentId})
        > {
  $$PestTreatmentsTableTableManager(
    _$LeafLogDatabase db,
    $PestTreatmentsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PestTreatmentsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PestTreatmentsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PestTreatmentsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> incidentId = const Value.absent(),
                Value<DateTime> treatedAt = const Value.absent(),
                Value<String> treatment = const Value.absent(),
                Value<String?> note = const Value.absent(),
              }) => PestTreatmentsCompanion(
                id: id,
                incidentId: incidentId,
                treatedAt: treatedAt,
                treatment: treatment,
                note: note,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int incidentId,
                required DateTime treatedAt,
                required String treatment,
                Value<String?> note = const Value.absent(),
              }) => PestTreatmentsCompanion.insert(
                id: id,
                incidentId: incidentId,
                treatedAt: treatedAt,
                treatment: treatment,
                note: note,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$PestTreatmentsTable, PestTreatment>(table),
                  $$PestTreatmentsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({incidentId = false}) {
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
                    if (incidentId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.incidentId,
                        referencedTable: $$PestTreatmentsTableReferences
                            ._incidentIdTable(db),
                        referencedColumn: $$PestTreatmentsTableReferences
                            ._incidentIdTable(db)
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

typedef $$PestTreatmentsTableProcessedTableManager =
    ProcessedTableManager<
      _$LeafLogDatabase,
      $PestTreatmentsTable,
      PestTreatment,
      $$PestTreatmentsTableFilterComposer,
      $$PestTreatmentsTableOrderingComposer,
      $$PestTreatmentsTableAnnotationComposer,
      $$PestTreatmentsTableCreateCompanionBuilder,
      $$PestTreatmentsTableUpdateCompanionBuilder,
      (PestTreatment, $$PestTreatmentsTableReferences),
      PestTreatment,
      PrefetchHooks Function({bool incidentId})
    >;
typedef $$PropagationsTableCreateCompanionBuilder =
    PropagationsCompanion Function({
      Value<int> id,
      Value<int?> parentPlantId,
      required String method,
      required DateTime startedAt,
      required String status,
      Value<DateTime?> rootedAt,
      Value<DateTime?> pottedAt,
      Value<String?> note,
    });
typedef $$PropagationsTableUpdateCompanionBuilder =
    PropagationsCompanion Function({
      Value<int> id,
      Value<int?> parentPlantId,
      Value<String> method,
      Value<DateTime> startedAt,
      Value<String> status,
      Value<DateTime?> rootedAt,
      Value<DateTime?> pottedAt,
      Value<String?> note,
    });

final class $$PropagationsTableReferences
    extends BaseReferences<_$LeafLogDatabase, $PropagationsTable, Propagation> {
  $$PropagationsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $PlantsTable _parentPlantIdTable(_$LeafLogDatabase db) =>
      db.plants.createAlias('propagations__parent_plant_id__plants__id');

  $$PlantsTableProcessedTableManager? get parentPlantId {
    final $_column = $_itemColumn<int>('parent_plant_id');
    if ($_column == null) return null;
    final manager = $$PlantsTableTableManager(
      $_db,
      $_db.plants,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_parentPlantIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$PropagationsTableFilterComposer
    extends Composer<_$LeafLogDatabase, $PropagationsTable> {
  $$PropagationsTableFilterComposer({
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

  ColumnFilters<String> get method => $composableBuilder(
    column: $table.method,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get startedAt => $composableBuilder(
    column: $table.startedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get rootedAt => $composableBuilder(
    column: $table.rootedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get pottedAt => $composableBuilder(
    column: $table.pottedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnFilters(column),
  );

  $$PlantsTableFilterComposer get parentPlantId {
    final $$PlantsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.parentPlantId,
      referencedTable: $db.plants,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PlantsTableFilterComposer(
            $db: $db,
            $table: $db.plants,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PropagationsTableOrderingComposer
    extends Composer<_$LeafLogDatabase, $PropagationsTable> {
  $$PropagationsTableOrderingComposer({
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

  ColumnOrderings<String> get method => $composableBuilder(
    column: $table.method,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get startedAt => $composableBuilder(
    column: $table.startedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get rootedAt => $composableBuilder(
    column: $table.rootedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get pottedAt => $composableBuilder(
    column: $table.pottedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnOrderings(column),
  );

  $$PlantsTableOrderingComposer get parentPlantId {
    final $$PlantsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.parentPlantId,
      referencedTable: $db.plants,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PlantsTableOrderingComposer(
            $db: $db,
            $table: $db.plants,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PropagationsTableAnnotationComposer
    extends Composer<_$LeafLogDatabase, $PropagationsTable> {
  $$PropagationsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get method =>
      $composableBuilder(column: $table.method, builder: (column) => column);

  GeneratedColumn<DateTime> get startedAt =>
      $composableBuilder(column: $table.startedAt, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<DateTime> get rootedAt =>
      $composableBuilder(column: $table.rootedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get pottedAt =>
      $composableBuilder(column: $table.pottedAt, builder: (column) => column);

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);

  $$PlantsTableAnnotationComposer get parentPlantId {
    final $$PlantsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.parentPlantId,
      referencedTable: $db.plants,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PlantsTableAnnotationComposer(
            $db: $db,
            $table: $db.plants,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PropagationsTableTableManager
    extends
        RootTableManager<
          _$LeafLogDatabase,
          $PropagationsTable,
          Propagation,
          $$PropagationsTableFilterComposer,
          $$PropagationsTableOrderingComposer,
          $$PropagationsTableAnnotationComposer,
          $$PropagationsTableCreateCompanionBuilder,
          $$PropagationsTableUpdateCompanionBuilder,
          (Propagation, $$PropagationsTableReferences),
          Propagation,
          PrefetchHooks Function({bool parentPlantId})
        > {
  $$PropagationsTableTableManager(
    _$LeafLogDatabase db,
    $PropagationsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PropagationsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PropagationsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PropagationsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int?> parentPlantId = const Value.absent(),
                Value<String> method = const Value.absent(),
                Value<DateTime> startedAt = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<DateTime?> rootedAt = const Value.absent(),
                Value<DateTime?> pottedAt = const Value.absent(),
                Value<String?> note = const Value.absent(),
              }) => PropagationsCompanion(
                id: id,
                parentPlantId: parentPlantId,
                method: method,
                startedAt: startedAt,
                status: status,
                rootedAt: rootedAt,
                pottedAt: pottedAt,
                note: note,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int?> parentPlantId = const Value.absent(),
                required String method,
                required DateTime startedAt,
                required String status,
                Value<DateTime?> rootedAt = const Value.absent(),
                Value<DateTime?> pottedAt = const Value.absent(),
                Value<String?> note = const Value.absent(),
              }) => PropagationsCompanion.insert(
                id: id,
                parentPlantId: parentPlantId,
                method: method,
                startedAt: startedAt,
                status: status,
                rootedAt: rootedAt,
                pottedAt: pottedAt,
                note: note,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$PropagationsTable, Propagation>(table),
                  $$PropagationsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({parentPlantId = false}) {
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
                    if (parentPlantId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.parentPlantId,
                        referencedTable: $$PropagationsTableReferences
                            ._parentPlantIdTable(db),
                        referencedColumn: $$PropagationsTableReferences
                            ._parentPlantIdTable(db)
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

typedef $$PropagationsTableProcessedTableManager =
    ProcessedTableManager<
      _$LeafLogDatabase,
      $PropagationsTable,
      Propagation,
      $$PropagationsTableFilterComposer,
      $$PropagationsTableOrderingComposer,
      $$PropagationsTableAnnotationComposer,
      $$PropagationsTableCreateCompanionBuilder,
      $$PropagationsTableUpdateCompanionBuilder,
      (Propagation, $$PropagationsTableReferences),
      Propagation,
      PrefetchHooks Function({bool parentPlantId})
    >;
typedef $$PlantTagsTableCreateCompanionBuilder = PlantTagsCompanion Function({
  Value<int> id,
  required int plantId,
  required String tag,
  required DateTime createdAt,
});
typedef $$PlantTagsTableUpdateCompanionBuilder = PlantTagsCompanion Function({
  Value<int> id,
  Value<int> plantId,
  Value<String> tag,
  Value<DateTime> createdAt,
});

final class $$PlantTagsTableReferences
    extends BaseReferences<_$LeafLogDatabase, $PlantTagsTable, PlantTag> {
  $$PlantTagsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $PlantsTable _plantIdTable(_$LeafLogDatabase db) =>
      db.plants.createAlias('plant_tags__plant_id__plants__id');

  $$PlantsTableProcessedTableManager get plantId {
    final $_column = $_itemColumn<int>('plant_id')!;

    final manager = $$PlantsTableTableManager(
      $_db,
      $_db.plants,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_plantIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$PlantTagsTableFilterComposer
    extends Composer<_$LeafLogDatabase, $PlantTagsTable> {
  $$PlantTagsTableFilterComposer({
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

  ColumnFilters<String> get tag => $composableBuilder(
    column: $table.tag,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  $$PlantsTableFilterComposer get plantId {
    final $$PlantsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.plantId,
      referencedTable: $db.plants,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PlantsTableFilterComposer(
            $db: $db,
            $table: $db.plants,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PlantTagsTableOrderingComposer
    extends Composer<_$LeafLogDatabase, $PlantTagsTable> {
  $$PlantTagsTableOrderingComposer({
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

  ColumnOrderings<String> get tag => $composableBuilder(
    column: $table.tag,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$PlantsTableOrderingComposer get plantId {
    final $$PlantsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.plantId,
      referencedTable: $db.plants,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PlantsTableOrderingComposer(
            $db: $db,
            $table: $db.plants,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PlantTagsTableAnnotationComposer
    extends Composer<_$LeafLogDatabase, $PlantTagsTable> {
  $$PlantTagsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get tag =>
      $composableBuilder(column: $table.tag, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$PlantsTableAnnotationComposer get plantId {
    final $$PlantsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.plantId,
      referencedTable: $db.plants,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PlantsTableAnnotationComposer(
            $db: $db,
            $table: $db.plants,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PlantTagsTableTableManager
    extends
        RootTableManager<
          _$LeafLogDatabase,
          $PlantTagsTable,
          PlantTag,
          $$PlantTagsTableFilterComposer,
          $$PlantTagsTableOrderingComposer,
          $$PlantTagsTableAnnotationComposer,
          $$PlantTagsTableCreateCompanionBuilder,
          $$PlantTagsTableUpdateCompanionBuilder,
          (PlantTag, $$PlantTagsTableReferences),
          PlantTag,
          PrefetchHooks Function({bool plantId})
        > {
  $$PlantTagsTableTableManager(_$LeafLogDatabase db, $PlantTagsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PlantTagsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PlantTagsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PlantTagsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> plantId = const Value.absent(),
                Value<String> tag = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => PlantTagsCompanion(
                id: id,
                plantId: plantId,
                tag: tag,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int plantId,
                required String tag,
                required DateTime createdAt,
              }) => PlantTagsCompanion.insert(
                id: id,
                plantId: plantId,
                tag: tag,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$PlantTagsTable, PlantTag>(table),
                  $$PlantTagsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({plantId = false}) {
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
                    if (plantId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.plantId,
                        referencedTable: $$PlantTagsTableReferences
                            ._plantIdTable(db),
                        referencedColumn: $$PlantTagsTableReferences
                            ._plantIdTable(db)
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

typedef $$PlantTagsTableProcessedTableManager =
    ProcessedTableManager<
      _$LeafLogDatabase,
      $PlantTagsTable,
      PlantTag,
      $$PlantTagsTableFilterComposer,
      $$PlantTagsTableOrderingComposer,
      $$PlantTagsTableAnnotationComposer,
      $$PlantTagsTableCreateCompanionBuilder,
      $$PlantTagsTableUpdateCompanionBuilder,
      (PlantTag, $$PlantTagsTableReferences),
      PlantTag,
      PrefetchHooks Function({bool plantId})
    >;
typedef $$WishlistItemsTableCreateCompanionBuilder =
    WishlistItemsCompanion Function({
      Value<int> id,
      required String name,
      Value<String?> species,
      required String priority,
      Value<int?> targetPriceCents,
      Value<String?> notes,
      Value<bool> isAcquired,
      required DateTime createdAt,
      Value<DateTime?> acquiredAt,
    });
typedef $$WishlistItemsTableUpdateCompanionBuilder =
    WishlistItemsCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<String?> species,
      Value<String> priority,
      Value<int?> targetPriceCents,
      Value<String?> notes,
      Value<bool> isAcquired,
      Value<DateTime> createdAt,
      Value<DateTime?> acquiredAt,
    });

class $$WishlistItemsTableFilterComposer
    extends Composer<_$LeafLogDatabase, $WishlistItemsTable> {
  $$WishlistItemsTableFilterComposer({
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

  ColumnFilters<String> get species => $composableBuilder(
    column: $table.species,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get priority => $composableBuilder(
    column: $table.priority,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get targetPriceCents => $composableBuilder(
    column: $table.targetPriceCents,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isAcquired => $composableBuilder(
    column: $table.isAcquired,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get acquiredAt => $composableBuilder(
    column: $table.acquiredAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$WishlistItemsTableOrderingComposer
    extends Composer<_$LeafLogDatabase, $WishlistItemsTable> {
  $$WishlistItemsTableOrderingComposer({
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

  ColumnOrderings<String> get species => $composableBuilder(
    column: $table.species,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get priority => $composableBuilder(
    column: $table.priority,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get targetPriceCents => $composableBuilder(
    column: $table.targetPriceCents,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isAcquired => $composableBuilder(
    column: $table.isAcquired,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get acquiredAt => $composableBuilder(
    column: $table.acquiredAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$WishlistItemsTableAnnotationComposer
    extends Composer<_$LeafLogDatabase, $WishlistItemsTable> {
  $$WishlistItemsTableAnnotationComposer({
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

  GeneratedColumn<String> get species =>
      $composableBuilder(column: $table.species, builder: (column) => column);

  GeneratedColumn<String> get priority =>
      $composableBuilder(column: $table.priority, builder: (column) => column);

  GeneratedColumn<int> get targetPriceCents => $composableBuilder(
    column: $table.targetPriceCents,
    builder: (column) => column,
  );

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<bool> get isAcquired => $composableBuilder(
    column: $table.isAcquired,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get acquiredAt => $composableBuilder(
    column: $table.acquiredAt,
    builder: (column) => column,
  );
}

class $$WishlistItemsTableTableManager
    extends
        RootTableManager<
          _$LeafLogDatabase,
          $WishlistItemsTable,
          WishlistItem,
          $$WishlistItemsTableFilterComposer,
          $$WishlistItemsTableOrderingComposer,
          $$WishlistItemsTableAnnotationComposer,
          $$WishlistItemsTableCreateCompanionBuilder,
          $$WishlistItemsTableUpdateCompanionBuilder,
          (
            WishlistItem,
            BaseReferences<
              _$LeafLogDatabase,
              $WishlistItemsTable,
              WishlistItem
            >,
          ),
          WishlistItem,
          PrefetchHooks Function()
        > {
  $$WishlistItemsTableTableManager(
    _$LeafLogDatabase db,
    $WishlistItemsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$WishlistItemsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$WishlistItemsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$WishlistItemsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String?> species = const Value.absent(),
                Value<String> priority = const Value.absent(),
                Value<int?> targetPriceCents = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<bool> isAcquired = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime?> acquiredAt = const Value.absent(),
              }) => WishlistItemsCompanion(
                id: id,
                name: name,
                species: species,
                priority: priority,
                targetPriceCents: targetPriceCents,
                notes: notes,
                isAcquired: isAcquired,
                createdAt: createdAt,
                acquiredAt: acquiredAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                Value<String?> species = const Value.absent(),
                required String priority,
                Value<int?> targetPriceCents = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<bool> isAcquired = const Value.absent(),
                required DateTime createdAt,
                Value<DateTime?> acquiredAt = const Value.absent(),
              }) => WishlistItemsCompanion.insert(
                id: id,
                name: name,
                species: species,
                priority: priority,
                targetPriceCents: targetPriceCents,
                notes: notes,
                isAcquired: isAcquired,
                createdAt: createdAt,
                acquiredAt: acquiredAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$WishlistItemsTable, WishlistItem>(table),
                  BaseReferences<
                    _$LeafLogDatabase,
                    $WishlistItemsTable,
                    WishlistItem
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$WishlistItemsTableProcessedTableManager =
    ProcessedTableManager<
      _$LeafLogDatabase,
      $WishlistItemsTable,
      WishlistItem,
      $$WishlistItemsTableFilterComposer,
      $$WishlistItemsTableOrderingComposer,
      $$WishlistItemsTableAnnotationComposer,
      $$WishlistItemsTableCreateCompanionBuilder,
      $$WishlistItemsTableUpdateCompanionBuilder,
      (
        WishlistItem,
        BaseReferences<_$LeafLogDatabase, $WishlistItemsTable, WishlistItem>,
      ),
      WishlistItem,
      PrefetchHooks Function()
    >;
typedef $$AchievementUnlocksTableCreateCompanionBuilder =
    AchievementUnlocksCompanion Function({
      Value<int> id,
      required String achievementKey,
      required DateTime unlockedAt,
    });
typedef $$AchievementUnlocksTableUpdateCompanionBuilder =
    AchievementUnlocksCompanion Function({
      Value<int> id,
      Value<String> achievementKey,
      Value<DateTime> unlockedAt,
    });

class $$AchievementUnlocksTableFilterComposer
    extends Composer<_$LeafLogDatabase, $AchievementUnlocksTable> {
  $$AchievementUnlocksTableFilterComposer({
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

  ColumnFilters<String> get achievementKey => $composableBuilder(
    column: $table.achievementKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get unlockedAt => $composableBuilder(
    column: $table.unlockedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$AchievementUnlocksTableOrderingComposer
    extends Composer<_$LeafLogDatabase, $AchievementUnlocksTable> {
  $$AchievementUnlocksTableOrderingComposer({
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

  ColumnOrderings<String> get achievementKey => $composableBuilder(
    column: $table.achievementKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get unlockedAt => $composableBuilder(
    column: $table.unlockedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AchievementUnlocksTableAnnotationComposer
    extends Composer<_$LeafLogDatabase, $AchievementUnlocksTable> {
  $$AchievementUnlocksTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get achievementKey => $composableBuilder(
    column: $table.achievementKey,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get unlockedAt => $composableBuilder(
    column: $table.unlockedAt,
    builder: (column) => column,
  );
}

class $$AchievementUnlocksTableTableManager
    extends
        RootTableManager<
          _$LeafLogDatabase,
          $AchievementUnlocksTable,
          AchievementUnlock,
          $$AchievementUnlocksTableFilterComposer,
          $$AchievementUnlocksTableOrderingComposer,
          $$AchievementUnlocksTableAnnotationComposer,
          $$AchievementUnlocksTableCreateCompanionBuilder,
          $$AchievementUnlocksTableUpdateCompanionBuilder,
          (
            AchievementUnlock,
            BaseReferences<
              _$LeafLogDatabase,
              $AchievementUnlocksTable,
              AchievementUnlock
            >,
          ),
          AchievementUnlock,
          PrefetchHooks Function()
        > {
  $$AchievementUnlocksTableTableManager(
    _$LeafLogDatabase db,
    $AchievementUnlocksTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AchievementUnlocksTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AchievementUnlocksTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AchievementUnlocksTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> achievementKey = const Value.absent(),
                Value<DateTime> unlockedAt = const Value.absent(),
              }) => AchievementUnlocksCompanion(
                id: id,
                achievementKey: achievementKey,
                unlockedAt: unlockedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String achievementKey,
                required DateTime unlockedAt,
              }) => AchievementUnlocksCompanion.insert(
                id: id,
                achievementKey: achievementKey,
                unlockedAt: unlockedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$AchievementUnlocksTable, AchievementUnlock>(
                    table,
                  ),
                  BaseReferences<
                    _$LeafLogDatabase,
                    $AchievementUnlocksTable,
                    AchievementUnlock
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$AchievementUnlocksTableProcessedTableManager =
    ProcessedTableManager<
      _$LeafLogDatabase,
      $AchievementUnlocksTable,
      AchievementUnlock,
      $$AchievementUnlocksTableFilterComposer,
      $$AchievementUnlocksTableOrderingComposer,
      $$AchievementUnlocksTableAnnotationComposer,
      $$AchievementUnlocksTableCreateCompanionBuilder,
      $$AchievementUnlocksTableUpdateCompanionBuilder,
      (
        AchievementUnlock,
        BaseReferences<
          _$LeafLogDatabase,
          $AchievementUnlocksTable,
          AchievementUnlock
        >,
      ),
      AchievementUnlock,
      PrefetchHooks Function()
    >;
typedef $$SavedFiltersTableCreateCompanionBuilder =
    SavedFiltersCompanion Function({
      Value<int> id,
      required String name,
      required String query,
      Value<String?> room,
      Value<String?> lightLevel,
      required String sortKey,
      required DateTime createdAt,
    });
typedef $$SavedFiltersTableUpdateCompanionBuilder =
    SavedFiltersCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<String> query,
      Value<String?> room,
      Value<String?> lightLevel,
      Value<String> sortKey,
      Value<DateTime> createdAt,
    });

class $$SavedFiltersTableFilterComposer
    extends Composer<_$LeafLogDatabase, $SavedFiltersTable> {
  $$SavedFiltersTableFilterComposer({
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

  ColumnFilters<String> get query => $composableBuilder(
    column: $table.query,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get room => $composableBuilder(
    column: $table.room,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get lightLevel => $composableBuilder(
    column: $table.lightLevel,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sortKey => $composableBuilder(
    column: $table.sortKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SavedFiltersTableOrderingComposer
    extends Composer<_$LeafLogDatabase, $SavedFiltersTable> {
  $$SavedFiltersTableOrderingComposer({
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

  ColumnOrderings<String> get query => $composableBuilder(
    column: $table.query,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get room => $composableBuilder(
    column: $table.room,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get lightLevel => $composableBuilder(
    column: $table.lightLevel,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sortKey => $composableBuilder(
    column: $table.sortKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SavedFiltersTableAnnotationComposer
    extends Composer<_$LeafLogDatabase, $SavedFiltersTable> {
  $$SavedFiltersTableAnnotationComposer({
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

  GeneratedColumn<String> get query =>
      $composableBuilder(column: $table.query, builder: (column) => column);

  GeneratedColumn<String> get room =>
      $composableBuilder(column: $table.room, builder: (column) => column);

  GeneratedColumn<String> get lightLevel => $composableBuilder(
    column: $table.lightLevel,
    builder: (column) => column,
  );

  GeneratedColumn<String> get sortKey =>
      $composableBuilder(column: $table.sortKey, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$SavedFiltersTableTableManager
    extends
        RootTableManager<
          _$LeafLogDatabase,
          $SavedFiltersTable,
          SavedFilter,
          $$SavedFiltersTableFilterComposer,
          $$SavedFiltersTableOrderingComposer,
          $$SavedFiltersTableAnnotationComposer,
          $$SavedFiltersTableCreateCompanionBuilder,
          $$SavedFiltersTableUpdateCompanionBuilder,
          (
            SavedFilter,
            BaseReferences<_$LeafLogDatabase, $SavedFiltersTable, SavedFilter>,
          ),
          SavedFilter,
          PrefetchHooks Function()
        > {
  $$SavedFiltersTableTableManager(
    _$LeafLogDatabase db,
    $SavedFiltersTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SavedFiltersTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SavedFiltersTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SavedFiltersTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> query = const Value.absent(),
                Value<String?> room = const Value.absent(),
                Value<String?> lightLevel = const Value.absent(),
                Value<String> sortKey = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => SavedFiltersCompanion(
                id: id,
                name: name,
                query: query,
                room: room,
                lightLevel: lightLevel,
                sortKey: sortKey,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                required String query,
                Value<String?> room = const Value.absent(),
                Value<String?> lightLevel = const Value.absent(),
                required String sortKey,
                required DateTime createdAt,
              }) => SavedFiltersCompanion.insert(
                id: id,
                name: name,
                query: query,
                room: room,
                lightLevel: lightLevel,
                sortKey: sortKey,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SavedFiltersTable, SavedFilter>(table),
                  BaseReferences<
                    _$LeafLogDatabase,
                    $SavedFiltersTable,
                    SavedFilter
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SavedFiltersTableProcessedTableManager =
    ProcessedTableManager<
      _$LeafLogDatabase,
      $SavedFiltersTable,
      SavedFilter,
      $$SavedFiltersTableFilterComposer,
      $$SavedFiltersTableOrderingComposer,
      $$SavedFiltersTableAnnotationComposer,
      $$SavedFiltersTableCreateCompanionBuilder,
      $$SavedFiltersTableUpdateCompanionBuilder,
      (
        SavedFilter,
        BaseReferences<_$LeafLogDatabase, $SavedFiltersTable, SavedFilter>,
      ),
      SavedFilter,
      PrefetchHooks Function()
    >;
typedef $$PlantPhotosTableCreateCompanionBuilder =
    PlantPhotosCompanion Function({
      Value<int> id,
      required int plantId,
      required String photoPath,
      required DateTime takenAt,
      Value<String?> caption,
    });
typedef $$PlantPhotosTableUpdateCompanionBuilder =
    PlantPhotosCompanion Function({
      Value<int> id,
      Value<int> plantId,
      Value<String> photoPath,
      Value<DateTime> takenAt,
      Value<String?> caption,
    });

final class $$PlantPhotosTableReferences
    extends BaseReferences<_$LeafLogDatabase, $PlantPhotosTable, PlantPhoto> {
  $$PlantPhotosTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $PlantsTable _plantIdTable(_$LeafLogDatabase db) =>
      db.plants.createAlias('plant_photos__plant_id__plants__id');

  $$PlantsTableProcessedTableManager get plantId {
    final $_column = $_itemColumn<int>('plant_id')!;

    final manager = $$PlantsTableTableManager(
      $_db,
      $_db.plants,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_plantIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$PlantPhotosTableFilterComposer
    extends Composer<_$LeafLogDatabase, $PlantPhotosTable> {
  $$PlantPhotosTableFilterComposer({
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

  ColumnFilters<String> get photoPath => $composableBuilder(
    column: $table.photoPath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get takenAt => $composableBuilder(
    column: $table.takenAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get caption => $composableBuilder(
    column: $table.caption,
    builder: (column) => ColumnFilters(column),
  );

  $$PlantsTableFilterComposer get plantId {
    final $$PlantsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.plantId,
      referencedTable: $db.plants,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PlantsTableFilterComposer(
            $db: $db,
            $table: $db.plants,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PlantPhotosTableOrderingComposer
    extends Composer<_$LeafLogDatabase, $PlantPhotosTable> {
  $$PlantPhotosTableOrderingComposer({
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

  ColumnOrderings<String> get photoPath => $composableBuilder(
    column: $table.photoPath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get takenAt => $composableBuilder(
    column: $table.takenAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get caption => $composableBuilder(
    column: $table.caption,
    builder: (column) => ColumnOrderings(column),
  );

  $$PlantsTableOrderingComposer get plantId {
    final $$PlantsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.plantId,
      referencedTable: $db.plants,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PlantsTableOrderingComposer(
            $db: $db,
            $table: $db.plants,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PlantPhotosTableAnnotationComposer
    extends Composer<_$LeafLogDatabase, $PlantPhotosTable> {
  $$PlantPhotosTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get photoPath =>
      $composableBuilder(column: $table.photoPath, builder: (column) => column);

  GeneratedColumn<DateTime> get takenAt =>
      $composableBuilder(column: $table.takenAt, builder: (column) => column);

  GeneratedColumn<String> get caption =>
      $composableBuilder(column: $table.caption, builder: (column) => column);

  $$PlantsTableAnnotationComposer get plantId {
    final $$PlantsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.plantId,
      referencedTable: $db.plants,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PlantsTableAnnotationComposer(
            $db: $db,
            $table: $db.plants,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PlantPhotosTableTableManager
    extends
        RootTableManager<
          _$LeafLogDatabase,
          $PlantPhotosTable,
          PlantPhoto,
          $$PlantPhotosTableFilterComposer,
          $$PlantPhotosTableOrderingComposer,
          $$PlantPhotosTableAnnotationComposer,
          $$PlantPhotosTableCreateCompanionBuilder,
          $$PlantPhotosTableUpdateCompanionBuilder,
          (PlantPhoto, $$PlantPhotosTableReferences),
          PlantPhoto,
          PrefetchHooks Function({bool plantId})
        > {
  $$PlantPhotosTableTableManager(_$LeafLogDatabase db, $PlantPhotosTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PlantPhotosTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PlantPhotosTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PlantPhotosTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> plantId = const Value.absent(),
                Value<String> photoPath = const Value.absent(),
                Value<DateTime> takenAt = const Value.absent(),
                Value<String?> caption = const Value.absent(),
              }) => PlantPhotosCompanion(
                id: id,
                plantId: plantId,
                photoPath: photoPath,
                takenAt: takenAt,
                caption: caption,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int plantId,
                required String photoPath,
                required DateTime takenAt,
                Value<String?> caption = const Value.absent(),
              }) => PlantPhotosCompanion.insert(
                id: id,
                plantId: plantId,
                photoPath: photoPath,
                takenAt: takenAt,
                caption: caption,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$PlantPhotosTable, PlantPhoto>(table),
                  $$PlantPhotosTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({plantId = false}) {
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
                    if (plantId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.plantId,
                        referencedTable: $$PlantPhotosTableReferences
                            ._plantIdTable(db),
                        referencedColumn: $$PlantPhotosTableReferences
                            ._plantIdTable(db)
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

typedef $$PlantPhotosTableProcessedTableManager =
    ProcessedTableManager<
      _$LeafLogDatabase,
      $PlantPhotosTable,
      PlantPhoto,
      $$PlantPhotosTableFilterComposer,
      $$PlantPhotosTableOrderingComposer,
      $$PlantPhotosTableAnnotationComposer,
      $$PlantPhotosTableCreateCompanionBuilder,
      $$PlantPhotosTableUpdateCompanionBuilder,
      (PlantPhoto, $$PlantPhotosTableReferences),
      PlantPhoto,
      PrefetchHooks Function({bool plantId})
    >;

class $LeafLogDatabaseManager {
  final _$LeafLogDatabase _db;
  $LeafLogDatabaseManager(this._db);
  $$PlantsTableTableManager get plants =>
      $$PlantsTableTableManager(_db, _db.plants);
  $$CareSchedulesTableTableManager get careSchedules =>
      $$CareSchedulesTableTableManager(_db, _db.careSchedules);
  $$CareLogsTableTableManager get careLogs =>
      $$CareLogsTableTableManager(_db, _db.careLogs);
  $$GrowthNotesTableTableManager get growthNotes =>
      $$GrowthNotesTableTableManager(_db, _db.growthNotes);
  $$AppSettingsTableTableManager get appSettings =>
      $$AppSettingsTableTableManager(_db, _db.appSettings);
  $$HealthSnapshotsTableTableManager get healthSnapshots =>
      $$HealthSnapshotsTableTableManager(_db, _db.healthSnapshots);
  $$WeatherEntriesTableTableManager get weatherEntries =>
      $$WeatherEntriesTableTableManager(_db, _db.weatherEntries);
  $$FertilizerLogsTableTableManager get fertilizerLogs =>
      $$FertilizerLogsTableTableManager(_db, _db.fertilizerLogs);
  $$LightLogsTableTableManager get lightLogs =>
      $$LightLogsTableTableManager(_db, _db.lightLogs);
  $$PestIncidentsTableTableManager get pestIncidents =>
      $$PestIncidentsTableTableManager(_db, _db.pestIncidents);
  $$PestTreatmentsTableTableManager get pestTreatments =>
      $$PestTreatmentsTableTableManager(_db, _db.pestTreatments);
  $$PropagationsTableTableManager get propagations =>
      $$PropagationsTableTableManager(_db, _db.propagations);
  $$PlantTagsTableTableManager get plantTags =>
      $$PlantTagsTableTableManager(_db, _db.plantTags);
  $$WishlistItemsTableTableManager get wishlistItems =>
      $$WishlistItemsTableTableManager(_db, _db.wishlistItems);
  $$AchievementUnlocksTableTableManager get achievementUnlocks =>
      $$AchievementUnlocksTableTableManager(_db, _db.achievementUnlocks);
  $$SavedFiltersTableTableManager get savedFilters =>
      $$SavedFiltersTableTableManager(_db, _db.savedFilters);
  $$PlantPhotosTableTableManager get plantPhotos =>
      $$PlantPhotosTableTableManager(_db, _db.plantPhotos);
}
