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
  const AppSetting({
    required this.id,
    required this.themeMode,
    required this.unitSystem,
    required this.notificationsEnabled,
    required this.reminderHour,
    required this.reminderMinute,
    required this.onboardingCompleted,
    this.defaultGreetingName,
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
          ..write('defaultGreetingName: $defaultGreetingName')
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
          other.defaultGreetingName == this.defaultGreetingName);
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
  const AppSettingsCompanion({
    this.id = const Value.absent(),
    this.themeMode = const Value.absent(),
    this.unitSystem = const Value.absent(),
    this.notificationsEnabled = const Value.absent(),
    this.reminderHour = const Value.absent(),
    this.reminderMinute = const Value.absent(),
    this.onboardingCompleted = const Value.absent(),
    this.defaultGreetingName = const Value.absent(),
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
          ..write('defaultGreetingName: $defaultGreetingName')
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
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (careSchedulesRefs) db.careSchedules,
                    if (careLogsRefs) db.careLogs,
                    if (growthNotesRefs) db.growthNotes,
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
              }) => AppSettingsCompanion(
                id: id,
                themeMode: themeMode,
                unitSystem: unitSystem,
                notificationsEnabled: notificationsEnabled,
                reminderHour: reminderHour,
                reminderMinute: reminderMinute,
                onboardingCompleted: onboardingCompleted,
                defaultGreetingName: defaultGreetingName,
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
              }) => AppSettingsCompanion.insert(
                id: id,
                themeMode: themeMode,
                unitSystem: unitSystem,
                notificationsEnabled: notificationsEnabled,
                reminderHour: reminderHour,
                reminderMinute: reminderMinute,
                onboardingCompleted: onboardingCompleted,
                defaultGreetingName: defaultGreetingName,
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
}
