// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'database.dart';

// ignore_for_file: type=lint
class $TripsTableTable extends TripsTable
    with TableInfo<$TripsTableTable, TripEntity> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TripsTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _tripIdMeta = const VerificationMeta('tripId');
  @override
  late final GeneratedColumn<String> tripId = GeneratedColumn<String>(
    'trip_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  @override
  late final GeneratedColumn<String> userId = GeneratedColumn<String>(
    'user_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _cardTypeMeta = const VerificationMeta(
    'cardType',
  );
  @override
  late final GeneratedColumn<String> cardType = GeneratedColumn<String>(
    'card_type',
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
  static const VerificationMeta _schemaVersionMeta = const VerificationMeta(
    'schemaVersion',
  );
  @override
  late final GeneratedColumn<int> schemaVersion = GeneratedColumn<int>(
    'schema_version',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _isDeletedMeta = const VerificationMeta(
    'isDeleted',
  );
  @override
  late final GeneratedColumn<bool> isDeleted = GeneratedColumn<bool>(
    'is_deleted',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_deleted" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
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
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _nameMetaMeta = const VerificationMeta(
    'nameMeta',
  );
  @override
  late final GeneratedColumn<String> nameMeta = GeneratedColumn<String>(
    'name_meta',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _destinationMeta = const VerificationMeta(
    'destination',
  );
  @override
  late final GeneratedColumn<String> destination = GeneratedColumn<String>(
    'destination',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _destinationMetaMeta = const VerificationMeta(
    'destinationMeta',
  );
  @override
  late final GeneratedColumn<String> destinationMeta = GeneratedColumn<String>(
    'destination_meta',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _departureTimeMeta = const VerificationMeta(
    'departureTime',
  );
  @override
  late final GeneratedColumn<String> departureTime = GeneratedColumn<String>(
    'departure_time',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _departureTimeMetaMeta = const VerificationMeta(
    'departureTimeMeta',
  );
  @override
  late final GeneratedColumn<String> departureTimeMeta =
      GeneratedColumn<String>(
        'departure_time_meta',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _arrivalTimeMeta = const VerificationMeta(
    'arrivalTime',
  );
  @override
  late final GeneratedColumn<String> arrivalTime = GeneratedColumn<String>(
    'arrival_time',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _arrivalTimeMetaMeta = const VerificationMeta(
    'arrivalTimeMeta',
  );
  @override
  late final GeneratedColumn<String> arrivalTimeMeta = GeneratedColumn<String>(
    'arrival_time_meta',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _checklistMeta = const VerificationMeta(
    'checklist',
  );
  @override
  late final GeneratedColumn<String> checklist = GeneratedColumn<String>(
    'checklist',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    tripId,
    userId,
    cardType,
    createdAt,
    updatedAt,
    schemaVersion,
    isDeleted,
    deletedAt,
    name,
    nameMeta,
    destination,
    destinationMeta,
    departureTime,
    departureTimeMeta,
    arrivalTime,
    arrivalTimeMeta,
    checklist,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'trips_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<TripEntity> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('trip_id')) {
      context.handle(
        _tripIdMeta,
        tripId.isAcceptableOrUnknown(data['trip_id']!, _tripIdMeta),
      );
    } else if (isInserting) {
      context.missing(_tripIdMeta);
    }
    if (data.containsKey('user_id')) {
      context.handle(
        _userIdMeta,
        userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta),
      );
    } else if (isInserting) {
      context.missing(_userIdMeta);
    }
    if (data.containsKey('card_type')) {
      context.handle(
        _cardTypeMeta,
        cardType.isAcceptableOrUnknown(data['card_type']!, _cardTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_cardTypeMeta);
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
    if (data.containsKey('schema_version')) {
      context.handle(
        _schemaVersionMeta,
        schemaVersion.isAcceptableOrUnknown(
          data['schema_version']!,
          _schemaVersionMeta,
        ),
      );
    }
    if (data.containsKey('is_deleted')) {
      context.handle(
        _isDeletedMeta,
        isDeleted.isAcceptableOrUnknown(data['is_deleted']!, _isDeletedMeta),
      );
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    }
    if (data.containsKey('name_meta')) {
      context.handle(
        _nameMetaMeta,
        nameMeta.isAcceptableOrUnknown(data['name_meta']!, _nameMetaMeta),
      );
    }
    if (data.containsKey('destination')) {
      context.handle(
        _destinationMeta,
        destination.isAcceptableOrUnknown(
          data['destination']!,
          _destinationMeta,
        ),
      );
    }
    if (data.containsKey('destination_meta')) {
      context.handle(
        _destinationMetaMeta,
        destinationMeta.isAcceptableOrUnknown(
          data['destination_meta']!,
          _destinationMetaMeta,
        ),
      );
    }
    if (data.containsKey('departure_time')) {
      context.handle(
        _departureTimeMeta,
        departureTime.isAcceptableOrUnknown(
          data['departure_time']!,
          _departureTimeMeta,
        ),
      );
    }
    if (data.containsKey('departure_time_meta')) {
      context.handle(
        _departureTimeMetaMeta,
        departureTimeMeta.isAcceptableOrUnknown(
          data['departure_time_meta']!,
          _departureTimeMetaMeta,
        ),
      );
    }
    if (data.containsKey('arrival_time')) {
      context.handle(
        _arrivalTimeMeta,
        arrivalTime.isAcceptableOrUnknown(
          data['arrival_time']!,
          _arrivalTimeMeta,
        ),
      );
    }
    if (data.containsKey('arrival_time_meta')) {
      context.handle(
        _arrivalTimeMetaMeta,
        arrivalTimeMeta.isAcceptableOrUnknown(
          data['arrival_time_meta']!,
          _arrivalTimeMetaMeta,
        ),
      );
    }
    if (data.containsKey('checklist')) {
      context.handle(
        _checklistMeta,
        checklist.isAcceptableOrUnknown(data['checklist']!, _checklistMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {tripId};
  @override
  TripEntity map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TripEntity(
      tripId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}trip_id'],
      )!,
      userId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}user_id'],
      )!,
      cardType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}card_type'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      schemaVersion: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}schema_version'],
      )!,
      isDeleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_deleted'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}deleted_at'],
      ),
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      ),
      nameMeta: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name_meta'],
      ),
      destination: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}destination'],
      ),
      destinationMeta: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}destination_meta'],
      ),
      departureTime: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}departure_time'],
      ),
      departureTimeMeta: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}departure_time_meta'],
      ),
      arrivalTime: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}arrival_time'],
      ),
      arrivalTimeMeta: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}arrival_time_meta'],
      ),
      checklist: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}checklist'],
      ),
    );
  }

  @override
  $TripsTableTable createAlias(String alias) {
    return $TripsTableTable(attachedDatabase, alias);
  }
}

class TripEntity extends DataClass implements Insertable<TripEntity> {
  final String tripId;
  final String userId;
  final String cardType;
  final DateTime createdAt;
  final DateTime updatedAt;
  final int schemaVersion;
  final bool isDeleted;
  final DateTime? deletedAt;
  final String? name;
  final String? nameMeta;
  final String? destination;
  final String? destinationMeta;
  final String? departureTime;
  final String? departureTimeMeta;
  final String? arrivalTime;
  final String? arrivalTimeMeta;
  final String? checklist;
  const TripEntity({
    required this.tripId,
    required this.userId,
    required this.cardType,
    required this.createdAt,
    required this.updatedAt,
    required this.schemaVersion,
    required this.isDeleted,
    this.deletedAt,
    this.name,
    this.nameMeta,
    this.destination,
    this.destinationMeta,
    this.departureTime,
    this.departureTimeMeta,
    this.arrivalTime,
    this.arrivalTimeMeta,
    this.checklist,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['trip_id'] = Variable<String>(tripId);
    map['user_id'] = Variable<String>(userId);
    map['card_type'] = Variable<String>(cardType);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    map['schema_version'] = Variable<int>(schemaVersion);
    map['is_deleted'] = Variable<bool>(isDeleted);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    if (!nullToAbsent || name != null) {
      map['name'] = Variable<String>(name);
    }
    if (!nullToAbsent || nameMeta != null) {
      map['name_meta'] = Variable<String>(nameMeta);
    }
    if (!nullToAbsent || destination != null) {
      map['destination'] = Variable<String>(destination);
    }
    if (!nullToAbsent || destinationMeta != null) {
      map['destination_meta'] = Variable<String>(destinationMeta);
    }
    if (!nullToAbsent || departureTime != null) {
      map['departure_time'] = Variable<String>(departureTime);
    }
    if (!nullToAbsent || departureTimeMeta != null) {
      map['departure_time_meta'] = Variable<String>(departureTimeMeta);
    }
    if (!nullToAbsent || arrivalTime != null) {
      map['arrival_time'] = Variable<String>(arrivalTime);
    }
    if (!nullToAbsent || arrivalTimeMeta != null) {
      map['arrival_time_meta'] = Variable<String>(arrivalTimeMeta);
    }
    if (!nullToAbsent || checklist != null) {
      map['checklist'] = Variable<String>(checklist);
    }
    return map;
  }

  TripsTableCompanion toCompanion(bool nullToAbsent) {
    return TripsTableCompanion(
      tripId: Value(tripId),
      userId: Value(userId),
      cardType: Value(cardType),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      schemaVersion: Value(schemaVersion),
      isDeleted: Value(isDeleted),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      name: name == null && nullToAbsent ? const Value.absent() : Value(name),
      nameMeta: nameMeta == null && nullToAbsent
          ? const Value.absent()
          : Value(nameMeta),
      destination: destination == null && nullToAbsent
          ? const Value.absent()
          : Value(destination),
      destinationMeta: destinationMeta == null && nullToAbsent
          ? const Value.absent()
          : Value(destinationMeta),
      departureTime: departureTime == null && nullToAbsent
          ? const Value.absent()
          : Value(departureTime),
      departureTimeMeta: departureTimeMeta == null && nullToAbsent
          ? const Value.absent()
          : Value(departureTimeMeta),
      arrivalTime: arrivalTime == null && nullToAbsent
          ? const Value.absent()
          : Value(arrivalTime),
      arrivalTimeMeta: arrivalTimeMeta == null && nullToAbsent
          ? const Value.absent()
          : Value(arrivalTimeMeta),
      checklist: checklist == null && nullToAbsent
          ? const Value.absent()
          : Value(checklist),
    );
  }

  factory TripEntity.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TripEntity(
      tripId: serializer.fromJson<String>(json['tripId']),
      userId: serializer.fromJson<String>(json['userId']),
      cardType: serializer.fromJson<String>(json['cardType']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      schemaVersion: serializer.fromJson<int>(json['schemaVersion']),
      isDeleted: serializer.fromJson<bool>(json['isDeleted']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
      name: serializer.fromJson<String?>(json['name']),
      nameMeta: serializer.fromJson<String?>(json['nameMeta']),
      destination: serializer.fromJson<String?>(json['destination']),
      destinationMeta: serializer.fromJson<String?>(json['destinationMeta']),
      departureTime: serializer.fromJson<String?>(json['departureTime']),
      departureTimeMeta: serializer.fromJson<String?>(
        json['departureTimeMeta'],
      ),
      arrivalTime: serializer.fromJson<String?>(json['arrivalTime']),
      arrivalTimeMeta: serializer.fromJson<String?>(json['arrivalTimeMeta']),
      checklist: serializer.fromJson<String?>(json['checklist']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'tripId': serializer.toJson<String>(tripId),
      'userId': serializer.toJson<String>(userId),
      'cardType': serializer.toJson<String>(cardType),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'schemaVersion': serializer.toJson<int>(schemaVersion),
      'isDeleted': serializer.toJson<bool>(isDeleted),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
      'name': serializer.toJson<String?>(name),
      'nameMeta': serializer.toJson<String?>(nameMeta),
      'destination': serializer.toJson<String?>(destination),
      'destinationMeta': serializer.toJson<String?>(destinationMeta),
      'departureTime': serializer.toJson<String?>(departureTime),
      'departureTimeMeta': serializer.toJson<String?>(departureTimeMeta),
      'arrivalTime': serializer.toJson<String?>(arrivalTime),
      'arrivalTimeMeta': serializer.toJson<String?>(arrivalTimeMeta),
      'checklist': serializer.toJson<String?>(checklist),
    };
  }

  TripEntity copyWith({
    String? tripId,
    String? userId,
    String? cardType,
    DateTime? createdAt,
    DateTime? updatedAt,
    int? schemaVersion,
    bool? isDeleted,
    Value<DateTime?> deletedAt = const Value.absent(),
    Value<String?> name = const Value.absent(),
    Value<String?> nameMeta = const Value.absent(),
    Value<String?> destination = const Value.absent(),
    Value<String?> destinationMeta = const Value.absent(),
    Value<String?> departureTime = const Value.absent(),
    Value<String?> departureTimeMeta = const Value.absent(),
    Value<String?> arrivalTime = const Value.absent(),
    Value<String?> arrivalTimeMeta = const Value.absent(),
    Value<String?> checklist = const Value.absent(),
  }) => TripEntity(
    tripId: tripId ?? this.tripId,
    userId: userId ?? this.userId,
    cardType: cardType ?? this.cardType,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    schemaVersion: schemaVersion ?? this.schemaVersion,
    isDeleted: isDeleted ?? this.isDeleted,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
    name: name.present ? name.value : this.name,
    nameMeta: nameMeta.present ? nameMeta.value : this.nameMeta,
    destination: destination.present ? destination.value : this.destination,
    destinationMeta: destinationMeta.present
        ? destinationMeta.value
        : this.destinationMeta,
    departureTime: departureTime.present
        ? departureTime.value
        : this.departureTime,
    departureTimeMeta: departureTimeMeta.present
        ? departureTimeMeta.value
        : this.departureTimeMeta,
    arrivalTime: arrivalTime.present ? arrivalTime.value : this.arrivalTime,
    arrivalTimeMeta: arrivalTimeMeta.present
        ? arrivalTimeMeta.value
        : this.arrivalTimeMeta,
    checklist: checklist.present ? checklist.value : this.checklist,
  );
  TripEntity copyWithCompanion(TripsTableCompanion data) {
    return TripEntity(
      tripId: data.tripId.present ? data.tripId.value : this.tripId,
      userId: data.userId.present ? data.userId.value : this.userId,
      cardType: data.cardType.present ? data.cardType.value : this.cardType,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      schemaVersion: data.schemaVersion.present
          ? data.schemaVersion.value
          : this.schemaVersion,
      isDeleted: data.isDeleted.present ? data.isDeleted.value : this.isDeleted,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      name: data.name.present ? data.name.value : this.name,
      nameMeta: data.nameMeta.present ? data.nameMeta.value : this.nameMeta,
      destination: data.destination.present
          ? data.destination.value
          : this.destination,
      destinationMeta: data.destinationMeta.present
          ? data.destinationMeta.value
          : this.destinationMeta,
      departureTime: data.departureTime.present
          ? data.departureTime.value
          : this.departureTime,
      departureTimeMeta: data.departureTimeMeta.present
          ? data.departureTimeMeta.value
          : this.departureTimeMeta,
      arrivalTime: data.arrivalTime.present
          ? data.arrivalTime.value
          : this.arrivalTime,
      arrivalTimeMeta: data.arrivalTimeMeta.present
          ? data.arrivalTimeMeta.value
          : this.arrivalTimeMeta,
      checklist: data.checklist.present ? data.checklist.value : this.checklist,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TripEntity(')
          ..write('tripId: $tripId, ')
          ..write('userId: $userId, ')
          ..write('cardType: $cardType, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('schemaVersion: $schemaVersion, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('name: $name, ')
          ..write('nameMeta: $nameMeta, ')
          ..write('destination: $destination, ')
          ..write('destinationMeta: $destinationMeta, ')
          ..write('departureTime: $departureTime, ')
          ..write('departureTimeMeta: $departureTimeMeta, ')
          ..write('arrivalTime: $arrivalTime, ')
          ..write('arrivalTimeMeta: $arrivalTimeMeta, ')
          ..write('checklist: $checklist')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    tripId,
    userId,
    cardType,
    createdAt,
    updatedAt,
    schemaVersion,
    isDeleted,
    deletedAt,
    name,
    nameMeta,
    destination,
    destinationMeta,
    departureTime,
    departureTimeMeta,
    arrivalTime,
    arrivalTimeMeta,
    checklist,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TripEntity &&
          other.tripId == this.tripId &&
          other.userId == this.userId &&
          other.cardType == this.cardType &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.schemaVersion == this.schemaVersion &&
          other.isDeleted == this.isDeleted &&
          other.deletedAt == this.deletedAt &&
          other.name == this.name &&
          other.nameMeta == this.nameMeta &&
          other.destination == this.destination &&
          other.destinationMeta == this.destinationMeta &&
          other.departureTime == this.departureTime &&
          other.departureTimeMeta == this.departureTimeMeta &&
          other.arrivalTime == this.arrivalTime &&
          other.arrivalTimeMeta == this.arrivalTimeMeta &&
          other.checklist == this.checklist);
}

class TripsTableCompanion extends UpdateCompanion<TripEntity> {
  final Value<String> tripId;
  final Value<String> userId;
  final Value<String> cardType;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<int> schemaVersion;
  final Value<bool> isDeleted;
  final Value<DateTime?> deletedAt;
  final Value<String?> name;
  final Value<String?> nameMeta;
  final Value<String?> destination;
  final Value<String?> destinationMeta;
  final Value<String?> departureTime;
  final Value<String?> departureTimeMeta;
  final Value<String?> arrivalTime;
  final Value<String?> arrivalTimeMeta;
  final Value<String?> checklist;
  final Value<int> rowid;
  const TripsTableCompanion({
    this.tripId = const Value.absent(),
    this.userId = const Value.absent(),
    this.cardType = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.schemaVersion = const Value.absent(),
    this.isDeleted = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.name = const Value.absent(),
    this.nameMeta = const Value.absent(),
    this.destination = const Value.absent(),
    this.destinationMeta = const Value.absent(),
    this.departureTime = const Value.absent(),
    this.departureTimeMeta = const Value.absent(),
    this.arrivalTime = const Value.absent(),
    this.arrivalTimeMeta = const Value.absent(),
    this.checklist = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  TripsTableCompanion.insert({
    required String tripId,
    required String userId,
    required String cardType,
    required DateTime createdAt,
    required DateTime updatedAt,
    this.schemaVersion = const Value.absent(),
    this.isDeleted = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.name = const Value.absent(),
    this.nameMeta = const Value.absent(),
    this.destination = const Value.absent(),
    this.destinationMeta = const Value.absent(),
    this.departureTime = const Value.absent(),
    this.departureTimeMeta = const Value.absent(),
    this.arrivalTime = const Value.absent(),
    this.arrivalTimeMeta = const Value.absent(),
    this.checklist = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : tripId = Value(tripId),
       userId = Value(userId),
       cardType = Value(cardType),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<TripEntity> custom({
    Expression<String>? tripId,
    Expression<String>? userId,
    Expression<String>? cardType,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? schemaVersion,
    Expression<bool>? isDeleted,
    Expression<DateTime>? deletedAt,
    Expression<String>? name,
    Expression<String>? nameMeta,
    Expression<String>? destination,
    Expression<String>? destinationMeta,
    Expression<String>? departureTime,
    Expression<String>? departureTimeMeta,
    Expression<String>? arrivalTime,
    Expression<String>? arrivalTimeMeta,
    Expression<String>? checklist,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (tripId != null) 'trip_id': tripId,
      if (userId != null) 'user_id': userId,
      if (cardType != null) 'card_type': cardType,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (schemaVersion != null) 'schema_version': schemaVersion,
      if (isDeleted != null) 'is_deleted': isDeleted,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (name != null) 'name': name,
      if (nameMeta != null) 'name_meta': nameMeta,
      if (destination != null) 'destination': destination,
      if (destinationMeta != null) 'destination_meta': destinationMeta,
      if (departureTime != null) 'departure_time': departureTime,
      if (departureTimeMeta != null) 'departure_time_meta': departureTimeMeta,
      if (arrivalTime != null) 'arrival_time': arrivalTime,
      if (arrivalTimeMeta != null) 'arrival_time_meta': arrivalTimeMeta,
      if (checklist != null) 'checklist': checklist,
      if (rowid != null) 'rowid': rowid,
    });
  }

  TripsTableCompanion copyWith({
    Value<String>? tripId,
    Value<String>? userId,
    Value<String>? cardType,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<int>? schemaVersion,
    Value<bool>? isDeleted,
    Value<DateTime?>? deletedAt,
    Value<String?>? name,
    Value<String?>? nameMeta,
    Value<String?>? destination,
    Value<String?>? destinationMeta,
    Value<String?>? departureTime,
    Value<String?>? departureTimeMeta,
    Value<String?>? arrivalTime,
    Value<String?>? arrivalTimeMeta,
    Value<String?>? checklist,
    Value<int>? rowid,
  }) {
    return TripsTableCompanion(
      tripId: tripId ?? this.tripId,
      userId: userId ?? this.userId,
      cardType: cardType ?? this.cardType,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      schemaVersion: schemaVersion ?? this.schemaVersion,
      isDeleted: isDeleted ?? this.isDeleted,
      deletedAt: deletedAt ?? this.deletedAt,
      name: name ?? this.name,
      nameMeta: nameMeta ?? this.nameMeta,
      destination: destination ?? this.destination,
      destinationMeta: destinationMeta ?? this.destinationMeta,
      departureTime: departureTime ?? this.departureTime,
      departureTimeMeta: departureTimeMeta ?? this.departureTimeMeta,
      arrivalTime: arrivalTime ?? this.arrivalTime,
      arrivalTimeMeta: arrivalTimeMeta ?? this.arrivalTimeMeta,
      checklist: checklist ?? this.checklist,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (tripId.present) {
      map['trip_id'] = Variable<String>(tripId.value);
    }
    if (userId.present) {
      map['user_id'] = Variable<String>(userId.value);
    }
    if (cardType.present) {
      map['card_type'] = Variable<String>(cardType.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (schemaVersion.present) {
      map['schema_version'] = Variable<int>(schemaVersion.value);
    }
    if (isDeleted.present) {
      map['is_deleted'] = Variable<bool>(isDeleted.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (nameMeta.present) {
      map['name_meta'] = Variable<String>(nameMeta.value);
    }
    if (destination.present) {
      map['destination'] = Variable<String>(destination.value);
    }
    if (destinationMeta.present) {
      map['destination_meta'] = Variable<String>(destinationMeta.value);
    }
    if (departureTime.present) {
      map['departure_time'] = Variable<String>(departureTime.value);
    }
    if (departureTimeMeta.present) {
      map['departure_time_meta'] = Variable<String>(departureTimeMeta.value);
    }
    if (arrivalTime.present) {
      map['arrival_time'] = Variable<String>(arrivalTime.value);
    }
    if (arrivalTimeMeta.present) {
      map['arrival_time_meta'] = Variable<String>(arrivalTimeMeta.value);
    }
    if (checklist.present) {
      map['checklist'] = Variable<String>(checklist.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TripsTableCompanion(')
          ..write('tripId: $tripId, ')
          ..write('userId: $userId, ')
          ..write('cardType: $cardType, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('schemaVersion: $schemaVersion, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('name: $name, ')
          ..write('nameMeta: $nameMeta, ')
          ..write('destination: $destination, ')
          ..write('destinationMeta: $destinationMeta, ')
          ..write('departureTime: $departureTime, ')
          ..write('departureTimeMeta: $departureTimeMeta, ')
          ..write('arrivalTime: $arrivalTime, ')
          ..write('arrivalTimeMeta: $arrivalTimeMeta, ')
          ..write('checklist: $checklist, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $FlightsTableTable extends FlightsTable
    with TableInfo<$FlightsTableTable, FlightEntity> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FlightsTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _tripIdMeta = const VerificationMeta('tripId');
  @override
  late final GeneratedColumn<String> tripId = GeneratedColumn<String>(
    'trip_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  @override
  late final GeneratedColumn<String> userId = GeneratedColumn<String>(
    'user_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _cardTypeMeta = const VerificationMeta(
    'cardType',
  );
  @override
  late final GeneratedColumn<String> cardType = GeneratedColumn<String>(
    'card_type',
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
  static const VerificationMeta _schemaVersionMeta = const VerificationMeta(
    'schemaVersion',
  );
  @override
  late final GeneratedColumn<int> schemaVersion = GeneratedColumn<int>(
    'schema_version',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _isDeletedMeta = const VerificationMeta(
    'isDeleted',
  );
  @override
  late final GeneratedColumn<bool> isDeleted = GeneratedColumn<bool>(
    'is_deleted',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_deleted" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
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
  static const VerificationMeta _directionMeta = const VerificationMeta(
    'direction',
  );
  @override
  late final GeneratedColumn<String> direction = GeneratedColumn<String>(
    'direction',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _airlineMeta = const VerificationMeta(
    'airline',
  );
  @override
  late final GeneratedColumn<String> airline = GeneratedColumn<String>(
    'airline',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _flightNumberMeta = const VerificationMeta(
    'flightNumber',
  );
  @override
  late final GeneratedColumn<String> flightNumber = GeneratedColumn<String>(
    'flight_number',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _confirmationCodeMeta = const VerificationMeta(
    'confirmationCode',
  );
  @override
  late final GeneratedColumn<String> confirmationCode = GeneratedColumn<String>(
    'confirmation_code',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _departureAirportMeta = const VerificationMeta(
    'departureAirport',
  );
  @override
  late final GeneratedColumn<String> departureAirport = GeneratedColumn<String>(
    'departure_airport',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _terminalMeta = const VerificationMeta(
    'terminal',
  );
  @override
  late final GeneratedColumn<String> terminal = GeneratedColumn<String>(
    'terminal',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _gateMeta = const VerificationMeta('gate');
  @override
  late final GeneratedColumn<String> gate = GeneratedColumn<String>(
    'gate',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _scheduledDepartureMeta =
      const VerificationMeta('scheduledDeparture');
  @override
  late final GeneratedColumn<String> scheduledDeparture =
      GeneratedColumn<String>(
        'scheduled_departure',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _arrivalAirportMeta = const VerificationMeta(
    'arrivalAirport',
  );
  @override
  late final GeneratedColumn<String> arrivalAirport = GeneratedColumn<String>(
    'arrival_airport',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _scheduledArrivalMeta = const VerificationMeta(
    'scheduledArrival',
  );
  @override
  late final GeneratedColumn<String> scheduledArrival = GeneratedColumn<String>(
    'scheduled_arrival',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _seatMeta = const VerificationMeta('seat');
  @override
  late final GeneratedColumn<String> seat = GeneratedColumn<String>(
    'seat',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _boardingGroupMeta = const VerificationMeta(
    'boardingGroup',
  );
  @override
  late final GeneratedColumn<String> boardingGroup = GeneratedColumn<String>(
    'boarding_group',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _hasCheckedBagMeta = const VerificationMeta(
    'hasCheckedBag',
  );
  @override
  late final GeneratedColumn<bool> hasCheckedBag = GeneratedColumn<bool>(
    'has_checked_bag',
    aliasedName,
    true,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("has_checked_bag" IN (0, 1))',
    ),
  );
  static const VerificationMeta _passengerNamesMeta = const VerificationMeta(
    'passengerNames',
  );
  @override
  late final GeneratedColumn<String> passengerNames = GeneratedColumn<String>(
    'passenger_names',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    tripId,
    userId,
    cardType,
    createdAt,
    updatedAt,
    schemaVersion,
    isDeleted,
    deletedAt,
    direction,
    airline,
    flightNumber,
    confirmationCode,
    departureAirport,
    terminal,
    gate,
    scheduledDeparture,
    arrivalAirport,
    scheduledArrival,
    seat,
    boardingGroup,
    hasCheckedBag,
    passengerNames,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'flights_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<FlightEntity> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('trip_id')) {
      context.handle(
        _tripIdMeta,
        tripId.isAcceptableOrUnknown(data['trip_id']!, _tripIdMeta),
      );
    } else if (isInserting) {
      context.missing(_tripIdMeta);
    }
    if (data.containsKey('user_id')) {
      context.handle(
        _userIdMeta,
        userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta),
      );
    } else if (isInserting) {
      context.missing(_userIdMeta);
    }
    if (data.containsKey('card_type')) {
      context.handle(
        _cardTypeMeta,
        cardType.isAcceptableOrUnknown(data['card_type']!, _cardTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_cardTypeMeta);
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
    if (data.containsKey('schema_version')) {
      context.handle(
        _schemaVersionMeta,
        schemaVersion.isAcceptableOrUnknown(
          data['schema_version']!,
          _schemaVersionMeta,
        ),
      );
    }
    if (data.containsKey('is_deleted')) {
      context.handle(
        _isDeletedMeta,
        isDeleted.isAcceptableOrUnknown(data['is_deleted']!, _isDeletedMeta),
      );
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    if (data.containsKey('direction')) {
      context.handle(
        _directionMeta,
        direction.isAcceptableOrUnknown(data['direction']!, _directionMeta),
      );
    }
    if (data.containsKey('airline')) {
      context.handle(
        _airlineMeta,
        airline.isAcceptableOrUnknown(data['airline']!, _airlineMeta),
      );
    }
    if (data.containsKey('flight_number')) {
      context.handle(
        _flightNumberMeta,
        flightNumber.isAcceptableOrUnknown(
          data['flight_number']!,
          _flightNumberMeta,
        ),
      );
    }
    if (data.containsKey('confirmation_code')) {
      context.handle(
        _confirmationCodeMeta,
        confirmationCode.isAcceptableOrUnknown(
          data['confirmation_code']!,
          _confirmationCodeMeta,
        ),
      );
    }
    if (data.containsKey('departure_airport')) {
      context.handle(
        _departureAirportMeta,
        departureAirport.isAcceptableOrUnknown(
          data['departure_airport']!,
          _departureAirportMeta,
        ),
      );
    }
    if (data.containsKey('terminal')) {
      context.handle(
        _terminalMeta,
        terminal.isAcceptableOrUnknown(data['terminal']!, _terminalMeta),
      );
    }
    if (data.containsKey('gate')) {
      context.handle(
        _gateMeta,
        gate.isAcceptableOrUnknown(data['gate']!, _gateMeta),
      );
    }
    if (data.containsKey('scheduled_departure')) {
      context.handle(
        _scheduledDepartureMeta,
        scheduledDeparture.isAcceptableOrUnknown(
          data['scheduled_departure']!,
          _scheduledDepartureMeta,
        ),
      );
    }
    if (data.containsKey('arrival_airport')) {
      context.handle(
        _arrivalAirportMeta,
        arrivalAirport.isAcceptableOrUnknown(
          data['arrival_airport']!,
          _arrivalAirportMeta,
        ),
      );
    }
    if (data.containsKey('scheduled_arrival')) {
      context.handle(
        _scheduledArrivalMeta,
        scheduledArrival.isAcceptableOrUnknown(
          data['scheduled_arrival']!,
          _scheduledArrivalMeta,
        ),
      );
    }
    if (data.containsKey('seat')) {
      context.handle(
        _seatMeta,
        seat.isAcceptableOrUnknown(data['seat']!, _seatMeta),
      );
    }
    if (data.containsKey('boarding_group')) {
      context.handle(
        _boardingGroupMeta,
        boardingGroup.isAcceptableOrUnknown(
          data['boarding_group']!,
          _boardingGroupMeta,
        ),
      );
    }
    if (data.containsKey('has_checked_bag')) {
      context.handle(
        _hasCheckedBagMeta,
        hasCheckedBag.isAcceptableOrUnknown(
          data['has_checked_bag']!,
          _hasCheckedBagMeta,
        ),
      );
    }
    if (data.containsKey('passenger_names')) {
      context.handle(
        _passengerNamesMeta,
        passengerNames.isAcceptableOrUnknown(
          data['passenger_names']!,
          _passengerNamesMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  FlightEntity map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FlightEntity(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      tripId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}trip_id'],
      )!,
      userId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}user_id'],
      )!,
      cardType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}card_type'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      schemaVersion: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}schema_version'],
      )!,
      isDeleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_deleted'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}deleted_at'],
      ),
      direction: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}direction'],
      ),
      airline: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}airline'],
      ),
      flightNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}flight_number'],
      ),
      confirmationCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}confirmation_code'],
      ),
      departureAirport: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}departure_airport'],
      ),
      terminal: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}terminal'],
      ),
      gate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}gate'],
      ),
      scheduledDeparture: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}scheduled_departure'],
      ),
      arrivalAirport: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}arrival_airport'],
      ),
      scheduledArrival: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}scheduled_arrival'],
      ),
      seat: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}seat'],
      ),
      boardingGroup: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}boarding_group'],
      ),
      hasCheckedBag: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}has_checked_bag'],
      ),
      passengerNames: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}passenger_names'],
      ),
    );
  }

  @override
  $FlightsTableTable createAlias(String alias) {
    return $FlightsTableTable(attachedDatabase, alias);
  }
}

class FlightEntity extends DataClass implements Insertable<FlightEntity> {
  final String id;
  final String tripId;
  final String userId;
  final String cardType;
  final DateTime createdAt;
  final DateTime updatedAt;
  final int schemaVersion;
  final bool isDeleted;
  final DateTime? deletedAt;
  final String? direction;
  final String? airline;
  final String? flightNumber;
  final String? confirmationCode;
  final String? departureAirport;
  final String? terminal;
  final String? gate;
  final String? scheduledDeparture;
  final String? arrivalAirport;
  final String? scheduledArrival;
  final String? seat;
  final String? boardingGroup;
  final bool? hasCheckedBag;
  final String? passengerNames;
  const FlightEntity({
    required this.id,
    required this.tripId,
    required this.userId,
    required this.cardType,
    required this.createdAt,
    required this.updatedAt,
    required this.schemaVersion,
    required this.isDeleted,
    this.deletedAt,
    this.direction,
    this.airline,
    this.flightNumber,
    this.confirmationCode,
    this.departureAirport,
    this.terminal,
    this.gate,
    this.scheduledDeparture,
    this.arrivalAirport,
    this.scheduledArrival,
    this.seat,
    this.boardingGroup,
    this.hasCheckedBag,
    this.passengerNames,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['trip_id'] = Variable<String>(tripId);
    map['user_id'] = Variable<String>(userId);
    map['card_type'] = Variable<String>(cardType);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    map['schema_version'] = Variable<int>(schemaVersion);
    map['is_deleted'] = Variable<bool>(isDeleted);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    if (!nullToAbsent || direction != null) {
      map['direction'] = Variable<String>(direction);
    }
    if (!nullToAbsent || airline != null) {
      map['airline'] = Variable<String>(airline);
    }
    if (!nullToAbsent || flightNumber != null) {
      map['flight_number'] = Variable<String>(flightNumber);
    }
    if (!nullToAbsent || confirmationCode != null) {
      map['confirmation_code'] = Variable<String>(confirmationCode);
    }
    if (!nullToAbsent || departureAirport != null) {
      map['departure_airport'] = Variable<String>(departureAirport);
    }
    if (!nullToAbsent || terminal != null) {
      map['terminal'] = Variable<String>(terminal);
    }
    if (!nullToAbsent || gate != null) {
      map['gate'] = Variable<String>(gate);
    }
    if (!nullToAbsent || scheduledDeparture != null) {
      map['scheduled_departure'] = Variable<String>(scheduledDeparture);
    }
    if (!nullToAbsent || arrivalAirport != null) {
      map['arrival_airport'] = Variable<String>(arrivalAirport);
    }
    if (!nullToAbsent || scheduledArrival != null) {
      map['scheduled_arrival'] = Variable<String>(scheduledArrival);
    }
    if (!nullToAbsent || seat != null) {
      map['seat'] = Variable<String>(seat);
    }
    if (!nullToAbsent || boardingGroup != null) {
      map['boarding_group'] = Variable<String>(boardingGroup);
    }
    if (!nullToAbsent || hasCheckedBag != null) {
      map['has_checked_bag'] = Variable<bool>(hasCheckedBag);
    }
    if (!nullToAbsent || passengerNames != null) {
      map['passenger_names'] = Variable<String>(passengerNames);
    }
    return map;
  }

  FlightsTableCompanion toCompanion(bool nullToAbsent) {
    return FlightsTableCompanion(
      id: Value(id),
      tripId: Value(tripId),
      userId: Value(userId),
      cardType: Value(cardType),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      schemaVersion: Value(schemaVersion),
      isDeleted: Value(isDeleted),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      direction: direction == null && nullToAbsent
          ? const Value.absent()
          : Value(direction),
      airline: airline == null && nullToAbsent
          ? const Value.absent()
          : Value(airline),
      flightNumber: flightNumber == null && nullToAbsent
          ? const Value.absent()
          : Value(flightNumber),
      confirmationCode: confirmationCode == null && nullToAbsent
          ? const Value.absent()
          : Value(confirmationCode),
      departureAirport: departureAirport == null && nullToAbsent
          ? const Value.absent()
          : Value(departureAirport),
      terminal: terminal == null && nullToAbsent
          ? const Value.absent()
          : Value(terminal),
      gate: gate == null && nullToAbsent ? const Value.absent() : Value(gate),
      scheduledDeparture: scheduledDeparture == null && nullToAbsent
          ? const Value.absent()
          : Value(scheduledDeparture),
      arrivalAirport: arrivalAirport == null && nullToAbsent
          ? const Value.absent()
          : Value(arrivalAirport),
      scheduledArrival: scheduledArrival == null && nullToAbsent
          ? const Value.absent()
          : Value(scheduledArrival),
      seat: seat == null && nullToAbsent ? const Value.absent() : Value(seat),
      boardingGroup: boardingGroup == null && nullToAbsent
          ? const Value.absent()
          : Value(boardingGroup),
      hasCheckedBag: hasCheckedBag == null && nullToAbsent
          ? const Value.absent()
          : Value(hasCheckedBag),
      passengerNames: passengerNames == null && nullToAbsent
          ? const Value.absent()
          : Value(passengerNames),
    );
  }

  factory FlightEntity.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return FlightEntity(
      id: serializer.fromJson<String>(json['id']),
      tripId: serializer.fromJson<String>(json['tripId']),
      userId: serializer.fromJson<String>(json['userId']),
      cardType: serializer.fromJson<String>(json['cardType']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      schemaVersion: serializer.fromJson<int>(json['schemaVersion']),
      isDeleted: serializer.fromJson<bool>(json['isDeleted']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
      direction: serializer.fromJson<String?>(json['direction']),
      airline: serializer.fromJson<String?>(json['airline']),
      flightNumber: serializer.fromJson<String?>(json['flightNumber']),
      confirmationCode: serializer.fromJson<String?>(json['confirmationCode']),
      departureAirport: serializer.fromJson<String?>(json['departureAirport']),
      terminal: serializer.fromJson<String?>(json['terminal']),
      gate: serializer.fromJson<String?>(json['gate']),
      scheduledDeparture: serializer.fromJson<String?>(
        json['scheduledDeparture'],
      ),
      arrivalAirport: serializer.fromJson<String?>(json['arrivalAirport']),
      scheduledArrival: serializer.fromJson<String?>(json['scheduledArrival']),
      seat: serializer.fromJson<String?>(json['seat']),
      boardingGroup: serializer.fromJson<String?>(json['boardingGroup']),
      hasCheckedBag: serializer.fromJson<bool?>(json['hasCheckedBag']),
      passengerNames: serializer.fromJson<String?>(json['passengerNames']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'tripId': serializer.toJson<String>(tripId),
      'userId': serializer.toJson<String>(userId),
      'cardType': serializer.toJson<String>(cardType),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'schemaVersion': serializer.toJson<int>(schemaVersion),
      'isDeleted': serializer.toJson<bool>(isDeleted),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
      'direction': serializer.toJson<String?>(direction),
      'airline': serializer.toJson<String?>(airline),
      'flightNumber': serializer.toJson<String?>(flightNumber),
      'confirmationCode': serializer.toJson<String?>(confirmationCode),
      'departureAirport': serializer.toJson<String?>(departureAirport),
      'terminal': serializer.toJson<String?>(terminal),
      'gate': serializer.toJson<String?>(gate),
      'scheduledDeparture': serializer.toJson<String?>(scheduledDeparture),
      'arrivalAirport': serializer.toJson<String?>(arrivalAirport),
      'scheduledArrival': serializer.toJson<String?>(scheduledArrival),
      'seat': serializer.toJson<String?>(seat),
      'boardingGroup': serializer.toJson<String?>(boardingGroup),
      'hasCheckedBag': serializer.toJson<bool?>(hasCheckedBag),
      'passengerNames': serializer.toJson<String?>(passengerNames),
    };
  }

  FlightEntity copyWith({
    String? id,
    String? tripId,
    String? userId,
    String? cardType,
    DateTime? createdAt,
    DateTime? updatedAt,
    int? schemaVersion,
    bool? isDeleted,
    Value<DateTime?> deletedAt = const Value.absent(),
    Value<String?> direction = const Value.absent(),
    Value<String?> airline = const Value.absent(),
    Value<String?> flightNumber = const Value.absent(),
    Value<String?> confirmationCode = const Value.absent(),
    Value<String?> departureAirport = const Value.absent(),
    Value<String?> terminal = const Value.absent(),
    Value<String?> gate = const Value.absent(),
    Value<String?> scheduledDeparture = const Value.absent(),
    Value<String?> arrivalAirport = const Value.absent(),
    Value<String?> scheduledArrival = const Value.absent(),
    Value<String?> seat = const Value.absent(),
    Value<String?> boardingGroup = const Value.absent(),
    Value<bool?> hasCheckedBag = const Value.absent(),
    Value<String?> passengerNames = const Value.absent(),
  }) => FlightEntity(
    id: id ?? this.id,
    tripId: tripId ?? this.tripId,
    userId: userId ?? this.userId,
    cardType: cardType ?? this.cardType,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    schemaVersion: schemaVersion ?? this.schemaVersion,
    isDeleted: isDeleted ?? this.isDeleted,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
    direction: direction.present ? direction.value : this.direction,
    airline: airline.present ? airline.value : this.airline,
    flightNumber: flightNumber.present ? flightNumber.value : this.flightNumber,
    confirmationCode: confirmationCode.present
        ? confirmationCode.value
        : this.confirmationCode,
    departureAirport: departureAirport.present
        ? departureAirport.value
        : this.departureAirport,
    terminal: terminal.present ? terminal.value : this.terminal,
    gate: gate.present ? gate.value : this.gate,
    scheduledDeparture: scheduledDeparture.present
        ? scheduledDeparture.value
        : this.scheduledDeparture,
    arrivalAirport: arrivalAirport.present
        ? arrivalAirport.value
        : this.arrivalAirport,
    scheduledArrival: scheduledArrival.present
        ? scheduledArrival.value
        : this.scheduledArrival,
    seat: seat.present ? seat.value : this.seat,
    boardingGroup: boardingGroup.present
        ? boardingGroup.value
        : this.boardingGroup,
    hasCheckedBag: hasCheckedBag.present
        ? hasCheckedBag.value
        : this.hasCheckedBag,
    passengerNames: passengerNames.present
        ? passengerNames.value
        : this.passengerNames,
  );
  FlightEntity copyWithCompanion(FlightsTableCompanion data) {
    return FlightEntity(
      id: data.id.present ? data.id.value : this.id,
      tripId: data.tripId.present ? data.tripId.value : this.tripId,
      userId: data.userId.present ? data.userId.value : this.userId,
      cardType: data.cardType.present ? data.cardType.value : this.cardType,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      schemaVersion: data.schemaVersion.present
          ? data.schemaVersion.value
          : this.schemaVersion,
      isDeleted: data.isDeleted.present ? data.isDeleted.value : this.isDeleted,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      direction: data.direction.present ? data.direction.value : this.direction,
      airline: data.airline.present ? data.airline.value : this.airline,
      flightNumber: data.flightNumber.present
          ? data.flightNumber.value
          : this.flightNumber,
      confirmationCode: data.confirmationCode.present
          ? data.confirmationCode.value
          : this.confirmationCode,
      departureAirport: data.departureAirport.present
          ? data.departureAirport.value
          : this.departureAirport,
      terminal: data.terminal.present ? data.terminal.value : this.terminal,
      gate: data.gate.present ? data.gate.value : this.gate,
      scheduledDeparture: data.scheduledDeparture.present
          ? data.scheduledDeparture.value
          : this.scheduledDeparture,
      arrivalAirport: data.arrivalAirport.present
          ? data.arrivalAirport.value
          : this.arrivalAirport,
      scheduledArrival: data.scheduledArrival.present
          ? data.scheduledArrival.value
          : this.scheduledArrival,
      seat: data.seat.present ? data.seat.value : this.seat,
      boardingGroup: data.boardingGroup.present
          ? data.boardingGroup.value
          : this.boardingGroup,
      hasCheckedBag: data.hasCheckedBag.present
          ? data.hasCheckedBag.value
          : this.hasCheckedBag,
      passengerNames: data.passengerNames.present
          ? data.passengerNames.value
          : this.passengerNames,
    );
  }

  @override
  String toString() {
    return (StringBuffer('FlightEntity(')
          ..write('id: $id, ')
          ..write('tripId: $tripId, ')
          ..write('userId: $userId, ')
          ..write('cardType: $cardType, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('schemaVersion: $schemaVersion, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('direction: $direction, ')
          ..write('airline: $airline, ')
          ..write('flightNumber: $flightNumber, ')
          ..write('confirmationCode: $confirmationCode, ')
          ..write('departureAirport: $departureAirport, ')
          ..write('terminal: $terminal, ')
          ..write('gate: $gate, ')
          ..write('scheduledDeparture: $scheduledDeparture, ')
          ..write('arrivalAirport: $arrivalAirport, ')
          ..write('scheduledArrival: $scheduledArrival, ')
          ..write('seat: $seat, ')
          ..write('boardingGroup: $boardingGroup, ')
          ..write('hasCheckedBag: $hasCheckedBag, ')
          ..write('passengerNames: $passengerNames')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hashAll([
    id,
    tripId,
    userId,
    cardType,
    createdAt,
    updatedAt,
    schemaVersion,
    isDeleted,
    deletedAt,
    direction,
    airline,
    flightNumber,
    confirmationCode,
    departureAirport,
    terminal,
    gate,
    scheduledDeparture,
    arrivalAirport,
    scheduledArrival,
    seat,
    boardingGroup,
    hasCheckedBag,
    passengerNames,
  ]);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FlightEntity &&
          other.id == this.id &&
          other.tripId == this.tripId &&
          other.userId == this.userId &&
          other.cardType == this.cardType &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.schemaVersion == this.schemaVersion &&
          other.isDeleted == this.isDeleted &&
          other.deletedAt == this.deletedAt &&
          other.direction == this.direction &&
          other.airline == this.airline &&
          other.flightNumber == this.flightNumber &&
          other.confirmationCode == this.confirmationCode &&
          other.departureAirport == this.departureAirport &&
          other.terminal == this.terminal &&
          other.gate == this.gate &&
          other.scheduledDeparture == this.scheduledDeparture &&
          other.arrivalAirport == this.arrivalAirport &&
          other.scheduledArrival == this.scheduledArrival &&
          other.seat == this.seat &&
          other.boardingGroup == this.boardingGroup &&
          other.hasCheckedBag == this.hasCheckedBag &&
          other.passengerNames == this.passengerNames);
}

class FlightsTableCompanion extends UpdateCompanion<FlightEntity> {
  final Value<String> id;
  final Value<String> tripId;
  final Value<String> userId;
  final Value<String> cardType;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<int> schemaVersion;
  final Value<bool> isDeleted;
  final Value<DateTime?> deletedAt;
  final Value<String?> direction;
  final Value<String?> airline;
  final Value<String?> flightNumber;
  final Value<String?> confirmationCode;
  final Value<String?> departureAirport;
  final Value<String?> terminal;
  final Value<String?> gate;
  final Value<String?> scheduledDeparture;
  final Value<String?> arrivalAirport;
  final Value<String?> scheduledArrival;
  final Value<String?> seat;
  final Value<String?> boardingGroup;
  final Value<bool?> hasCheckedBag;
  final Value<String?> passengerNames;
  final Value<int> rowid;
  const FlightsTableCompanion({
    this.id = const Value.absent(),
    this.tripId = const Value.absent(),
    this.userId = const Value.absent(),
    this.cardType = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.schemaVersion = const Value.absent(),
    this.isDeleted = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.direction = const Value.absent(),
    this.airline = const Value.absent(),
    this.flightNumber = const Value.absent(),
    this.confirmationCode = const Value.absent(),
    this.departureAirport = const Value.absent(),
    this.terminal = const Value.absent(),
    this.gate = const Value.absent(),
    this.scheduledDeparture = const Value.absent(),
    this.arrivalAirport = const Value.absent(),
    this.scheduledArrival = const Value.absent(),
    this.seat = const Value.absent(),
    this.boardingGroup = const Value.absent(),
    this.hasCheckedBag = const Value.absent(),
    this.passengerNames = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  FlightsTableCompanion.insert({
    required String id,
    required String tripId,
    required String userId,
    required String cardType,
    required DateTime createdAt,
    required DateTime updatedAt,
    this.schemaVersion = const Value.absent(),
    this.isDeleted = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.direction = const Value.absent(),
    this.airline = const Value.absent(),
    this.flightNumber = const Value.absent(),
    this.confirmationCode = const Value.absent(),
    this.departureAirport = const Value.absent(),
    this.terminal = const Value.absent(),
    this.gate = const Value.absent(),
    this.scheduledDeparture = const Value.absent(),
    this.arrivalAirport = const Value.absent(),
    this.scheduledArrival = const Value.absent(),
    this.seat = const Value.absent(),
    this.boardingGroup = const Value.absent(),
    this.hasCheckedBag = const Value.absent(),
    this.passengerNames = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       tripId = Value(tripId),
       userId = Value(userId),
       cardType = Value(cardType),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<FlightEntity> custom({
    Expression<String>? id,
    Expression<String>? tripId,
    Expression<String>? userId,
    Expression<String>? cardType,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? schemaVersion,
    Expression<bool>? isDeleted,
    Expression<DateTime>? deletedAt,
    Expression<String>? direction,
    Expression<String>? airline,
    Expression<String>? flightNumber,
    Expression<String>? confirmationCode,
    Expression<String>? departureAirport,
    Expression<String>? terminal,
    Expression<String>? gate,
    Expression<String>? scheduledDeparture,
    Expression<String>? arrivalAirport,
    Expression<String>? scheduledArrival,
    Expression<String>? seat,
    Expression<String>? boardingGroup,
    Expression<bool>? hasCheckedBag,
    Expression<String>? passengerNames,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (tripId != null) 'trip_id': tripId,
      if (userId != null) 'user_id': userId,
      if (cardType != null) 'card_type': cardType,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (schemaVersion != null) 'schema_version': schemaVersion,
      if (isDeleted != null) 'is_deleted': isDeleted,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (direction != null) 'direction': direction,
      if (airline != null) 'airline': airline,
      if (flightNumber != null) 'flight_number': flightNumber,
      if (confirmationCode != null) 'confirmation_code': confirmationCode,
      if (departureAirport != null) 'departure_airport': departureAirport,
      if (terminal != null) 'terminal': terminal,
      if (gate != null) 'gate': gate,
      if (scheduledDeparture != null) 'scheduled_departure': scheduledDeparture,
      if (arrivalAirport != null) 'arrival_airport': arrivalAirport,
      if (scheduledArrival != null) 'scheduled_arrival': scheduledArrival,
      if (seat != null) 'seat': seat,
      if (boardingGroup != null) 'boarding_group': boardingGroup,
      if (hasCheckedBag != null) 'has_checked_bag': hasCheckedBag,
      if (passengerNames != null) 'passenger_names': passengerNames,
      if (rowid != null) 'rowid': rowid,
    });
  }

  FlightsTableCompanion copyWith({
    Value<String>? id,
    Value<String>? tripId,
    Value<String>? userId,
    Value<String>? cardType,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<int>? schemaVersion,
    Value<bool>? isDeleted,
    Value<DateTime?>? deletedAt,
    Value<String?>? direction,
    Value<String?>? airline,
    Value<String?>? flightNumber,
    Value<String?>? confirmationCode,
    Value<String?>? departureAirport,
    Value<String?>? terminal,
    Value<String?>? gate,
    Value<String?>? scheduledDeparture,
    Value<String?>? arrivalAirport,
    Value<String?>? scheduledArrival,
    Value<String?>? seat,
    Value<String?>? boardingGroup,
    Value<bool?>? hasCheckedBag,
    Value<String?>? passengerNames,
    Value<int>? rowid,
  }) {
    return FlightsTableCompanion(
      id: id ?? this.id,
      tripId: tripId ?? this.tripId,
      userId: userId ?? this.userId,
      cardType: cardType ?? this.cardType,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      schemaVersion: schemaVersion ?? this.schemaVersion,
      isDeleted: isDeleted ?? this.isDeleted,
      deletedAt: deletedAt ?? this.deletedAt,
      direction: direction ?? this.direction,
      airline: airline ?? this.airline,
      flightNumber: flightNumber ?? this.flightNumber,
      confirmationCode: confirmationCode ?? this.confirmationCode,
      departureAirport: departureAirport ?? this.departureAirport,
      terminal: terminal ?? this.terminal,
      gate: gate ?? this.gate,
      scheduledDeparture: scheduledDeparture ?? this.scheduledDeparture,
      arrivalAirport: arrivalAirport ?? this.arrivalAirport,
      scheduledArrival: scheduledArrival ?? this.scheduledArrival,
      seat: seat ?? this.seat,
      boardingGroup: boardingGroup ?? this.boardingGroup,
      hasCheckedBag: hasCheckedBag ?? this.hasCheckedBag,
      passengerNames: passengerNames ?? this.passengerNames,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (tripId.present) {
      map['trip_id'] = Variable<String>(tripId.value);
    }
    if (userId.present) {
      map['user_id'] = Variable<String>(userId.value);
    }
    if (cardType.present) {
      map['card_type'] = Variable<String>(cardType.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (schemaVersion.present) {
      map['schema_version'] = Variable<int>(schemaVersion.value);
    }
    if (isDeleted.present) {
      map['is_deleted'] = Variable<bool>(isDeleted.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (direction.present) {
      map['direction'] = Variable<String>(direction.value);
    }
    if (airline.present) {
      map['airline'] = Variable<String>(airline.value);
    }
    if (flightNumber.present) {
      map['flight_number'] = Variable<String>(flightNumber.value);
    }
    if (confirmationCode.present) {
      map['confirmation_code'] = Variable<String>(confirmationCode.value);
    }
    if (departureAirport.present) {
      map['departure_airport'] = Variable<String>(departureAirport.value);
    }
    if (terminal.present) {
      map['terminal'] = Variable<String>(terminal.value);
    }
    if (gate.present) {
      map['gate'] = Variable<String>(gate.value);
    }
    if (scheduledDeparture.present) {
      map['scheduled_departure'] = Variable<String>(scheduledDeparture.value);
    }
    if (arrivalAirport.present) {
      map['arrival_airport'] = Variable<String>(arrivalAirport.value);
    }
    if (scheduledArrival.present) {
      map['scheduled_arrival'] = Variable<String>(scheduledArrival.value);
    }
    if (seat.present) {
      map['seat'] = Variable<String>(seat.value);
    }
    if (boardingGroup.present) {
      map['boarding_group'] = Variable<String>(boardingGroup.value);
    }
    if (hasCheckedBag.present) {
      map['has_checked_bag'] = Variable<bool>(hasCheckedBag.value);
    }
    if (passengerNames.present) {
      map['passenger_names'] = Variable<String>(passengerNames.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FlightsTableCompanion(')
          ..write('id: $id, ')
          ..write('tripId: $tripId, ')
          ..write('userId: $userId, ')
          ..write('cardType: $cardType, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('schemaVersion: $schemaVersion, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('direction: $direction, ')
          ..write('airline: $airline, ')
          ..write('flightNumber: $flightNumber, ')
          ..write('confirmationCode: $confirmationCode, ')
          ..write('departureAirport: $departureAirport, ')
          ..write('terminal: $terminal, ')
          ..write('gate: $gate, ')
          ..write('scheduledDeparture: $scheduledDeparture, ')
          ..write('arrivalAirport: $arrivalAirport, ')
          ..write('scheduledArrival: $scheduledArrival, ')
          ..write('seat: $seat, ')
          ..write('boardingGroup: $boardingGroup, ')
          ..write('hasCheckedBag: $hasCheckedBag, ')
          ..write('passengerNames: $passengerNames, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ParkingTableTable extends ParkingTable
    with TableInfo<$ParkingTableTable, ParkingEntity> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ParkingTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _tripIdMeta = const VerificationMeta('tripId');
  @override
  late final GeneratedColumn<String> tripId = GeneratedColumn<String>(
    'trip_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  @override
  late final GeneratedColumn<String> userId = GeneratedColumn<String>(
    'user_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _cardTypeMeta = const VerificationMeta(
    'cardType',
  );
  @override
  late final GeneratedColumn<String> cardType = GeneratedColumn<String>(
    'card_type',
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
  static const VerificationMeta _schemaVersionMeta = const VerificationMeta(
    'schemaVersion',
  );
  @override
  late final GeneratedColumn<int> schemaVersion = GeneratedColumn<int>(
    'schema_version',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _isDeletedMeta = const VerificationMeta(
    'isDeleted',
  );
  @override
  late final GeneratedColumn<bool> isDeleted = GeneratedColumn<bool>(
    'is_deleted',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_deleted" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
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
  static const VerificationMeta _lotNameMeta = const VerificationMeta(
    'lotName',
  );
  @override
  late final GeneratedColumn<String> lotName = GeneratedColumn<String>(
    'lot_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _addressMeta = const VerificationMeta(
    'address',
  );
  @override
  late final GeneratedColumn<String> address = GeneratedColumn<String>(
    'address',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _spotNumberMeta = const VerificationMeta(
    'spotNumber',
  );
  @override
  late final GeneratedColumn<String> spotNumber = GeneratedColumn<String>(
    'spot_number',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _landmarkMeta = const VerificationMeta(
    'landmark',
  );
  @override
  late final GeneratedColumn<String> landmark = GeneratedColumn<String>(
    'landmark',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _entryTimeMeta = const VerificationMeta(
    'entryTime',
  );
  @override
  late final GeneratedColumn<String> entryTime = GeneratedColumn<String>(
    'entry_time',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _exitTimeMeta = const VerificationMeta(
    'exitTime',
  );
  @override
  late final GeneratedColumn<String> exitTime = GeneratedColumn<String>(
    'exit_time',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _dailyRateMeta = const VerificationMeta(
    'dailyRate',
  );
  @override
  late final GeneratedColumn<double> dailyRate = GeneratedColumn<double>(
    'daily_rate',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _hasShuttleMeta = const VerificationMeta(
    'hasShuttle',
  );
  @override
  late final GeneratedColumn<bool> hasShuttle = GeneratedColumn<bool>(
    'has_shuttle',
    aliasedName,
    true,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("has_shuttle" IN (0, 1))',
    ),
  );
  static const VerificationMeta _shuttleFrequencyMeta = const VerificationMeta(
    'shuttleFrequency',
  );
  @override
  late final GeneratedColumn<String> shuttleFrequency = GeneratedColumn<String>(
    'shuttle_frequency',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _needsPhoneReservationMeta =
      const VerificationMeta('needsPhoneReservation');
  @override
  late final GeneratedColumn<bool> needsPhoneReservation =
      GeneratedColumn<bool>(
        'needs_phone_reservation',
        aliasedName,
        true,
        type: DriftSqlType.bool,
        requiredDuringInsert: false,
        defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("needs_phone_reservation" IN (0, 1))',
        ),
      );
  static const VerificationMeta _shuttlePhoneMeta = const VerificationMeta(
    'shuttlePhone',
  );
  @override
  late final GeneratedColumn<String> shuttlePhone = GeneratedColumn<String>(
    'shuttle_phone',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    tripId,
    userId,
    cardType,
    createdAt,
    updatedAt,
    schemaVersion,
    isDeleted,
    deletedAt,
    lotName,
    address,
    spotNumber,
    landmark,
    entryTime,
    exitTime,
    dailyRate,
    hasShuttle,
    shuttleFrequency,
    needsPhoneReservation,
    shuttlePhone,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'parking_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<ParkingEntity> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('trip_id')) {
      context.handle(
        _tripIdMeta,
        tripId.isAcceptableOrUnknown(data['trip_id']!, _tripIdMeta),
      );
    } else if (isInserting) {
      context.missing(_tripIdMeta);
    }
    if (data.containsKey('user_id')) {
      context.handle(
        _userIdMeta,
        userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta),
      );
    } else if (isInserting) {
      context.missing(_userIdMeta);
    }
    if (data.containsKey('card_type')) {
      context.handle(
        _cardTypeMeta,
        cardType.isAcceptableOrUnknown(data['card_type']!, _cardTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_cardTypeMeta);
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
    if (data.containsKey('schema_version')) {
      context.handle(
        _schemaVersionMeta,
        schemaVersion.isAcceptableOrUnknown(
          data['schema_version']!,
          _schemaVersionMeta,
        ),
      );
    }
    if (data.containsKey('is_deleted')) {
      context.handle(
        _isDeletedMeta,
        isDeleted.isAcceptableOrUnknown(data['is_deleted']!, _isDeletedMeta),
      );
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    if (data.containsKey('lot_name')) {
      context.handle(
        _lotNameMeta,
        lotName.isAcceptableOrUnknown(data['lot_name']!, _lotNameMeta),
      );
    }
    if (data.containsKey('address')) {
      context.handle(
        _addressMeta,
        address.isAcceptableOrUnknown(data['address']!, _addressMeta),
      );
    }
    if (data.containsKey('spot_number')) {
      context.handle(
        _spotNumberMeta,
        spotNumber.isAcceptableOrUnknown(data['spot_number']!, _spotNumberMeta),
      );
    }
    if (data.containsKey('landmark')) {
      context.handle(
        _landmarkMeta,
        landmark.isAcceptableOrUnknown(data['landmark']!, _landmarkMeta),
      );
    }
    if (data.containsKey('entry_time')) {
      context.handle(
        _entryTimeMeta,
        entryTime.isAcceptableOrUnknown(data['entry_time']!, _entryTimeMeta),
      );
    }
    if (data.containsKey('exit_time')) {
      context.handle(
        _exitTimeMeta,
        exitTime.isAcceptableOrUnknown(data['exit_time']!, _exitTimeMeta),
      );
    }
    if (data.containsKey('daily_rate')) {
      context.handle(
        _dailyRateMeta,
        dailyRate.isAcceptableOrUnknown(data['daily_rate']!, _dailyRateMeta),
      );
    }
    if (data.containsKey('has_shuttle')) {
      context.handle(
        _hasShuttleMeta,
        hasShuttle.isAcceptableOrUnknown(data['has_shuttle']!, _hasShuttleMeta),
      );
    }
    if (data.containsKey('shuttle_frequency')) {
      context.handle(
        _shuttleFrequencyMeta,
        shuttleFrequency.isAcceptableOrUnknown(
          data['shuttle_frequency']!,
          _shuttleFrequencyMeta,
        ),
      );
    }
    if (data.containsKey('needs_phone_reservation')) {
      context.handle(
        _needsPhoneReservationMeta,
        needsPhoneReservation.isAcceptableOrUnknown(
          data['needs_phone_reservation']!,
          _needsPhoneReservationMeta,
        ),
      );
    }
    if (data.containsKey('shuttle_phone')) {
      context.handle(
        _shuttlePhoneMeta,
        shuttlePhone.isAcceptableOrUnknown(
          data['shuttle_phone']!,
          _shuttlePhoneMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ParkingEntity map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ParkingEntity(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      tripId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}trip_id'],
      )!,
      userId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}user_id'],
      )!,
      cardType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}card_type'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      schemaVersion: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}schema_version'],
      )!,
      isDeleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_deleted'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}deleted_at'],
      ),
      lotName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}lot_name'],
      ),
      address: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}address'],
      ),
      spotNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}spot_number'],
      ),
      landmark: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}landmark'],
      ),
      entryTime: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}entry_time'],
      ),
      exitTime: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}exit_time'],
      ),
      dailyRate: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}daily_rate'],
      ),
      hasShuttle: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}has_shuttle'],
      ),
      shuttleFrequency: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}shuttle_frequency'],
      ),
      needsPhoneReservation: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}needs_phone_reservation'],
      ),
      shuttlePhone: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}shuttle_phone'],
      ),
    );
  }

  @override
  $ParkingTableTable createAlias(String alias) {
    return $ParkingTableTable(attachedDatabase, alias);
  }
}

class ParkingEntity extends DataClass implements Insertable<ParkingEntity> {
  final String id;
  final String tripId;
  final String userId;
  final String cardType;
  final DateTime createdAt;
  final DateTime updatedAt;
  final int schemaVersion;
  final bool isDeleted;
  final DateTime? deletedAt;
  final String? lotName;
  final String? address;
  final String? spotNumber;
  final String? landmark;
  final String? entryTime;
  final String? exitTime;
  final double? dailyRate;
  final bool? hasShuttle;
  final String? shuttleFrequency;
  final bool? needsPhoneReservation;
  final String? shuttlePhone;
  const ParkingEntity({
    required this.id,
    required this.tripId,
    required this.userId,
    required this.cardType,
    required this.createdAt,
    required this.updatedAt,
    required this.schemaVersion,
    required this.isDeleted,
    this.deletedAt,
    this.lotName,
    this.address,
    this.spotNumber,
    this.landmark,
    this.entryTime,
    this.exitTime,
    this.dailyRate,
    this.hasShuttle,
    this.shuttleFrequency,
    this.needsPhoneReservation,
    this.shuttlePhone,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['trip_id'] = Variable<String>(tripId);
    map['user_id'] = Variable<String>(userId);
    map['card_type'] = Variable<String>(cardType);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    map['schema_version'] = Variable<int>(schemaVersion);
    map['is_deleted'] = Variable<bool>(isDeleted);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    if (!nullToAbsent || lotName != null) {
      map['lot_name'] = Variable<String>(lotName);
    }
    if (!nullToAbsent || address != null) {
      map['address'] = Variable<String>(address);
    }
    if (!nullToAbsent || spotNumber != null) {
      map['spot_number'] = Variable<String>(spotNumber);
    }
    if (!nullToAbsent || landmark != null) {
      map['landmark'] = Variable<String>(landmark);
    }
    if (!nullToAbsent || entryTime != null) {
      map['entry_time'] = Variable<String>(entryTime);
    }
    if (!nullToAbsent || exitTime != null) {
      map['exit_time'] = Variable<String>(exitTime);
    }
    if (!nullToAbsent || dailyRate != null) {
      map['daily_rate'] = Variable<double>(dailyRate);
    }
    if (!nullToAbsent || hasShuttle != null) {
      map['has_shuttle'] = Variable<bool>(hasShuttle);
    }
    if (!nullToAbsent || shuttleFrequency != null) {
      map['shuttle_frequency'] = Variable<String>(shuttleFrequency);
    }
    if (!nullToAbsent || needsPhoneReservation != null) {
      map['needs_phone_reservation'] = Variable<bool>(needsPhoneReservation);
    }
    if (!nullToAbsent || shuttlePhone != null) {
      map['shuttle_phone'] = Variable<String>(shuttlePhone);
    }
    return map;
  }

  ParkingTableCompanion toCompanion(bool nullToAbsent) {
    return ParkingTableCompanion(
      id: Value(id),
      tripId: Value(tripId),
      userId: Value(userId),
      cardType: Value(cardType),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      schemaVersion: Value(schemaVersion),
      isDeleted: Value(isDeleted),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      lotName: lotName == null && nullToAbsent
          ? const Value.absent()
          : Value(lotName),
      address: address == null && nullToAbsent
          ? const Value.absent()
          : Value(address),
      spotNumber: spotNumber == null && nullToAbsent
          ? const Value.absent()
          : Value(spotNumber),
      landmark: landmark == null && nullToAbsent
          ? const Value.absent()
          : Value(landmark),
      entryTime: entryTime == null && nullToAbsent
          ? const Value.absent()
          : Value(entryTime),
      exitTime: exitTime == null && nullToAbsent
          ? const Value.absent()
          : Value(exitTime),
      dailyRate: dailyRate == null && nullToAbsent
          ? const Value.absent()
          : Value(dailyRate),
      hasShuttle: hasShuttle == null && nullToAbsent
          ? const Value.absent()
          : Value(hasShuttle),
      shuttleFrequency: shuttleFrequency == null && nullToAbsent
          ? const Value.absent()
          : Value(shuttleFrequency),
      needsPhoneReservation: needsPhoneReservation == null && nullToAbsent
          ? const Value.absent()
          : Value(needsPhoneReservation),
      shuttlePhone: shuttlePhone == null && nullToAbsent
          ? const Value.absent()
          : Value(shuttlePhone),
    );
  }

  factory ParkingEntity.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ParkingEntity(
      id: serializer.fromJson<String>(json['id']),
      tripId: serializer.fromJson<String>(json['tripId']),
      userId: serializer.fromJson<String>(json['userId']),
      cardType: serializer.fromJson<String>(json['cardType']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      schemaVersion: serializer.fromJson<int>(json['schemaVersion']),
      isDeleted: serializer.fromJson<bool>(json['isDeleted']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
      lotName: serializer.fromJson<String?>(json['lotName']),
      address: serializer.fromJson<String?>(json['address']),
      spotNumber: serializer.fromJson<String?>(json['spotNumber']),
      landmark: serializer.fromJson<String?>(json['landmark']),
      entryTime: serializer.fromJson<String?>(json['entryTime']),
      exitTime: serializer.fromJson<String?>(json['exitTime']),
      dailyRate: serializer.fromJson<double?>(json['dailyRate']),
      hasShuttle: serializer.fromJson<bool?>(json['hasShuttle']),
      shuttleFrequency: serializer.fromJson<String?>(json['shuttleFrequency']),
      needsPhoneReservation: serializer.fromJson<bool?>(
        json['needsPhoneReservation'],
      ),
      shuttlePhone: serializer.fromJson<String?>(json['shuttlePhone']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'tripId': serializer.toJson<String>(tripId),
      'userId': serializer.toJson<String>(userId),
      'cardType': serializer.toJson<String>(cardType),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'schemaVersion': serializer.toJson<int>(schemaVersion),
      'isDeleted': serializer.toJson<bool>(isDeleted),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
      'lotName': serializer.toJson<String?>(lotName),
      'address': serializer.toJson<String?>(address),
      'spotNumber': serializer.toJson<String?>(spotNumber),
      'landmark': serializer.toJson<String?>(landmark),
      'entryTime': serializer.toJson<String?>(entryTime),
      'exitTime': serializer.toJson<String?>(exitTime),
      'dailyRate': serializer.toJson<double?>(dailyRate),
      'hasShuttle': serializer.toJson<bool?>(hasShuttle),
      'shuttleFrequency': serializer.toJson<String?>(shuttleFrequency),
      'needsPhoneReservation': serializer.toJson<bool?>(needsPhoneReservation),
      'shuttlePhone': serializer.toJson<String?>(shuttlePhone),
    };
  }

  ParkingEntity copyWith({
    String? id,
    String? tripId,
    String? userId,
    String? cardType,
    DateTime? createdAt,
    DateTime? updatedAt,
    int? schemaVersion,
    bool? isDeleted,
    Value<DateTime?> deletedAt = const Value.absent(),
    Value<String?> lotName = const Value.absent(),
    Value<String?> address = const Value.absent(),
    Value<String?> spotNumber = const Value.absent(),
    Value<String?> landmark = const Value.absent(),
    Value<String?> entryTime = const Value.absent(),
    Value<String?> exitTime = const Value.absent(),
    Value<double?> dailyRate = const Value.absent(),
    Value<bool?> hasShuttle = const Value.absent(),
    Value<String?> shuttleFrequency = const Value.absent(),
    Value<bool?> needsPhoneReservation = const Value.absent(),
    Value<String?> shuttlePhone = const Value.absent(),
  }) => ParkingEntity(
    id: id ?? this.id,
    tripId: tripId ?? this.tripId,
    userId: userId ?? this.userId,
    cardType: cardType ?? this.cardType,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    schemaVersion: schemaVersion ?? this.schemaVersion,
    isDeleted: isDeleted ?? this.isDeleted,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
    lotName: lotName.present ? lotName.value : this.lotName,
    address: address.present ? address.value : this.address,
    spotNumber: spotNumber.present ? spotNumber.value : this.spotNumber,
    landmark: landmark.present ? landmark.value : this.landmark,
    entryTime: entryTime.present ? entryTime.value : this.entryTime,
    exitTime: exitTime.present ? exitTime.value : this.exitTime,
    dailyRate: dailyRate.present ? dailyRate.value : this.dailyRate,
    hasShuttle: hasShuttle.present ? hasShuttle.value : this.hasShuttle,
    shuttleFrequency: shuttleFrequency.present
        ? shuttleFrequency.value
        : this.shuttleFrequency,
    needsPhoneReservation: needsPhoneReservation.present
        ? needsPhoneReservation.value
        : this.needsPhoneReservation,
    shuttlePhone: shuttlePhone.present ? shuttlePhone.value : this.shuttlePhone,
  );
  ParkingEntity copyWithCompanion(ParkingTableCompanion data) {
    return ParkingEntity(
      id: data.id.present ? data.id.value : this.id,
      tripId: data.tripId.present ? data.tripId.value : this.tripId,
      userId: data.userId.present ? data.userId.value : this.userId,
      cardType: data.cardType.present ? data.cardType.value : this.cardType,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      schemaVersion: data.schemaVersion.present
          ? data.schemaVersion.value
          : this.schemaVersion,
      isDeleted: data.isDeleted.present ? data.isDeleted.value : this.isDeleted,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      lotName: data.lotName.present ? data.lotName.value : this.lotName,
      address: data.address.present ? data.address.value : this.address,
      spotNumber: data.spotNumber.present
          ? data.spotNumber.value
          : this.spotNumber,
      landmark: data.landmark.present ? data.landmark.value : this.landmark,
      entryTime: data.entryTime.present ? data.entryTime.value : this.entryTime,
      exitTime: data.exitTime.present ? data.exitTime.value : this.exitTime,
      dailyRate: data.dailyRate.present ? data.dailyRate.value : this.dailyRate,
      hasShuttle: data.hasShuttle.present
          ? data.hasShuttle.value
          : this.hasShuttle,
      shuttleFrequency: data.shuttleFrequency.present
          ? data.shuttleFrequency.value
          : this.shuttleFrequency,
      needsPhoneReservation: data.needsPhoneReservation.present
          ? data.needsPhoneReservation.value
          : this.needsPhoneReservation,
      shuttlePhone: data.shuttlePhone.present
          ? data.shuttlePhone.value
          : this.shuttlePhone,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ParkingEntity(')
          ..write('id: $id, ')
          ..write('tripId: $tripId, ')
          ..write('userId: $userId, ')
          ..write('cardType: $cardType, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('schemaVersion: $schemaVersion, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('lotName: $lotName, ')
          ..write('address: $address, ')
          ..write('spotNumber: $spotNumber, ')
          ..write('landmark: $landmark, ')
          ..write('entryTime: $entryTime, ')
          ..write('exitTime: $exitTime, ')
          ..write('dailyRate: $dailyRate, ')
          ..write('hasShuttle: $hasShuttle, ')
          ..write('shuttleFrequency: $shuttleFrequency, ')
          ..write('needsPhoneReservation: $needsPhoneReservation, ')
          ..write('shuttlePhone: $shuttlePhone')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    tripId,
    userId,
    cardType,
    createdAt,
    updatedAt,
    schemaVersion,
    isDeleted,
    deletedAt,
    lotName,
    address,
    spotNumber,
    landmark,
    entryTime,
    exitTime,
    dailyRate,
    hasShuttle,
    shuttleFrequency,
    needsPhoneReservation,
    shuttlePhone,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ParkingEntity &&
          other.id == this.id &&
          other.tripId == this.tripId &&
          other.userId == this.userId &&
          other.cardType == this.cardType &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.schemaVersion == this.schemaVersion &&
          other.isDeleted == this.isDeleted &&
          other.deletedAt == this.deletedAt &&
          other.lotName == this.lotName &&
          other.address == this.address &&
          other.spotNumber == this.spotNumber &&
          other.landmark == this.landmark &&
          other.entryTime == this.entryTime &&
          other.exitTime == this.exitTime &&
          other.dailyRate == this.dailyRate &&
          other.hasShuttle == this.hasShuttle &&
          other.shuttleFrequency == this.shuttleFrequency &&
          other.needsPhoneReservation == this.needsPhoneReservation &&
          other.shuttlePhone == this.shuttlePhone);
}

class ParkingTableCompanion extends UpdateCompanion<ParkingEntity> {
  final Value<String> id;
  final Value<String> tripId;
  final Value<String> userId;
  final Value<String> cardType;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<int> schemaVersion;
  final Value<bool> isDeleted;
  final Value<DateTime?> deletedAt;
  final Value<String?> lotName;
  final Value<String?> address;
  final Value<String?> spotNumber;
  final Value<String?> landmark;
  final Value<String?> entryTime;
  final Value<String?> exitTime;
  final Value<double?> dailyRate;
  final Value<bool?> hasShuttle;
  final Value<String?> shuttleFrequency;
  final Value<bool?> needsPhoneReservation;
  final Value<String?> shuttlePhone;
  final Value<int> rowid;
  const ParkingTableCompanion({
    this.id = const Value.absent(),
    this.tripId = const Value.absent(),
    this.userId = const Value.absent(),
    this.cardType = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.schemaVersion = const Value.absent(),
    this.isDeleted = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.lotName = const Value.absent(),
    this.address = const Value.absent(),
    this.spotNumber = const Value.absent(),
    this.landmark = const Value.absent(),
    this.entryTime = const Value.absent(),
    this.exitTime = const Value.absent(),
    this.dailyRate = const Value.absent(),
    this.hasShuttle = const Value.absent(),
    this.shuttleFrequency = const Value.absent(),
    this.needsPhoneReservation = const Value.absent(),
    this.shuttlePhone = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ParkingTableCompanion.insert({
    required String id,
    required String tripId,
    required String userId,
    required String cardType,
    required DateTime createdAt,
    required DateTime updatedAt,
    this.schemaVersion = const Value.absent(),
    this.isDeleted = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.lotName = const Value.absent(),
    this.address = const Value.absent(),
    this.spotNumber = const Value.absent(),
    this.landmark = const Value.absent(),
    this.entryTime = const Value.absent(),
    this.exitTime = const Value.absent(),
    this.dailyRate = const Value.absent(),
    this.hasShuttle = const Value.absent(),
    this.shuttleFrequency = const Value.absent(),
    this.needsPhoneReservation = const Value.absent(),
    this.shuttlePhone = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       tripId = Value(tripId),
       userId = Value(userId),
       cardType = Value(cardType),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<ParkingEntity> custom({
    Expression<String>? id,
    Expression<String>? tripId,
    Expression<String>? userId,
    Expression<String>? cardType,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? schemaVersion,
    Expression<bool>? isDeleted,
    Expression<DateTime>? deletedAt,
    Expression<String>? lotName,
    Expression<String>? address,
    Expression<String>? spotNumber,
    Expression<String>? landmark,
    Expression<String>? entryTime,
    Expression<String>? exitTime,
    Expression<double>? dailyRate,
    Expression<bool>? hasShuttle,
    Expression<String>? shuttleFrequency,
    Expression<bool>? needsPhoneReservation,
    Expression<String>? shuttlePhone,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (tripId != null) 'trip_id': tripId,
      if (userId != null) 'user_id': userId,
      if (cardType != null) 'card_type': cardType,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (schemaVersion != null) 'schema_version': schemaVersion,
      if (isDeleted != null) 'is_deleted': isDeleted,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (lotName != null) 'lot_name': lotName,
      if (address != null) 'address': address,
      if (spotNumber != null) 'spot_number': spotNumber,
      if (landmark != null) 'landmark': landmark,
      if (entryTime != null) 'entry_time': entryTime,
      if (exitTime != null) 'exit_time': exitTime,
      if (dailyRate != null) 'daily_rate': dailyRate,
      if (hasShuttle != null) 'has_shuttle': hasShuttle,
      if (shuttleFrequency != null) 'shuttle_frequency': shuttleFrequency,
      if (needsPhoneReservation != null)
        'needs_phone_reservation': needsPhoneReservation,
      if (shuttlePhone != null) 'shuttle_phone': shuttlePhone,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ParkingTableCompanion copyWith({
    Value<String>? id,
    Value<String>? tripId,
    Value<String>? userId,
    Value<String>? cardType,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<int>? schemaVersion,
    Value<bool>? isDeleted,
    Value<DateTime?>? deletedAt,
    Value<String?>? lotName,
    Value<String?>? address,
    Value<String?>? spotNumber,
    Value<String?>? landmark,
    Value<String?>? entryTime,
    Value<String?>? exitTime,
    Value<double?>? dailyRate,
    Value<bool?>? hasShuttle,
    Value<String?>? shuttleFrequency,
    Value<bool?>? needsPhoneReservation,
    Value<String?>? shuttlePhone,
    Value<int>? rowid,
  }) {
    return ParkingTableCompanion(
      id: id ?? this.id,
      tripId: tripId ?? this.tripId,
      userId: userId ?? this.userId,
      cardType: cardType ?? this.cardType,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      schemaVersion: schemaVersion ?? this.schemaVersion,
      isDeleted: isDeleted ?? this.isDeleted,
      deletedAt: deletedAt ?? this.deletedAt,
      lotName: lotName ?? this.lotName,
      address: address ?? this.address,
      spotNumber: spotNumber ?? this.spotNumber,
      landmark: landmark ?? this.landmark,
      entryTime: entryTime ?? this.entryTime,
      exitTime: exitTime ?? this.exitTime,
      dailyRate: dailyRate ?? this.dailyRate,
      hasShuttle: hasShuttle ?? this.hasShuttle,
      shuttleFrequency: shuttleFrequency ?? this.shuttleFrequency,
      needsPhoneReservation:
          needsPhoneReservation ?? this.needsPhoneReservation,
      shuttlePhone: shuttlePhone ?? this.shuttlePhone,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (tripId.present) {
      map['trip_id'] = Variable<String>(tripId.value);
    }
    if (userId.present) {
      map['user_id'] = Variable<String>(userId.value);
    }
    if (cardType.present) {
      map['card_type'] = Variable<String>(cardType.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (schemaVersion.present) {
      map['schema_version'] = Variable<int>(schemaVersion.value);
    }
    if (isDeleted.present) {
      map['is_deleted'] = Variable<bool>(isDeleted.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (lotName.present) {
      map['lot_name'] = Variable<String>(lotName.value);
    }
    if (address.present) {
      map['address'] = Variable<String>(address.value);
    }
    if (spotNumber.present) {
      map['spot_number'] = Variable<String>(spotNumber.value);
    }
    if (landmark.present) {
      map['landmark'] = Variable<String>(landmark.value);
    }
    if (entryTime.present) {
      map['entry_time'] = Variable<String>(entryTime.value);
    }
    if (exitTime.present) {
      map['exit_time'] = Variable<String>(exitTime.value);
    }
    if (dailyRate.present) {
      map['daily_rate'] = Variable<double>(dailyRate.value);
    }
    if (hasShuttle.present) {
      map['has_shuttle'] = Variable<bool>(hasShuttle.value);
    }
    if (shuttleFrequency.present) {
      map['shuttle_frequency'] = Variable<String>(shuttleFrequency.value);
    }
    if (needsPhoneReservation.present) {
      map['needs_phone_reservation'] = Variable<bool>(
        needsPhoneReservation.value,
      );
    }
    if (shuttlePhone.present) {
      map['shuttle_phone'] = Variable<String>(shuttlePhone.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ParkingTableCompanion(')
          ..write('id: $id, ')
          ..write('tripId: $tripId, ')
          ..write('userId: $userId, ')
          ..write('cardType: $cardType, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('schemaVersion: $schemaVersion, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('lotName: $lotName, ')
          ..write('address: $address, ')
          ..write('spotNumber: $spotNumber, ')
          ..write('landmark: $landmark, ')
          ..write('entryTime: $entryTime, ')
          ..write('exitTime: $exitTime, ')
          ..write('dailyRate: $dailyRate, ')
          ..write('hasShuttle: $hasShuttle, ')
          ..write('shuttleFrequency: $shuttleFrequency, ')
          ..write('needsPhoneReservation: $needsPhoneReservation, ')
          ..write('shuttlePhone: $shuttlePhone, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $CarRentalsTableTable extends CarRentalsTable
    with TableInfo<$CarRentalsTableTable, CarRentalEntity> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CarRentalsTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _tripIdMeta = const VerificationMeta('tripId');
  @override
  late final GeneratedColumn<String> tripId = GeneratedColumn<String>(
    'trip_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  @override
  late final GeneratedColumn<String> userId = GeneratedColumn<String>(
    'user_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _cardTypeMeta = const VerificationMeta(
    'cardType',
  );
  @override
  late final GeneratedColumn<String> cardType = GeneratedColumn<String>(
    'card_type',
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
  static const VerificationMeta _schemaVersionMeta = const VerificationMeta(
    'schemaVersion',
  );
  @override
  late final GeneratedColumn<int> schemaVersion = GeneratedColumn<int>(
    'schema_version',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _isDeletedMeta = const VerificationMeta(
    'isDeleted',
  );
  @override
  late final GeneratedColumn<bool> isDeleted = GeneratedColumn<bool>(
    'is_deleted',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_deleted" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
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
  static const VerificationMeta _companyMeta = const VerificationMeta(
    'company',
  );
  @override
  late final GeneratedColumn<String> company = GeneratedColumn<String>(
    'company',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _confirmationCodeMeta = const VerificationMeta(
    'confirmationCode',
  );
  @override
  late final GeneratedColumn<String> confirmationCode = GeneratedColumn<String>(
    'confirmation_code',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _pickupTimeMeta = const VerificationMeta(
    'pickupTime',
  );
  @override
  late final GeneratedColumn<String> pickupTime = GeneratedColumn<String>(
    'pickup_time',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _pickupAddressMeta = const VerificationMeta(
    'pickupAddress',
  );
  @override
  late final GeneratedColumn<String> pickupAddress = GeneratedColumn<String>(
    'pickup_address',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _returnTimeMeta = const VerificationMeta(
    'returnTime',
  );
  @override
  late final GeneratedColumn<String> returnTime = GeneratedColumn<String>(
    'return_time',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _returnAddressMeta = const VerificationMeta(
    'returnAddress',
  );
  @override
  late final GeneratedColumn<String> returnAddress = GeneratedColumn<String>(
    'return_address',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _carTypeMeta = const VerificationMeta(
    'carType',
  );
  @override
  late final GeneratedColumn<String> carType = GeneratedColumn<String>(
    'car_type',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isAirportLocationMeta = const VerificationMeta(
    'isAirportLocation',
  );
  @override
  late final GeneratedColumn<bool> isAirportLocation = GeneratedColumn<bool>(
    'is_airport_location',
    aliasedName,
    true,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_airport_location" IN (0, 1))',
    ),
  );
  static const VerificationMeta _phoneMeta = const VerificationMeta('phone');
  @override
  late final GeneratedColumn<String> phone = GeneratedColumn<String>(
    'phone',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    tripId,
    userId,
    cardType,
    createdAt,
    updatedAt,
    schemaVersion,
    isDeleted,
    deletedAt,
    company,
    confirmationCode,
    pickupTime,
    pickupAddress,
    returnTime,
    returnAddress,
    carType,
    isAirportLocation,
    phone,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'car_rentals_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<CarRentalEntity> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('trip_id')) {
      context.handle(
        _tripIdMeta,
        tripId.isAcceptableOrUnknown(data['trip_id']!, _tripIdMeta),
      );
    } else if (isInserting) {
      context.missing(_tripIdMeta);
    }
    if (data.containsKey('user_id')) {
      context.handle(
        _userIdMeta,
        userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta),
      );
    } else if (isInserting) {
      context.missing(_userIdMeta);
    }
    if (data.containsKey('card_type')) {
      context.handle(
        _cardTypeMeta,
        cardType.isAcceptableOrUnknown(data['card_type']!, _cardTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_cardTypeMeta);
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
    if (data.containsKey('schema_version')) {
      context.handle(
        _schemaVersionMeta,
        schemaVersion.isAcceptableOrUnknown(
          data['schema_version']!,
          _schemaVersionMeta,
        ),
      );
    }
    if (data.containsKey('is_deleted')) {
      context.handle(
        _isDeletedMeta,
        isDeleted.isAcceptableOrUnknown(data['is_deleted']!, _isDeletedMeta),
      );
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    if (data.containsKey('company')) {
      context.handle(
        _companyMeta,
        company.isAcceptableOrUnknown(data['company']!, _companyMeta),
      );
    }
    if (data.containsKey('confirmation_code')) {
      context.handle(
        _confirmationCodeMeta,
        confirmationCode.isAcceptableOrUnknown(
          data['confirmation_code']!,
          _confirmationCodeMeta,
        ),
      );
    }
    if (data.containsKey('pickup_time')) {
      context.handle(
        _pickupTimeMeta,
        pickupTime.isAcceptableOrUnknown(data['pickup_time']!, _pickupTimeMeta),
      );
    }
    if (data.containsKey('pickup_address')) {
      context.handle(
        _pickupAddressMeta,
        pickupAddress.isAcceptableOrUnknown(
          data['pickup_address']!,
          _pickupAddressMeta,
        ),
      );
    }
    if (data.containsKey('return_time')) {
      context.handle(
        _returnTimeMeta,
        returnTime.isAcceptableOrUnknown(data['return_time']!, _returnTimeMeta),
      );
    }
    if (data.containsKey('return_address')) {
      context.handle(
        _returnAddressMeta,
        returnAddress.isAcceptableOrUnknown(
          data['return_address']!,
          _returnAddressMeta,
        ),
      );
    }
    if (data.containsKey('car_type')) {
      context.handle(
        _carTypeMeta,
        carType.isAcceptableOrUnknown(data['car_type']!, _carTypeMeta),
      );
    }
    if (data.containsKey('is_airport_location')) {
      context.handle(
        _isAirportLocationMeta,
        isAirportLocation.isAcceptableOrUnknown(
          data['is_airport_location']!,
          _isAirportLocationMeta,
        ),
      );
    }
    if (data.containsKey('phone')) {
      context.handle(
        _phoneMeta,
        phone.isAcceptableOrUnknown(data['phone']!, _phoneMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CarRentalEntity map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CarRentalEntity(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      tripId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}trip_id'],
      )!,
      userId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}user_id'],
      )!,
      cardType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}card_type'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      schemaVersion: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}schema_version'],
      )!,
      isDeleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_deleted'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}deleted_at'],
      ),
      company: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}company'],
      ),
      confirmationCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}confirmation_code'],
      ),
      pickupTime: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}pickup_time'],
      ),
      pickupAddress: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}pickup_address'],
      ),
      returnTime: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}return_time'],
      ),
      returnAddress: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}return_address'],
      ),
      carType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}car_type'],
      ),
      isAirportLocation: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_airport_location'],
      ),
      phone: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}phone'],
      ),
    );
  }

  @override
  $CarRentalsTableTable createAlias(String alias) {
    return $CarRentalsTableTable(attachedDatabase, alias);
  }
}

class CarRentalEntity extends DataClass implements Insertable<CarRentalEntity> {
  final String id;
  final String tripId;
  final String userId;
  final String cardType;
  final DateTime createdAt;
  final DateTime updatedAt;
  final int schemaVersion;
  final bool isDeleted;
  final DateTime? deletedAt;
  final String? company;
  final String? confirmationCode;
  final String? pickupTime;
  final String? pickupAddress;
  final String? returnTime;
  final String? returnAddress;
  final String? carType;
  final bool? isAirportLocation;
  final String? phone;
  const CarRentalEntity({
    required this.id,
    required this.tripId,
    required this.userId,
    required this.cardType,
    required this.createdAt,
    required this.updatedAt,
    required this.schemaVersion,
    required this.isDeleted,
    this.deletedAt,
    this.company,
    this.confirmationCode,
    this.pickupTime,
    this.pickupAddress,
    this.returnTime,
    this.returnAddress,
    this.carType,
    this.isAirportLocation,
    this.phone,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['trip_id'] = Variable<String>(tripId);
    map['user_id'] = Variable<String>(userId);
    map['card_type'] = Variable<String>(cardType);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    map['schema_version'] = Variable<int>(schemaVersion);
    map['is_deleted'] = Variable<bool>(isDeleted);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    if (!nullToAbsent || company != null) {
      map['company'] = Variable<String>(company);
    }
    if (!nullToAbsent || confirmationCode != null) {
      map['confirmation_code'] = Variable<String>(confirmationCode);
    }
    if (!nullToAbsent || pickupTime != null) {
      map['pickup_time'] = Variable<String>(pickupTime);
    }
    if (!nullToAbsent || pickupAddress != null) {
      map['pickup_address'] = Variable<String>(pickupAddress);
    }
    if (!nullToAbsent || returnTime != null) {
      map['return_time'] = Variable<String>(returnTime);
    }
    if (!nullToAbsent || returnAddress != null) {
      map['return_address'] = Variable<String>(returnAddress);
    }
    if (!nullToAbsent || carType != null) {
      map['car_type'] = Variable<String>(carType);
    }
    if (!nullToAbsent || isAirportLocation != null) {
      map['is_airport_location'] = Variable<bool>(isAirportLocation);
    }
    if (!nullToAbsent || phone != null) {
      map['phone'] = Variable<String>(phone);
    }
    return map;
  }

  CarRentalsTableCompanion toCompanion(bool nullToAbsent) {
    return CarRentalsTableCompanion(
      id: Value(id),
      tripId: Value(tripId),
      userId: Value(userId),
      cardType: Value(cardType),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      schemaVersion: Value(schemaVersion),
      isDeleted: Value(isDeleted),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      company: company == null && nullToAbsent
          ? const Value.absent()
          : Value(company),
      confirmationCode: confirmationCode == null && nullToAbsent
          ? const Value.absent()
          : Value(confirmationCode),
      pickupTime: pickupTime == null && nullToAbsent
          ? const Value.absent()
          : Value(pickupTime),
      pickupAddress: pickupAddress == null && nullToAbsent
          ? const Value.absent()
          : Value(pickupAddress),
      returnTime: returnTime == null && nullToAbsent
          ? const Value.absent()
          : Value(returnTime),
      returnAddress: returnAddress == null && nullToAbsent
          ? const Value.absent()
          : Value(returnAddress),
      carType: carType == null && nullToAbsent
          ? const Value.absent()
          : Value(carType),
      isAirportLocation: isAirportLocation == null && nullToAbsent
          ? const Value.absent()
          : Value(isAirportLocation),
      phone: phone == null && nullToAbsent
          ? const Value.absent()
          : Value(phone),
    );
  }

  factory CarRentalEntity.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CarRentalEntity(
      id: serializer.fromJson<String>(json['id']),
      tripId: serializer.fromJson<String>(json['tripId']),
      userId: serializer.fromJson<String>(json['userId']),
      cardType: serializer.fromJson<String>(json['cardType']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      schemaVersion: serializer.fromJson<int>(json['schemaVersion']),
      isDeleted: serializer.fromJson<bool>(json['isDeleted']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
      company: serializer.fromJson<String?>(json['company']),
      confirmationCode: serializer.fromJson<String?>(json['confirmationCode']),
      pickupTime: serializer.fromJson<String?>(json['pickupTime']),
      pickupAddress: serializer.fromJson<String?>(json['pickupAddress']),
      returnTime: serializer.fromJson<String?>(json['returnTime']),
      returnAddress: serializer.fromJson<String?>(json['returnAddress']),
      carType: serializer.fromJson<String?>(json['carType']),
      isAirportLocation: serializer.fromJson<bool?>(json['isAirportLocation']),
      phone: serializer.fromJson<String?>(json['phone']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'tripId': serializer.toJson<String>(tripId),
      'userId': serializer.toJson<String>(userId),
      'cardType': serializer.toJson<String>(cardType),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'schemaVersion': serializer.toJson<int>(schemaVersion),
      'isDeleted': serializer.toJson<bool>(isDeleted),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
      'company': serializer.toJson<String?>(company),
      'confirmationCode': serializer.toJson<String?>(confirmationCode),
      'pickupTime': serializer.toJson<String?>(pickupTime),
      'pickupAddress': serializer.toJson<String?>(pickupAddress),
      'returnTime': serializer.toJson<String?>(returnTime),
      'returnAddress': serializer.toJson<String?>(returnAddress),
      'carType': serializer.toJson<String?>(carType),
      'isAirportLocation': serializer.toJson<bool?>(isAirportLocation),
      'phone': serializer.toJson<String?>(phone),
    };
  }

  CarRentalEntity copyWith({
    String? id,
    String? tripId,
    String? userId,
    String? cardType,
    DateTime? createdAt,
    DateTime? updatedAt,
    int? schemaVersion,
    bool? isDeleted,
    Value<DateTime?> deletedAt = const Value.absent(),
    Value<String?> company = const Value.absent(),
    Value<String?> confirmationCode = const Value.absent(),
    Value<String?> pickupTime = const Value.absent(),
    Value<String?> pickupAddress = const Value.absent(),
    Value<String?> returnTime = const Value.absent(),
    Value<String?> returnAddress = const Value.absent(),
    Value<String?> carType = const Value.absent(),
    Value<bool?> isAirportLocation = const Value.absent(),
    Value<String?> phone = const Value.absent(),
  }) => CarRentalEntity(
    id: id ?? this.id,
    tripId: tripId ?? this.tripId,
    userId: userId ?? this.userId,
    cardType: cardType ?? this.cardType,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    schemaVersion: schemaVersion ?? this.schemaVersion,
    isDeleted: isDeleted ?? this.isDeleted,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
    company: company.present ? company.value : this.company,
    confirmationCode: confirmationCode.present
        ? confirmationCode.value
        : this.confirmationCode,
    pickupTime: pickupTime.present ? pickupTime.value : this.pickupTime,
    pickupAddress: pickupAddress.present
        ? pickupAddress.value
        : this.pickupAddress,
    returnTime: returnTime.present ? returnTime.value : this.returnTime,
    returnAddress: returnAddress.present
        ? returnAddress.value
        : this.returnAddress,
    carType: carType.present ? carType.value : this.carType,
    isAirportLocation: isAirportLocation.present
        ? isAirportLocation.value
        : this.isAirportLocation,
    phone: phone.present ? phone.value : this.phone,
  );
  CarRentalEntity copyWithCompanion(CarRentalsTableCompanion data) {
    return CarRentalEntity(
      id: data.id.present ? data.id.value : this.id,
      tripId: data.tripId.present ? data.tripId.value : this.tripId,
      userId: data.userId.present ? data.userId.value : this.userId,
      cardType: data.cardType.present ? data.cardType.value : this.cardType,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      schemaVersion: data.schemaVersion.present
          ? data.schemaVersion.value
          : this.schemaVersion,
      isDeleted: data.isDeleted.present ? data.isDeleted.value : this.isDeleted,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      company: data.company.present ? data.company.value : this.company,
      confirmationCode: data.confirmationCode.present
          ? data.confirmationCode.value
          : this.confirmationCode,
      pickupTime: data.pickupTime.present
          ? data.pickupTime.value
          : this.pickupTime,
      pickupAddress: data.pickupAddress.present
          ? data.pickupAddress.value
          : this.pickupAddress,
      returnTime: data.returnTime.present
          ? data.returnTime.value
          : this.returnTime,
      returnAddress: data.returnAddress.present
          ? data.returnAddress.value
          : this.returnAddress,
      carType: data.carType.present ? data.carType.value : this.carType,
      isAirportLocation: data.isAirportLocation.present
          ? data.isAirportLocation.value
          : this.isAirportLocation,
      phone: data.phone.present ? data.phone.value : this.phone,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CarRentalEntity(')
          ..write('id: $id, ')
          ..write('tripId: $tripId, ')
          ..write('userId: $userId, ')
          ..write('cardType: $cardType, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('schemaVersion: $schemaVersion, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('company: $company, ')
          ..write('confirmationCode: $confirmationCode, ')
          ..write('pickupTime: $pickupTime, ')
          ..write('pickupAddress: $pickupAddress, ')
          ..write('returnTime: $returnTime, ')
          ..write('returnAddress: $returnAddress, ')
          ..write('carType: $carType, ')
          ..write('isAirportLocation: $isAirportLocation, ')
          ..write('phone: $phone')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    tripId,
    userId,
    cardType,
    createdAt,
    updatedAt,
    schemaVersion,
    isDeleted,
    deletedAt,
    company,
    confirmationCode,
    pickupTime,
    pickupAddress,
    returnTime,
    returnAddress,
    carType,
    isAirportLocation,
    phone,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CarRentalEntity &&
          other.id == this.id &&
          other.tripId == this.tripId &&
          other.userId == this.userId &&
          other.cardType == this.cardType &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.schemaVersion == this.schemaVersion &&
          other.isDeleted == this.isDeleted &&
          other.deletedAt == this.deletedAt &&
          other.company == this.company &&
          other.confirmationCode == this.confirmationCode &&
          other.pickupTime == this.pickupTime &&
          other.pickupAddress == this.pickupAddress &&
          other.returnTime == this.returnTime &&
          other.returnAddress == this.returnAddress &&
          other.carType == this.carType &&
          other.isAirportLocation == this.isAirportLocation &&
          other.phone == this.phone);
}

class CarRentalsTableCompanion extends UpdateCompanion<CarRentalEntity> {
  final Value<String> id;
  final Value<String> tripId;
  final Value<String> userId;
  final Value<String> cardType;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<int> schemaVersion;
  final Value<bool> isDeleted;
  final Value<DateTime?> deletedAt;
  final Value<String?> company;
  final Value<String?> confirmationCode;
  final Value<String?> pickupTime;
  final Value<String?> pickupAddress;
  final Value<String?> returnTime;
  final Value<String?> returnAddress;
  final Value<String?> carType;
  final Value<bool?> isAirportLocation;
  final Value<String?> phone;
  final Value<int> rowid;
  const CarRentalsTableCompanion({
    this.id = const Value.absent(),
    this.tripId = const Value.absent(),
    this.userId = const Value.absent(),
    this.cardType = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.schemaVersion = const Value.absent(),
    this.isDeleted = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.company = const Value.absent(),
    this.confirmationCode = const Value.absent(),
    this.pickupTime = const Value.absent(),
    this.pickupAddress = const Value.absent(),
    this.returnTime = const Value.absent(),
    this.returnAddress = const Value.absent(),
    this.carType = const Value.absent(),
    this.isAirportLocation = const Value.absent(),
    this.phone = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CarRentalsTableCompanion.insert({
    required String id,
    required String tripId,
    required String userId,
    required String cardType,
    required DateTime createdAt,
    required DateTime updatedAt,
    this.schemaVersion = const Value.absent(),
    this.isDeleted = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.company = const Value.absent(),
    this.confirmationCode = const Value.absent(),
    this.pickupTime = const Value.absent(),
    this.pickupAddress = const Value.absent(),
    this.returnTime = const Value.absent(),
    this.returnAddress = const Value.absent(),
    this.carType = const Value.absent(),
    this.isAirportLocation = const Value.absent(),
    this.phone = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       tripId = Value(tripId),
       userId = Value(userId),
       cardType = Value(cardType),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<CarRentalEntity> custom({
    Expression<String>? id,
    Expression<String>? tripId,
    Expression<String>? userId,
    Expression<String>? cardType,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? schemaVersion,
    Expression<bool>? isDeleted,
    Expression<DateTime>? deletedAt,
    Expression<String>? company,
    Expression<String>? confirmationCode,
    Expression<String>? pickupTime,
    Expression<String>? pickupAddress,
    Expression<String>? returnTime,
    Expression<String>? returnAddress,
    Expression<String>? carType,
    Expression<bool>? isAirportLocation,
    Expression<String>? phone,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (tripId != null) 'trip_id': tripId,
      if (userId != null) 'user_id': userId,
      if (cardType != null) 'card_type': cardType,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (schemaVersion != null) 'schema_version': schemaVersion,
      if (isDeleted != null) 'is_deleted': isDeleted,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (company != null) 'company': company,
      if (confirmationCode != null) 'confirmation_code': confirmationCode,
      if (pickupTime != null) 'pickup_time': pickupTime,
      if (pickupAddress != null) 'pickup_address': pickupAddress,
      if (returnTime != null) 'return_time': returnTime,
      if (returnAddress != null) 'return_address': returnAddress,
      if (carType != null) 'car_type': carType,
      if (isAirportLocation != null) 'is_airport_location': isAirportLocation,
      if (phone != null) 'phone': phone,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CarRentalsTableCompanion copyWith({
    Value<String>? id,
    Value<String>? tripId,
    Value<String>? userId,
    Value<String>? cardType,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<int>? schemaVersion,
    Value<bool>? isDeleted,
    Value<DateTime?>? deletedAt,
    Value<String?>? company,
    Value<String?>? confirmationCode,
    Value<String?>? pickupTime,
    Value<String?>? pickupAddress,
    Value<String?>? returnTime,
    Value<String?>? returnAddress,
    Value<String?>? carType,
    Value<bool?>? isAirportLocation,
    Value<String?>? phone,
    Value<int>? rowid,
  }) {
    return CarRentalsTableCompanion(
      id: id ?? this.id,
      tripId: tripId ?? this.tripId,
      userId: userId ?? this.userId,
      cardType: cardType ?? this.cardType,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      schemaVersion: schemaVersion ?? this.schemaVersion,
      isDeleted: isDeleted ?? this.isDeleted,
      deletedAt: deletedAt ?? this.deletedAt,
      company: company ?? this.company,
      confirmationCode: confirmationCode ?? this.confirmationCode,
      pickupTime: pickupTime ?? this.pickupTime,
      pickupAddress: pickupAddress ?? this.pickupAddress,
      returnTime: returnTime ?? this.returnTime,
      returnAddress: returnAddress ?? this.returnAddress,
      carType: carType ?? this.carType,
      isAirportLocation: isAirportLocation ?? this.isAirportLocation,
      phone: phone ?? this.phone,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (tripId.present) {
      map['trip_id'] = Variable<String>(tripId.value);
    }
    if (userId.present) {
      map['user_id'] = Variable<String>(userId.value);
    }
    if (cardType.present) {
      map['card_type'] = Variable<String>(cardType.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (schemaVersion.present) {
      map['schema_version'] = Variable<int>(schemaVersion.value);
    }
    if (isDeleted.present) {
      map['is_deleted'] = Variable<bool>(isDeleted.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (company.present) {
      map['company'] = Variable<String>(company.value);
    }
    if (confirmationCode.present) {
      map['confirmation_code'] = Variable<String>(confirmationCode.value);
    }
    if (pickupTime.present) {
      map['pickup_time'] = Variable<String>(pickupTime.value);
    }
    if (pickupAddress.present) {
      map['pickup_address'] = Variable<String>(pickupAddress.value);
    }
    if (returnTime.present) {
      map['return_time'] = Variable<String>(returnTime.value);
    }
    if (returnAddress.present) {
      map['return_address'] = Variable<String>(returnAddress.value);
    }
    if (carType.present) {
      map['car_type'] = Variable<String>(carType.value);
    }
    if (isAirportLocation.present) {
      map['is_airport_location'] = Variable<bool>(isAirportLocation.value);
    }
    if (phone.present) {
      map['phone'] = Variable<String>(phone.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CarRentalsTableCompanion(')
          ..write('id: $id, ')
          ..write('tripId: $tripId, ')
          ..write('userId: $userId, ')
          ..write('cardType: $cardType, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('schemaVersion: $schemaVersion, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('company: $company, ')
          ..write('confirmationCode: $confirmationCode, ')
          ..write('pickupTime: $pickupTime, ')
          ..write('pickupAddress: $pickupAddress, ')
          ..write('returnTime: $returnTime, ')
          ..write('returnAddress: $returnAddress, ')
          ..write('carType: $carType, ')
          ..write('isAirportLocation: $isAirportLocation, ')
          ..write('phone: $phone, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $HotelsTableTable extends HotelsTable
    with TableInfo<$HotelsTableTable, HotelEntity> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $HotelsTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _tripIdMeta = const VerificationMeta('tripId');
  @override
  late final GeneratedColumn<String> tripId = GeneratedColumn<String>(
    'trip_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  @override
  late final GeneratedColumn<String> userId = GeneratedColumn<String>(
    'user_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _cardTypeMeta = const VerificationMeta(
    'cardType',
  );
  @override
  late final GeneratedColumn<String> cardType = GeneratedColumn<String>(
    'card_type',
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
  static const VerificationMeta _schemaVersionMeta = const VerificationMeta(
    'schemaVersion',
  );
  @override
  late final GeneratedColumn<int> schemaVersion = GeneratedColumn<int>(
    'schema_version',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _isDeletedMeta = const VerificationMeta(
    'isDeleted',
  );
  @override
  late final GeneratedColumn<bool> isDeleted = GeneratedColumn<bool>(
    'is_deleted',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_deleted" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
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
  static const VerificationMeta _hotelNameMeta = const VerificationMeta(
    'hotelName',
  );
  @override
  late final GeneratedColumn<String> hotelName = GeneratedColumn<String>(
    'hotel_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _addressMeta = const VerificationMeta(
    'address',
  );
  @override
  late final GeneratedColumn<String> address = GeneratedColumn<String>(
    'address',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _checkInTimeMeta = const VerificationMeta(
    'checkInTime',
  );
  @override
  late final GeneratedColumn<String> checkInTime = GeneratedColumn<String>(
    'check_in_time',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _checkOutTimeMeta = const VerificationMeta(
    'checkOutTime',
  );
  @override
  late final GeneratedColumn<String> checkOutTime = GeneratedColumn<String>(
    'check_out_time',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _phoneMeta = const VerificationMeta('phone');
  @override
  late final GeneratedColumn<String> phone = GeneratedColumn<String>(
    'phone',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _confirmationCodeMeta = const VerificationMeta(
    'confirmationCode',
  );
  @override
  late final GeneratedColumn<String> confirmationCode = GeneratedColumn<String>(
    'confirmation_code',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _includesBreakfastMeta = const VerificationMeta(
    'includesBreakfast',
  );
  @override
  late final GeneratedColumn<bool> includesBreakfast = GeneratedColumn<bool>(
    'includes_breakfast',
    aliasedName,
    true,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("includes_breakfast" IN (0, 1))',
    ),
  );
  static const VerificationMeta _includesParkingMeta = const VerificationMeta(
    'includesParking',
  );
  @override
  late final GeneratedColumn<bool> includesParking = GeneratedColumn<bool>(
    'includes_parking',
    aliasedName,
    true,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("includes_parking" IN (0, 1))',
    ),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    tripId,
    userId,
    cardType,
    createdAt,
    updatedAt,
    schemaVersion,
    isDeleted,
    deletedAt,
    hotelName,
    address,
    checkInTime,
    checkOutTime,
    phone,
    confirmationCode,
    includesBreakfast,
    includesParking,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'hotels_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<HotelEntity> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('trip_id')) {
      context.handle(
        _tripIdMeta,
        tripId.isAcceptableOrUnknown(data['trip_id']!, _tripIdMeta),
      );
    } else if (isInserting) {
      context.missing(_tripIdMeta);
    }
    if (data.containsKey('user_id')) {
      context.handle(
        _userIdMeta,
        userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta),
      );
    } else if (isInserting) {
      context.missing(_userIdMeta);
    }
    if (data.containsKey('card_type')) {
      context.handle(
        _cardTypeMeta,
        cardType.isAcceptableOrUnknown(data['card_type']!, _cardTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_cardTypeMeta);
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
    if (data.containsKey('schema_version')) {
      context.handle(
        _schemaVersionMeta,
        schemaVersion.isAcceptableOrUnknown(
          data['schema_version']!,
          _schemaVersionMeta,
        ),
      );
    }
    if (data.containsKey('is_deleted')) {
      context.handle(
        _isDeletedMeta,
        isDeleted.isAcceptableOrUnknown(data['is_deleted']!, _isDeletedMeta),
      );
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    if (data.containsKey('hotel_name')) {
      context.handle(
        _hotelNameMeta,
        hotelName.isAcceptableOrUnknown(data['hotel_name']!, _hotelNameMeta),
      );
    }
    if (data.containsKey('address')) {
      context.handle(
        _addressMeta,
        address.isAcceptableOrUnknown(data['address']!, _addressMeta),
      );
    }
    if (data.containsKey('check_in_time')) {
      context.handle(
        _checkInTimeMeta,
        checkInTime.isAcceptableOrUnknown(
          data['check_in_time']!,
          _checkInTimeMeta,
        ),
      );
    }
    if (data.containsKey('check_out_time')) {
      context.handle(
        _checkOutTimeMeta,
        checkOutTime.isAcceptableOrUnknown(
          data['check_out_time']!,
          _checkOutTimeMeta,
        ),
      );
    }
    if (data.containsKey('phone')) {
      context.handle(
        _phoneMeta,
        phone.isAcceptableOrUnknown(data['phone']!, _phoneMeta),
      );
    }
    if (data.containsKey('confirmation_code')) {
      context.handle(
        _confirmationCodeMeta,
        confirmationCode.isAcceptableOrUnknown(
          data['confirmation_code']!,
          _confirmationCodeMeta,
        ),
      );
    }
    if (data.containsKey('includes_breakfast')) {
      context.handle(
        _includesBreakfastMeta,
        includesBreakfast.isAcceptableOrUnknown(
          data['includes_breakfast']!,
          _includesBreakfastMeta,
        ),
      );
    }
    if (data.containsKey('includes_parking')) {
      context.handle(
        _includesParkingMeta,
        includesParking.isAcceptableOrUnknown(
          data['includes_parking']!,
          _includesParkingMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  HotelEntity map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return HotelEntity(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      tripId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}trip_id'],
      )!,
      userId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}user_id'],
      )!,
      cardType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}card_type'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      schemaVersion: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}schema_version'],
      )!,
      isDeleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_deleted'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}deleted_at'],
      ),
      hotelName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}hotel_name'],
      ),
      address: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}address'],
      ),
      checkInTime: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}check_in_time'],
      ),
      checkOutTime: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}check_out_time'],
      ),
      phone: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}phone'],
      ),
      confirmationCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}confirmation_code'],
      ),
      includesBreakfast: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}includes_breakfast'],
      ),
      includesParking: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}includes_parking'],
      ),
    );
  }

  @override
  $HotelsTableTable createAlias(String alias) {
    return $HotelsTableTable(attachedDatabase, alias);
  }
}

class HotelEntity extends DataClass implements Insertable<HotelEntity> {
  final String id;
  final String tripId;
  final String userId;
  final String cardType;
  final DateTime createdAt;
  final DateTime updatedAt;
  final int schemaVersion;
  final bool isDeleted;
  final DateTime? deletedAt;
  final String? hotelName;
  final String? address;
  final String? checkInTime;
  final String? checkOutTime;
  final String? phone;
  final String? confirmationCode;
  final bool? includesBreakfast;
  final bool? includesParking;
  const HotelEntity({
    required this.id,
    required this.tripId,
    required this.userId,
    required this.cardType,
    required this.createdAt,
    required this.updatedAt,
    required this.schemaVersion,
    required this.isDeleted,
    this.deletedAt,
    this.hotelName,
    this.address,
    this.checkInTime,
    this.checkOutTime,
    this.phone,
    this.confirmationCode,
    this.includesBreakfast,
    this.includesParking,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['trip_id'] = Variable<String>(tripId);
    map['user_id'] = Variable<String>(userId);
    map['card_type'] = Variable<String>(cardType);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    map['schema_version'] = Variable<int>(schemaVersion);
    map['is_deleted'] = Variable<bool>(isDeleted);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    if (!nullToAbsent || hotelName != null) {
      map['hotel_name'] = Variable<String>(hotelName);
    }
    if (!nullToAbsent || address != null) {
      map['address'] = Variable<String>(address);
    }
    if (!nullToAbsent || checkInTime != null) {
      map['check_in_time'] = Variable<String>(checkInTime);
    }
    if (!nullToAbsent || checkOutTime != null) {
      map['check_out_time'] = Variable<String>(checkOutTime);
    }
    if (!nullToAbsent || phone != null) {
      map['phone'] = Variable<String>(phone);
    }
    if (!nullToAbsent || confirmationCode != null) {
      map['confirmation_code'] = Variable<String>(confirmationCode);
    }
    if (!nullToAbsent || includesBreakfast != null) {
      map['includes_breakfast'] = Variable<bool>(includesBreakfast);
    }
    if (!nullToAbsent || includesParking != null) {
      map['includes_parking'] = Variable<bool>(includesParking);
    }
    return map;
  }

  HotelsTableCompanion toCompanion(bool nullToAbsent) {
    return HotelsTableCompanion(
      id: Value(id),
      tripId: Value(tripId),
      userId: Value(userId),
      cardType: Value(cardType),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      schemaVersion: Value(schemaVersion),
      isDeleted: Value(isDeleted),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      hotelName: hotelName == null && nullToAbsent
          ? const Value.absent()
          : Value(hotelName),
      address: address == null && nullToAbsent
          ? const Value.absent()
          : Value(address),
      checkInTime: checkInTime == null && nullToAbsent
          ? const Value.absent()
          : Value(checkInTime),
      checkOutTime: checkOutTime == null && nullToAbsent
          ? const Value.absent()
          : Value(checkOutTime),
      phone: phone == null && nullToAbsent
          ? const Value.absent()
          : Value(phone),
      confirmationCode: confirmationCode == null && nullToAbsent
          ? const Value.absent()
          : Value(confirmationCode),
      includesBreakfast: includesBreakfast == null && nullToAbsent
          ? const Value.absent()
          : Value(includesBreakfast),
      includesParking: includesParking == null && nullToAbsent
          ? const Value.absent()
          : Value(includesParking),
    );
  }

  factory HotelEntity.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return HotelEntity(
      id: serializer.fromJson<String>(json['id']),
      tripId: serializer.fromJson<String>(json['tripId']),
      userId: serializer.fromJson<String>(json['userId']),
      cardType: serializer.fromJson<String>(json['cardType']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      schemaVersion: serializer.fromJson<int>(json['schemaVersion']),
      isDeleted: serializer.fromJson<bool>(json['isDeleted']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
      hotelName: serializer.fromJson<String?>(json['hotelName']),
      address: serializer.fromJson<String?>(json['address']),
      checkInTime: serializer.fromJson<String?>(json['checkInTime']),
      checkOutTime: serializer.fromJson<String?>(json['checkOutTime']),
      phone: serializer.fromJson<String?>(json['phone']),
      confirmationCode: serializer.fromJson<String?>(json['confirmationCode']),
      includesBreakfast: serializer.fromJson<bool?>(json['includesBreakfast']),
      includesParking: serializer.fromJson<bool?>(json['includesParking']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'tripId': serializer.toJson<String>(tripId),
      'userId': serializer.toJson<String>(userId),
      'cardType': serializer.toJson<String>(cardType),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'schemaVersion': serializer.toJson<int>(schemaVersion),
      'isDeleted': serializer.toJson<bool>(isDeleted),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
      'hotelName': serializer.toJson<String?>(hotelName),
      'address': serializer.toJson<String?>(address),
      'checkInTime': serializer.toJson<String?>(checkInTime),
      'checkOutTime': serializer.toJson<String?>(checkOutTime),
      'phone': serializer.toJson<String?>(phone),
      'confirmationCode': serializer.toJson<String?>(confirmationCode),
      'includesBreakfast': serializer.toJson<bool?>(includesBreakfast),
      'includesParking': serializer.toJson<bool?>(includesParking),
    };
  }

  HotelEntity copyWith({
    String? id,
    String? tripId,
    String? userId,
    String? cardType,
    DateTime? createdAt,
    DateTime? updatedAt,
    int? schemaVersion,
    bool? isDeleted,
    Value<DateTime?> deletedAt = const Value.absent(),
    Value<String?> hotelName = const Value.absent(),
    Value<String?> address = const Value.absent(),
    Value<String?> checkInTime = const Value.absent(),
    Value<String?> checkOutTime = const Value.absent(),
    Value<String?> phone = const Value.absent(),
    Value<String?> confirmationCode = const Value.absent(),
    Value<bool?> includesBreakfast = const Value.absent(),
    Value<bool?> includesParking = const Value.absent(),
  }) => HotelEntity(
    id: id ?? this.id,
    tripId: tripId ?? this.tripId,
    userId: userId ?? this.userId,
    cardType: cardType ?? this.cardType,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    schemaVersion: schemaVersion ?? this.schemaVersion,
    isDeleted: isDeleted ?? this.isDeleted,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
    hotelName: hotelName.present ? hotelName.value : this.hotelName,
    address: address.present ? address.value : this.address,
    checkInTime: checkInTime.present ? checkInTime.value : this.checkInTime,
    checkOutTime: checkOutTime.present ? checkOutTime.value : this.checkOutTime,
    phone: phone.present ? phone.value : this.phone,
    confirmationCode: confirmationCode.present
        ? confirmationCode.value
        : this.confirmationCode,
    includesBreakfast: includesBreakfast.present
        ? includesBreakfast.value
        : this.includesBreakfast,
    includesParking: includesParking.present
        ? includesParking.value
        : this.includesParking,
  );
  HotelEntity copyWithCompanion(HotelsTableCompanion data) {
    return HotelEntity(
      id: data.id.present ? data.id.value : this.id,
      tripId: data.tripId.present ? data.tripId.value : this.tripId,
      userId: data.userId.present ? data.userId.value : this.userId,
      cardType: data.cardType.present ? data.cardType.value : this.cardType,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      schemaVersion: data.schemaVersion.present
          ? data.schemaVersion.value
          : this.schemaVersion,
      isDeleted: data.isDeleted.present ? data.isDeleted.value : this.isDeleted,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      hotelName: data.hotelName.present ? data.hotelName.value : this.hotelName,
      address: data.address.present ? data.address.value : this.address,
      checkInTime: data.checkInTime.present
          ? data.checkInTime.value
          : this.checkInTime,
      checkOutTime: data.checkOutTime.present
          ? data.checkOutTime.value
          : this.checkOutTime,
      phone: data.phone.present ? data.phone.value : this.phone,
      confirmationCode: data.confirmationCode.present
          ? data.confirmationCode.value
          : this.confirmationCode,
      includesBreakfast: data.includesBreakfast.present
          ? data.includesBreakfast.value
          : this.includesBreakfast,
      includesParking: data.includesParking.present
          ? data.includesParking.value
          : this.includesParking,
    );
  }

  @override
  String toString() {
    return (StringBuffer('HotelEntity(')
          ..write('id: $id, ')
          ..write('tripId: $tripId, ')
          ..write('userId: $userId, ')
          ..write('cardType: $cardType, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('schemaVersion: $schemaVersion, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('hotelName: $hotelName, ')
          ..write('address: $address, ')
          ..write('checkInTime: $checkInTime, ')
          ..write('checkOutTime: $checkOutTime, ')
          ..write('phone: $phone, ')
          ..write('confirmationCode: $confirmationCode, ')
          ..write('includesBreakfast: $includesBreakfast, ')
          ..write('includesParking: $includesParking')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    tripId,
    userId,
    cardType,
    createdAt,
    updatedAt,
    schemaVersion,
    isDeleted,
    deletedAt,
    hotelName,
    address,
    checkInTime,
    checkOutTime,
    phone,
    confirmationCode,
    includesBreakfast,
    includesParking,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is HotelEntity &&
          other.id == this.id &&
          other.tripId == this.tripId &&
          other.userId == this.userId &&
          other.cardType == this.cardType &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.schemaVersion == this.schemaVersion &&
          other.isDeleted == this.isDeleted &&
          other.deletedAt == this.deletedAt &&
          other.hotelName == this.hotelName &&
          other.address == this.address &&
          other.checkInTime == this.checkInTime &&
          other.checkOutTime == this.checkOutTime &&
          other.phone == this.phone &&
          other.confirmationCode == this.confirmationCode &&
          other.includesBreakfast == this.includesBreakfast &&
          other.includesParking == this.includesParking);
}

class HotelsTableCompanion extends UpdateCompanion<HotelEntity> {
  final Value<String> id;
  final Value<String> tripId;
  final Value<String> userId;
  final Value<String> cardType;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<int> schemaVersion;
  final Value<bool> isDeleted;
  final Value<DateTime?> deletedAt;
  final Value<String?> hotelName;
  final Value<String?> address;
  final Value<String?> checkInTime;
  final Value<String?> checkOutTime;
  final Value<String?> phone;
  final Value<String?> confirmationCode;
  final Value<bool?> includesBreakfast;
  final Value<bool?> includesParking;
  final Value<int> rowid;
  const HotelsTableCompanion({
    this.id = const Value.absent(),
    this.tripId = const Value.absent(),
    this.userId = const Value.absent(),
    this.cardType = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.schemaVersion = const Value.absent(),
    this.isDeleted = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.hotelName = const Value.absent(),
    this.address = const Value.absent(),
    this.checkInTime = const Value.absent(),
    this.checkOutTime = const Value.absent(),
    this.phone = const Value.absent(),
    this.confirmationCode = const Value.absent(),
    this.includesBreakfast = const Value.absent(),
    this.includesParking = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  HotelsTableCompanion.insert({
    required String id,
    required String tripId,
    required String userId,
    required String cardType,
    required DateTime createdAt,
    required DateTime updatedAt,
    this.schemaVersion = const Value.absent(),
    this.isDeleted = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.hotelName = const Value.absent(),
    this.address = const Value.absent(),
    this.checkInTime = const Value.absent(),
    this.checkOutTime = const Value.absent(),
    this.phone = const Value.absent(),
    this.confirmationCode = const Value.absent(),
    this.includesBreakfast = const Value.absent(),
    this.includesParking = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       tripId = Value(tripId),
       userId = Value(userId),
       cardType = Value(cardType),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<HotelEntity> custom({
    Expression<String>? id,
    Expression<String>? tripId,
    Expression<String>? userId,
    Expression<String>? cardType,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? schemaVersion,
    Expression<bool>? isDeleted,
    Expression<DateTime>? deletedAt,
    Expression<String>? hotelName,
    Expression<String>? address,
    Expression<String>? checkInTime,
    Expression<String>? checkOutTime,
    Expression<String>? phone,
    Expression<String>? confirmationCode,
    Expression<bool>? includesBreakfast,
    Expression<bool>? includesParking,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (tripId != null) 'trip_id': tripId,
      if (userId != null) 'user_id': userId,
      if (cardType != null) 'card_type': cardType,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (schemaVersion != null) 'schema_version': schemaVersion,
      if (isDeleted != null) 'is_deleted': isDeleted,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (hotelName != null) 'hotel_name': hotelName,
      if (address != null) 'address': address,
      if (checkInTime != null) 'check_in_time': checkInTime,
      if (checkOutTime != null) 'check_out_time': checkOutTime,
      if (phone != null) 'phone': phone,
      if (confirmationCode != null) 'confirmation_code': confirmationCode,
      if (includesBreakfast != null) 'includes_breakfast': includesBreakfast,
      if (includesParking != null) 'includes_parking': includesParking,
      if (rowid != null) 'rowid': rowid,
    });
  }

  HotelsTableCompanion copyWith({
    Value<String>? id,
    Value<String>? tripId,
    Value<String>? userId,
    Value<String>? cardType,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<int>? schemaVersion,
    Value<bool>? isDeleted,
    Value<DateTime?>? deletedAt,
    Value<String?>? hotelName,
    Value<String?>? address,
    Value<String?>? checkInTime,
    Value<String?>? checkOutTime,
    Value<String?>? phone,
    Value<String?>? confirmationCode,
    Value<bool?>? includesBreakfast,
    Value<bool?>? includesParking,
    Value<int>? rowid,
  }) {
    return HotelsTableCompanion(
      id: id ?? this.id,
      tripId: tripId ?? this.tripId,
      userId: userId ?? this.userId,
      cardType: cardType ?? this.cardType,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      schemaVersion: schemaVersion ?? this.schemaVersion,
      isDeleted: isDeleted ?? this.isDeleted,
      deletedAt: deletedAt ?? this.deletedAt,
      hotelName: hotelName ?? this.hotelName,
      address: address ?? this.address,
      checkInTime: checkInTime ?? this.checkInTime,
      checkOutTime: checkOutTime ?? this.checkOutTime,
      phone: phone ?? this.phone,
      confirmationCode: confirmationCode ?? this.confirmationCode,
      includesBreakfast: includesBreakfast ?? this.includesBreakfast,
      includesParking: includesParking ?? this.includesParking,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (tripId.present) {
      map['trip_id'] = Variable<String>(tripId.value);
    }
    if (userId.present) {
      map['user_id'] = Variable<String>(userId.value);
    }
    if (cardType.present) {
      map['card_type'] = Variable<String>(cardType.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (schemaVersion.present) {
      map['schema_version'] = Variable<int>(schemaVersion.value);
    }
    if (isDeleted.present) {
      map['is_deleted'] = Variable<bool>(isDeleted.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (hotelName.present) {
      map['hotel_name'] = Variable<String>(hotelName.value);
    }
    if (address.present) {
      map['address'] = Variable<String>(address.value);
    }
    if (checkInTime.present) {
      map['check_in_time'] = Variable<String>(checkInTime.value);
    }
    if (checkOutTime.present) {
      map['check_out_time'] = Variable<String>(checkOutTime.value);
    }
    if (phone.present) {
      map['phone'] = Variable<String>(phone.value);
    }
    if (confirmationCode.present) {
      map['confirmation_code'] = Variable<String>(confirmationCode.value);
    }
    if (includesBreakfast.present) {
      map['includes_breakfast'] = Variable<bool>(includesBreakfast.value);
    }
    if (includesParking.present) {
      map['includes_parking'] = Variable<bool>(includesParking.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('HotelsTableCompanion(')
          ..write('id: $id, ')
          ..write('tripId: $tripId, ')
          ..write('userId: $userId, ')
          ..write('cardType: $cardType, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('schemaVersion: $schemaVersion, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('hotelName: $hotelName, ')
          ..write('address: $address, ')
          ..write('checkInTime: $checkInTime, ')
          ..write('checkOutTime: $checkOutTime, ')
          ..write('phone: $phone, ')
          ..write('confirmationCode: $confirmationCode, ')
          ..write('includesBreakfast: $includesBreakfast, ')
          ..write('includesParking: $includesParking, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SpotsTableTable extends SpotsTable
    with TableInfo<$SpotsTableTable, SpotEntity> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SpotsTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _tripIdMeta = const VerificationMeta('tripId');
  @override
  late final GeneratedColumn<String> tripId = GeneratedColumn<String>(
    'trip_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  @override
  late final GeneratedColumn<String> userId = GeneratedColumn<String>(
    'user_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _cardTypeMeta = const VerificationMeta(
    'cardType',
  );
  @override
  late final GeneratedColumn<String> cardType = GeneratedColumn<String>(
    'card_type',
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
  static const VerificationMeta _schemaVersionMeta = const VerificationMeta(
    'schemaVersion',
  );
  @override
  late final GeneratedColumn<int> schemaVersion = GeneratedColumn<int>(
    'schema_version',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _isDeletedMeta = const VerificationMeta(
    'isDeleted',
  );
  @override
  late final GeneratedColumn<bool> isDeleted = GeneratedColumn<bool>(
    'is_deleted',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_deleted" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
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
  static const VerificationMeta _spotNameMeta = const VerificationMeta(
    'spotName',
  );
  @override
  late final GeneratedColumn<String> spotName = GeneratedColumn<String>(
    'spot_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _addressMeta = const VerificationMeta(
    'address',
  );
  @override
  late final GeneratedColumn<String> address = GeneratedColumn<String>(
    'address',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _categoryMeta = const VerificationMeta(
    'category',
  );
  @override
  late final GeneratedColumn<String> category = GeneratedColumn<String>(
    'category',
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
  static const VerificationMeta _hasVisitedMeta = const VerificationMeta(
    'hasVisited',
  );
  @override
  late final GeneratedColumn<bool> hasVisited = GeneratedColumn<bool>(
    'has_visited',
    aliasedName,
    true,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("has_visited" IN (0, 1))',
    ),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    tripId,
    userId,
    cardType,
    createdAt,
    updatedAt,
    schemaVersion,
    isDeleted,
    deletedAt,
    spotName,
    address,
    category,
    notes,
    hasVisited,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'spots_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<SpotEntity> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('trip_id')) {
      context.handle(
        _tripIdMeta,
        tripId.isAcceptableOrUnknown(data['trip_id']!, _tripIdMeta),
      );
    } else if (isInserting) {
      context.missing(_tripIdMeta);
    }
    if (data.containsKey('user_id')) {
      context.handle(
        _userIdMeta,
        userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta),
      );
    } else if (isInserting) {
      context.missing(_userIdMeta);
    }
    if (data.containsKey('card_type')) {
      context.handle(
        _cardTypeMeta,
        cardType.isAcceptableOrUnknown(data['card_type']!, _cardTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_cardTypeMeta);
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
    if (data.containsKey('schema_version')) {
      context.handle(
        _schemaVersionMeta,
        schemaVersion.isAcceptableOrUnknown(
          data['schema_version']!,
          _schemaVersionMeta,
        ),
      );
    }
    if (data.containsKey('is_deleted')) {
      context.handle(
        _isDeletedMeta,
        isDeleted.isAcceptableOrUnknown(data['is_deleted']!, _isDeletedMeta),
      );
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    if (data.containsKey('spot_name')) {
      context.handle(
        _spotNameMeta,
        spotName.isAcceptableOrUnknown(data['spot_name']!, _spotNameMeta),
      );
    }
    if (data.containsKey('address')) {
      context.handle(
        _addressMeta,
        address.isAcceptableOrUnknown(data['address']!, _addressMeta),
      );
    }
    if (data.containsKey('category')) {
      context.handle(
        _categoryMeta,
        category.isAcceptableOrUnknown(data['category']!, _categoryMeta),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('has_visited')) {
      context.handle(
        _hasVisitedMeta,
        hasVisited.isAcceptableOrUnknown(data['has_visited']!, _hasVisitedMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SpotEntity map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SpotEntity(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      tripId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}trip_id'],
      )!,
      userId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}user_id'],
      )!,
      cardType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}card_type'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      schemaVersion: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}schema_version'],
      )!,
      isDeleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_deleted'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}deleted_at'],
      ),
      spotName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}spot_name'],
      ),
      address: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}address'],
      ),
      category: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}category'],
      ),
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
      hasVisited: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}has_visited'],
      ),
    );
  }

  @override
  $SpotsTableTable createAlias(String alias) {
    return $SpotsTableTable(attachedDatabase, alias);
  }
}

class SpotEntity extends DataClass implements Insertable<SpotEntity> {
  final String id;
  final String tripId;
  final String userId;
  final String cardType;
  final DateTime createdAt;
  final DateTime updatedAt;
  final int schemaVersion;
  final bool isDeleted;
  final DateTime? deletedAt;
  final String? spotName;
  final String? address;
  final String? category;
  final String? notes;
  final bool? hasVisited;
  const SpotEntity({
    required this.id,
    required this.tripId,
    required this.userId,
    required this.cardType,
    required this.createdAt,
    required this.updatedAt,
    required this.schemaVersion,
    required this.isDeleted,
    this.deletedAt,
    this.spotName,
    this.address,
    this.category,
    this.notes,
    this.hasVisited,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['trip_id'] = Variable<String>(tripId);
    map['user_id'] = Variable<String>(userId);
    map['card_type'] = Variable<String>(cardType);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    map['schema_version'] = Variable<int>(schemaVersion);
    map['is_deleted'] = Variable<bool>(isDeleted);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    if (!nullToAbsent || spotName != null) {
      map['spot_name'] = Variable<String>(spotName);
    }
    if (!nullToAbsent || address != null) {
      map['address'] = Variable<String>(address);
    }
    if (!nullToAbsent || category != null) {
      map['category'] = Variable<String>(category);
    }
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    if (!nullToAbsent || hasVisited != null) {
      map['has_visited'] = Variable<bool>(hasVisited);
    }
    return map;
  }

  SpotsTableCompanion toCompanion(bool nullToAbsent) {
    return SpotsTableCompanion(
      id: Value(id),
      tripId: Value(tripId),
      userId: Value(userId),
      cardType: Value(cardType),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      schemaVersion: Value(schemaVersion),
      isDeleted: Value(isDeleted),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      spotName: spotName == null && nullToAbsent
          ? const Value.absent()
          : Value(spotName),
      address: address == null && nullToAbsent
          ? const Value.absent()
          : Value(address),
      category: category == null && nullToAbsent
          ? const Value.absent()
          : Value(category),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
      hasVisited: hasVisited == null && nullToAbsent
          ? const Value.absent()
          : Value(hasVisited),
    );
  }

  factory SpotEntity.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SpotEntity(
      id: serializer.fromJson<String>(json['id']),
      tripId: serializer.fromJson<String>(json['tripId']),
      userId: serializer.fromJson<String>(json['userId']),
      cardType: serializer.fromJson<String>(json['cardType']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      schemaVersion: serializer.fromJson<int>(json['schemaVersion']),
      isDeleted: serializer.fromJson<bool>(json['isDeleted']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
      spotName: serializer.fromJson<String?>(json['spotName']),
      address: serializer.fromJson<String?>(json['address']),
      category: serializer.fromJson<String?>(json['category']),
      notes: serializer.fromJson<String?>(json['notes']),
      hasVisited: serializer.fromJson<bool?>(json['hasVisited']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'tripId': serializer.toJson<String>(tripId),
      'userId': serializer.toJson<String>(userId),
      'cardType': serializer.toJson<String>(cardType),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'schemaVersion': serializer.toJson<int>(schemaVersion),
      'isDeleted': serializer.toJson<bool>(isDeleted),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
      'spotName': serializer.toJson<String?>(spotName),
      'address': serializer.toJson<String?>(address),
      'category': serializer.toJson<String?>(category),
      'notes': serializer.toJson<String?>(notes),
      'hasVisited': serializer.toJson<bool?>(hasVisited),
    };
  }

  SpotEntity copyWith({
    String? id,
    String? tripId,
    String? userId,
    String? cardType,
    DateTime? createdAt,
    DateTime? updatedAt,
    int? schemaVersion,
    bool? isDeleted,
    Value<DateTime?> deletedAt = const Value.absent(),
    Value<String?> spotName = const Value.absent(),
    Value<String?> address = const Value.absent(),
    Value<String?> category = const Value.absent(),
    Value<String?> notes = const Value.absent(),
    Value<bool?> hasVisited = const Value.absent(),
  }) => SpotEntity(
    id: id ?? this.id,
    tripId: tripId ?? this.tripId,
    userId: userId ?? this.userId,
    cardType: cardType ?? this.cardType,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    schemaVersion: schemaVersion ?? this.schemaVersion,
    isDeleted: isDeleted ?? this.isDeleted,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
    spotName: spotName.present ? spotName.value : this.spotName,
    address: address.present ? address.value : this.address,
    category: category.present ? category.value : this.category,
    notes: notes.present ? notes.value : this.notes,
    hasVisited: hasVisited.present ? hasVisited.value : this.hasVisited,
  );
  SpotEntity copyWithCompanion(SpotsTableCompanion data) {
    return SpotEntity(
      id: data.id.present ? data.id.value : this.id,
      tripId: data.tripId.present ? data.tripId.value : this.tripId,
      userId: data.userId.present ? data.userId.value : this.userId,
      cardType: data.cardType.present ? data.cardType.value : this.cardType,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      schemaVersion: data.schemaVersion.present
          ? data.schemaVersion.value
          : this.schemaVersion,
      isDeleted: data.isDeleted.present ? data.isDeleted.value : this.isDeleted,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      spotName: data.spotName.present ? data.spotName.value : this.spotName,
      address: data.address.present ? data.address.value : this.address,
      category: data.category.present ? data.category.value : this.category,
      notes: data.notes.present ? data.notes.value : this.notes,
      hasVisited: data.hasVisited.present
          ? data.hasVisited.value
          : this.hasVisited,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SpotEntity(')
          ..write('id: $id, ')
          ..write('tripId: $tripId, ')
          ..write('userId: $userId, ')
          ..write('cardType: $cardType, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('schemaVersion: $schemaVersion, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('spotName: $spotName, ')
          ..write('address: $address, ')
          ..write('category: $category, ')
          ..write('notes: $notes, ')
          ..write('hasVisited: $hasVisited')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    tripId,
    userId,
    cardType,
    createdAt,
    updatedAt,
    schemaVersion,
    isDeleted,
    deletedAt,
    spotName,
    address,
    category,
    notes,
    hasVisited,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SpotEntity &&
          other.id == this.id &&
          other.tripId == this.tripId &&
          other.userId == this.userId &&
          other.cardType == this.cardType &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.schemaVersion == this.schemaVersion &&
          other.isDeleted == this.isDeleted &&
          other.deletedAt == this.deletedAt &&
          other.spotName == this.spotName &&
          other.address == this.address &&
          other.category == this.category &&
          other.notes == this.notes &&
          other.hasVisited == this.hasVisited);
}

class SpotsTableCompanion extends UpdateCompanion<SpotEntity> {
  final Value<String> id;
  final Value<String> tripId;
  final Value<String> userId;
  final Value<String> cardType;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<int> schemaVersion;
  final Value<bool> isDeleted;
  final Value<DateTime?> deletedAt;
  final Value<String?> spotName;
  final Value<String?> address;
  final Value<String?> category;
  final Value<String?> notes;
  final Value<bool?> hasVisited;
  final Value<int> rowid;
  const SpotsTableCompanion({
    this.id = const Value.absent(),
    this.tripId = const Value.absent(),
    this.userId = const Value.absent(),
    this.cardType = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.schemaVersion = const Value.absent(),
    this.isDeleted = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.spotName = const Value.absent(),
    this.address = const Value.absent(),
    this.category = const Value.absent(),
    this.notes = const Value.absent(),
    this.hasVisited = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SpotsTableCompanion.insert({
    required String id,
    required String tripId,
    required String userId,
    required String cardType,
    required DateTime createdAt,
    required DateTime updatedAt,
    this.schemaVersion = const Value.absent(),
    this.isDeleted = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.spotName = const Value.absent(),
    this.address = const Value.absent(),
    this.category = const Value.absent(),
    this.notes = const Value.absent(),
    this.hasVisited = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       tripId = Value(tripId),
       userId = Value(userId),
       cardType = Value(cardType),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<SpotEntity> custom({
    Expression<String>? id,
    Expression<String>? tripId,
    Expression<String>? userId,
    Expression<String>? cardType,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? schemaVersion,
    Expression<bool>? isDeleted,
    Expression<DateTime>? deletedAt,
    Expression<String>? spotName,
    Expression<String>? address,
    Expression<String>? category,
    Expression<String>? notes,
    Expression<bool>? hasVisited,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (tripId != null) 'trip_id': tripId,
      if (userId != null) 'user_id': userId,
      if (cardType != null) 'card_type': cardType,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (schemaVersion != null) 'schema_version': schemaVersion,
      if (isDeleted != null) 'is_deleted': isDeleted,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (spotName != null) 'spot_name': spotName,
      if (address != null) 'address': address,
      if (category != null) 'category': category,
      if (notes != null) 'notes': notes,
      if (hasVisited != null) 'has_visited': hasVisited,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SpotsTableCompanion copyWith({
    Value<String>? id,
    Value<String>? tripId,
    Value<String>? userId,
    Value<String>? cardType,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<int>? schemaVersion,
    Value<bool>? isDeleted,
    Value<DateTime?>? deletedAt,
    Value<String?>? spotName,
    Value<String?>? address,
    Value<String?>? category,
    Value<String?>? notes,
    Value<bool?>? hasVisited,
    Value<int>? rowid,
  }) {
    return SpotsTableCompanion(
      id: id ?? this.id,
      tripId: tripId ?? this.tripId,
      userId: userId ?? this.userId,
      cardType: cardType ?? this.cardType,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      schemaVersion: schemaVersion ?? this.schemaVersion,
      isDeleted: isDeleted ?? this.isDeleted,
      deletedAt: deletedAt ?? this.deletedAt,
      spotName: spotName ?? this.spotName,
      address: address ?? this.address,
      category: category ?? this.category,
      notes: notes ?? this.notes,
      hasVisited: hasVisited ?? this.hasVisited,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (tripId.present) {
      map['trip_id'] = Variable<String>(tripId.value);
    }
    if (userId.present) {
      map['user_id'] = Variable<String>(userId.value);
    }
    if (cardType.present) {
      map['card_type'] = Variable<String>(cardType.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (schemaVersion.present) {
      map['schema_version'] = Variable<int>(schemaVersion.value);
    }
    if (isDeleted.present) {
      map['is_deleted'] = Variable<bool>(isDeleted.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (spotName.present) {
      map['spot_name'] = Variable<String>(spotName.value);
    }
    if (address.present) {
      map['address'] = Variable<String>(address.value);
    }
    if (category.present) {
      map['category'] = Variable<String>(category.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (hasVisited.present) {
      map['has_visited'] = Variable<bool>(hasVisited.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SpotsTableCompanion(')
          ..write('id: $id, ')
          ..write('tripId: $tripId, ')
          ..write('userId: $userId, ')
          ..write('cardType: $cardType, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('schemaVersion: $schemaVersion, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('spotName: $spotName, ')
          ..write('address: $address, ')
          ..write('category: $category, ')
          ..write('notes: $notes, ')
          ..write('hasVisited: $hasVisited, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $CardImagesTableTable extends CardImagesTable
    with TableInfo<$CardImagesTableTable, CardImageEntity> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CardImagesTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _cardIdMeta = const VerificationMeta('cardId');
  @override
  late final GeneratedColumn<String> cardId = GeneratedColumn<String>(
    'card_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _relPathMeta = const VerificationMeta(
    'relPath',
  );
  @override
  late final GeneratedColumn<String> relPath = GeneratedColumn<String>(
    'rel_path',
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
  List<GeneratedColumn> get $columns => [cardId, relPath, createdAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'card_images_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<CardImageEntity> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('card_id')) {
      context.handle(
        _cardIdMeta,
        cardId.isAcceptableOrUnknown(data['card_id']!, _cardIdMeta),
      );
    } else if (isInserting) {
      context.missing(_cardIdMeta);
    }
    if (data.containsKey('rel_path')) {
      context.handle(
        _relPathMeta,
        relPath.isAcceptableOrUnknown(data['rel_path']!, _relPathMeta),
      );
    } else if (isInserting) {
      context.missing(_relPathMeta);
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
  Set<GeneratedColumn> get $primaryKey => {cardId, relPath};
  @override
  CardImageEntity map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CardImageEntity(
      cardId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}card_id'],
      )!,
      relPath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}rel_path'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $CardImagesTableTable createAlias(String alias) {
    return $CardImagesTableTable(attachedDatabase, alias);
  }
}

class CardImageEntity extends DataClass implements Insertable<CardImageEntity> {
  final String cardId;
  final String relPath;
  final DateTime createdAt;
  const CardImageEntity({
    required this.cardId,
    required this.relPath,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['card_id'] = Variable<String>(cardId);
    map['rel_path'] = Variable<String>(relPath);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  CardImagesTableCompanion toCompanion(bool nullToAbsent) {
    return CardImagesTableCompanion(
      cardId: Value(cardId),
      relPath: Value(relPath),
      createdAt: Value(createdAt),
    );
  }

  factory CardImageEntity.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CardImageEntity(
      cardId: serializer.fromJson<String>(json['cardId']),
      relPath: serializer.fromJson<String>(json['relPath']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'cardId': serializer.toJson<String>(cardId),
      'relPath': serializer.toJson<String>(relPath),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  CardImageEntity copyWith({
    String? cardId,
    String? relPath,
    DateTime? createdAt,
  }) => CardImageEntity(
    cardId: cardId ?? this.cardId,
    relPath: relPath ?? this.relPath,
    createdAt: createdAt ?? this.createdAt,
  );
  CardImageEntity copyWithCompanion(CardImagesTableCompanion data) {
    return CardImageEntity(
      cardId: data.cardId.present ? data.cardId.value : this.cardId,
      relPath: data.relPath.present ? data.relPath.value : this.relPath,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CardImageEntity(')
          ..write('cardId: $cardId, ')
          ..write('relPath: $relPath, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(cardId, relPath, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CardImageEntity &&
          other.cardId == this.cardId &&
          other.relPath == this.relPath &&
          other.createdAt == this.createdAt);
}

class CardImagesTableCompanion extends UpdateCompanion<CardImageEntity> {
  final Value<String> cardId;
  final Value<String> relPath;
  final Value<DateTime> createdAt;
  final Value<int> rowid;
  const CardImagesTableCompanion({
    this.cardId = const Value.absent(),
    this.relPath = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CardImagesTableCompanion.insert({
    required String cardId,
    required String relPath,
    required DateTime createdAt,
    this.rowid = const Value.absent(),
  }) : cardId = Value(cardId),
       relPath = Value(relPath),
       createdAt = Value(createdAt);
  static Insertable<CardImageEntity> custom({
    Expression<String>? cardId,
    Expression<String>? relPath,
    Expression<DateTime>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (cardId != null) 'card_id': cardId,
      if (relPath != null) 'rel_path': relPath,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CardImagesTableCompanion copyWith({
    Value<String>? cardId,
    Value<String>? relPath,
    Value<DateTime>? createdAt,
    Value<int>? rowid,
  }) {
    return CardImagesTableCompanion(
      cardId: cardId ?? this.cardId,
      relPath: relPath ?? this.relPath,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (cardId.present) {
      map['card_id'] = Variable<String>(cardId.value);
    }
    if (relPath.present) {
      map['rel_path'] = Variable<String>(relPath.value);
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
    return (StringBuffer('CardImagesTableCompanion(')
          ..write('cardId: $cardId, ')
          ..write('relPath: $relPath, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $TripsTableTable tripsTable = $TripsTableTable(this);
  late final $FlightsTableTable flightsTable = $FlightsTableTable(this);
  late final $ParkingTableTable parkingTable = $ParkingTableTable(this);
  late final $CarRentalsTableTable carRentalsTable = $CarRentalsTableTable(
    this,
  );
  late final $HotelsTableTable hotelsTable = $HotelsTableTable(this);
  late final $SpotsTableTable spotsTable = $SpotsTableTable(this);
  late final $CardImagesTableTable cardImagesTable = $CardImagesTableTable(
    this,
  );
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    tripsTable,
    flightsTable,
    parkingTable,
    carRentalsTable,
    hotelsTable,
    spotsTable,
    cardImagesTable,
  ];
}

typedef $$TripsTableTableCreateCompanionBuilder =
    TripsTableCompanion Function({
      required String tripId,
      required String userId,
      required String cardType,
      required DateTime createdAt,
      required DateTime updatedAt,
      Value<int> schemaVersion,
      Value<bool> isDeleted,
      Value<DateTime?> deletedAt,
      Value<String?> name,
      Value<String?> nameMeta,
      Value<String?> destination,
      Value<String?> destinationMeta,
      Value<String?> departureTime,
      Value<String?> departureTimeMeta,
      Value<String?> arrivalTime,
      Value<String?> arrivalTimeMeta,
      Value<String?> checklist,
      Value<int> rowid,
    });
typedef $$TripsTableTableUpdateCompanionBuilder =
    TripsTableCompanion Function({
      Value<String> tripId,
      Value<String> userId,
      Value<String> cardType,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<int> schemaVersion,
      Value<bool> isDeleted,
      Value<DateTime?> deletedAt,
      Value<String?> name,
      Value<String?> nameMeta,
      Value<String?> destination,
      Value<String?> destinationMeta,
      Value<String?> departureTime,
      Value<String?> departureTimeMeta,
      Value<String?> arrivalTime,
      Value<String?> arrivalTimeMeta,
      Value<String?> checklist,
      Value<int> rowid,
    });

class $$TripsTableTableFilterComposer
    extends Composer<_$AppDatabase, $TripsTableTable> {
  $$TripsTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get tripId => $composableBuilder(
    column: $table.tripId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get cardType => $composableBuilder(
    column: $table.cardType,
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

  ColumnFilters<int> get schemaVersion => $composableBuilder(
    column: $table.schemaVersion,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nameMeta => $composableBuilder(
    column: $table.nameMeta,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get destination => $composableBuilder(
    column: $table.destination,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get destinationMeta => $composableBuilder(
    column: $table.destinationMeta,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get departureTime => $composableBuilder(
    column: $table.departureTime,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get departureTimeMeta => $composableBuilder(
    column: $table.departureTimeMeta,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get arrivalTime => $composableBuilder(
    column: $table.arrivalTime,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get arrivalTimeMeta => $composableBuilder(
    column: $table.arrivalTimeMeta,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get checklist => $composableBuilder(
    column: $table.checklist,
    builder: (column) => ColumnFilters(column),
  );
}

class $$TripsTableTableOrderingComposer
    extends Composer<_$AppDatabase, $TripsTableTable> {
  $$TripsTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get tripId => $composableBuilder(
    column: $table.tripId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get cardType => $composableBuilder(
    column: $table.cardType,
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

  ColumnOrderings<int> get schemaVersion => $composableBuilder(
    column: $table.schemaVersion,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nameMeta => $composableBuilder(
    column: $table.nameMeta,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get destination => $composableBuilder(
    column: $table.destination,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get destinationMeta => $composableBuilder(
    column: $table.destinationMeta,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get departureTime => $composableBuilder(
    column: $table.departureTime,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get departureTimeMeta => $composableBuilder(
    column: $table.departureTimeMeta,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get arrivalTime => $composableBuilder(
    column: $table.arrivalTime,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get arrivalTimeMeta => $composableBuilder(
    column: $table.arrivalTimeMeta,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get checklist => $composableBuilder(
    column: $table.checklist,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$TripsTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $TripsTableTable> {
  $$TripsTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get tripId =>
      $composableBuilder(column: $table.tripId, builder: (column) => column);

  GeneratedColumn<String> get userId =>
      $composableBuilder(column: $table.userId, builder: (column) => column);

  GeneratedColumn<String> get cardType =>
      $composableBuilder(column: $table.cardType, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<int> get schemaVersion => $composableBuilder(
    column: $table.schemaVersion,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isDeleted =>
      $composableBuilder(column: $table.isDeleted, builder: (column) => column);

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get nameMeta =>
      $composableBuilder(column: $table.nameMeta, builder: (column) => column);

  GeneratedColumn<String> get destination => $composableBuilder(
    column: $table.destination,
    builder: (column) => column,
  );

  GeneratedColumn<String> get destinationMeta => $composableBuilder(
    column: $table.destinationMeta,
    builder: (column) => column,
  );

  GeneratedColumn<String> get departureTime => $composableBuilder(
    column: $table.departureTime,
    builder: (column) => column,
  );

  GeneratedColumn<String> get departureTimeMeta => $composableBuilder(
    column: $table.departureTimeMeta,
    builder: (column) => column,
  );

  GeneratedColumn<String> get arrivalTime => $composableBuilder(
    column: $table.arrivalTime,
    builder: (column) => column,
  );

  GeneratedColumn<String> get arrivalTimeMeta => $composableBuilder(
    column: $table.arrivalTimeMeta,
    builder: (column) => column,
  );

  GeneratedColumn<String> get checklist =>
      $composableBuilder(column: $table.checklist, builder: (column) => column);
}

class $$TripsTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $TripsTableTable,
          TripEntity,
          $$TripsTableTableFilterComposer,
          $$TripsTableTableOrderingComposer,
          $$TripsTableTableAnnotationComposer,
          $$TripsTableTableCreateCompanionBuilder,
          $$TripsTableTableUpdateCompanionBuilder,
          (
            TripEntity,
            BaseReferences<_$AppDatabase, $TripsTableTable, TripEntity>,
          ),
          TripEntity,
          PrefetchHooks Function()
        > {
  $$TripsTableTableTableManager(_$AppDatabase db, $TripsTableTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TripsTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TripsTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TripsTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> tripId = const Value.absent(),
                Value<String> userId = const Value.absent(),
                Value<String> cardType = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> schemaVersion = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<String?> name = const Value.absent(),
                Value<String?> nameMeta = const Value.absent(),
                Value<String?> destination = const Value.absent(),
                Value<String?> destinationMeta = const Value.absent(),
                Value<String?> departureTime = const Value.absent(),
                Value<String?> departureTimeMeta = const Value.absent(),
                Value<String?> arrivalTime = const Value.absent(),
                Value<String?> arrivalTimeMeta = const Value.absent(),
                Value<String?> checklist = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TripsTableCompanion(
                tripId: tripId,
                userId: userId,
                cardType: cardType,
                createdAt: createdAt,
                updatedAt: updatedAt,
                schemaVersion: schemaVersion,
                isDeleted: isDeleted,
                deletedAt: deletedAt,
                name: name,
                nameMeta: nameMeta,
                destination: destination,
                destinationMeta: destinationMeta,
                departureTime: departureTime,
                departureTimeMeta: departureTimeMeta,
                arrivalTime: arrivalTime,
                arrivalTimeMeta: arrivalTimeMeta,
                checklist: checklist,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String tripId,
                required String userId,
                required String cardType,
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<int> schemaVersion = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<String?> name = const Value.absent(),
                Value<String?> nameMeta = const Value.absent(),
                Value<String?> destination = const Value.absent(),
                Value<String?> destinationMeta = const Value.absent(),
                Value<String?> departureTime = const Value.absent(),
                Value<String?> departureTimeMeta = const Value.absent(),
                Value<String?> arrivalTime = const Value.absent(),
                Value<String?> arrivalTimeMeta = const Value.absent(),
                Value<String?> checklist = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TripsTableCompanion.insert(
                tripId: tripId,
                userId: userId,
                cardType: cardType,
                createdAt: createdAt,
                updatedAt: updatedAt,
                schemaVersion: schemaVersion,
                isDeleted: isDeleted,
                deletedAt: deletedAt,
                name: name,
                nameMeta: nameMeta,
                destination: destination,
                destinationMeta: destinationMeta,
                departureTime: departureTime,
                departureTimeMeta: departureTimeMeta,
                arrivalTime: arrivalTime,
                arrivalTimeMeta: arrivalTimeMeta,
                checklist: checklist,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$TripsTableTable, TripEntity>(table),
                  BaseReferences<_$AppDatabase, $TripsTableTable, TripEntity>(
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

typedef $$TripsTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $TripsTableTable,
      TripEntity,
      $$TripsTableTableFilterComposer,
      $$TripsTableTableOrderingComposer,
      $$TripsTableTableAnnotationComposer,
      $$TripsTableTableCreateCompanionBuilder,
      $$TripsTableTableUpdateCompanionBuilder,
      (TripEntity, BaseReferences<_$AppDatabase, $TripsTableTable, TripEntity>),
      TripEntity,
      PrefetchHooks Function()
    >;
typedef $$FlightsTableTableCreateCompanionBuilder =
    FlightsTableCompanion Function({
      required String id,
      required String tripId,
      required String userId,
      required String cardType,
      required DateTime createdAt,
      required DateTime updatedAt,
      Value<int> schemaVersion,
      Value<bool> isDeleted,
      Value<DateTime?> deletedAt,
      Value<String?> direction,
      Value<String?> airline,
      Value<String?> flightNumber,
      Value<String?> confirmationCode,
      Value<String?> departureAirport,
      Value<String?> terminal,
      Value<String?> gate,
      Value<String?> scheduledDeparture,
      Value<String?> arrivalAirport,
      Value<String?> scheduledArrival,
      Value<String?> seat,
      Value<String?> boardingGroup,
      Value<bool?> hasCheckedBag,
      Value<String?> passengerNames,
      Value<int> rowid,
    });
typedef $$FlightsTableTableUpdateCompanionBuilder =
    FlightsTableCompanion Function({
      Value<String> id,
      Value<String> tripId,
      Value<String> userId,
      Value<String> cardType,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<int> schemaVersion,
      Value<bool> isDeleted,
      Value<DateTime?> deletedAt,
      Value<String?> direction,
      Value<String?> airline,
      Value<String?> flightNumber,
      Value<String?> confirmationCode,
      Value<String?> departureAirport,
      Value<String?> terminal,
      Value<String?> gate,
      Value<String?> scheduledDeparture,
      Value<String?> arrivalAirport,
      Value<String?> scheduledArrival,
      Value<String?> seat,
      Value<String?> boardingGroup,
      Value<bool?> hasCheckedBag,
      Value<String?> passengerNames,
      Value<int> rowid,
    });

class $$FlightsTableTableFilterComposer
    extends Composer<_$AppDatabase, $FlightsTableTable> {
  $$FlightsTableTableFilterComposer({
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

  ColumnFilters<String> get tripId => $composableBuilder(
    column: $table.tripId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get cardType => $composableBuilder(
    column: $table.cardType,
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

  ColumnFilters<int> get schemaVersion => $composableBuilder(
    column: $table.schemaVersion,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get direction => $composableBuilder(
    column: $table.direction,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get airline => $composableBuilder(
    column: $table.airline,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get flightNumber => $composableBuilder(
    column: $table.flightNumber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get confirmationCode => $composableBuilder(
    column: $table.confirmationCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get departureAirport => $composableBuilder(
    column: $table.departureAirport,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get terminal => $composableBuilder(
    column: $table.terminal,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get gate => $composableBuilder(
    column: $table.gate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get scheduledDeparture => $composableBuilder(
    column: $table.scheduledDeparture,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get arrivalAirport => $composableBuilder(
    column: $table.arrivalAirport,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get scheduledArrival => $composableBuilder(
    column: $table.scheduledArrival,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get seat => $composableBuilder(
    column: $table.seat,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get boardingGroup => $composableBuilder(
    column: $table.boardingGroup,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get hasCheckedBag => $composableBuilder(
    column: $table.hasCheckedBag,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get passengerNames => $composableBuilder(
    column: $table.passengerNames,
    builder: (column) => ColumnFilters(column),
  );
}

class $$FlightsTableTableOrderingComposer
    extends Composer<_$AppDatabase, $FlightsTableTable> {
  $$FlightsTableTableOrderingComposer({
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

  ColumnOrderings<String> get tripId => $composableBuilder(
    column: $table.tripId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get cardType => $composableBuilder(
    column: $table.cardType,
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

  ColumnOrderings<int> get schemaVersion => $composableBuilder(
    column: $table.schemaVersion,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get direction => $composableBuilder(
    column: $table.direction,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get airline => $composableBuilder(
    column: $table.airline,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get flightNumber => $composableBuilder(
    column: $table.flightNumber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get confirmationCode => $composableBuilder(
    column: $table.confirmationCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get departureAirport => $composableBuilder(
    column: $table.departureAirport,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get terminal => $composableBuilder(
    column: $table.terminal,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get gate => $composableBuilder(
    column: $table.gate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get scheduledDeparture => $composableBuilder(
    column: $table.scheduledDeparture,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get arrivalAirport => $composableBuilder(
    column: $table.arrivalAirport,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get scheduledArrival => $composableBuilder(
    column: $table.scheduledArrival,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get seat => $composableBuilder(
    column: $table.seat,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get boardingGroup => $composableBuilder(
    column: $table.boardingGroup,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get hasCheckedBag => $composableBuilder(
    column: $table.hasCheckedBag,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get passengerNames => $composableBuilder(
    column: $table.passengerNames,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$FlightsTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $FlightsTableTable> {
  $$FlightsTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get tripId =>
      $composableBuilder(column: $table.tripId, builder: (column) => column);

  GeneratedColumn<String> get userId =>
      $composableBuilder(column: $table.userId, builder: (column) => column);

  GeneratedColumn<String> get cardType =>
      $composableBuilder(column: $table.cardType, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<int> get schemaVersion => $composableBuilder(
    column: $table.schemaVersion,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isDeleted =>
      $composableBuilder(column: $table.isDeleted, builder: (column) => column);

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<String> get direction =>
      $composableBuilder(column: $table.direction, builder: (column) => column);

  GeneratedColumn<String> get airline =>
      $composableBuilder(column: $table.airline, builder: (column) => column);

  GeneratedColumn<String> get flightNumber => $composableBuilder(
    column: $table.flightNumber,
    builder: (column) => column,
  );

  GeneratedColumn<String> get confirmationCode => $composableBuilder(
    column: $table.confirmationCode,
    builder: (column) => column,
  );

  GeneratedColumn<String> get departureAirport => $composableBuilder(
    column: $table.departureAirport,
    builder: (column) => column,
  );

  GeneratedColumn<String> get terminal =>
      $composableBuilder(column: $table.terminal, builder: (column) => column);

  GeneratedColumn<String> get gate =>
      $composableBuilder(column: $table.gate, builder: (column) => column);

  GeneratedColumn<String> get scheduledDeparture => $composableBuilder(
    column: $table.scheduledDeparture,
    builder: (column) => column,
  );

  GeneratedColumn<String> get arrivalAirport => $composableBuilder(
    column: $table.arrivalAirport,
    builder: (column) => column,
  );

  GeneratedColumn<String> get scheduledArrival => $composableBuilder(
    column: $table.scheduledArrival,
    builder: (column) => column,
  );

  GeneratedColumn<String> get seat =>
      $composableBuilder(column: $table.seat, builder: (column) => column);

  GeneratedColumn<String> get boardingGroup => $composableBuilder(
    column: $table.boardingGroup,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get hasCheckedBag => $composableBuilder(
    column: $table.hasCheckedBag,
    builder: (column) => column,
  );

  GeneratedColumn<String> get passengerNames => $composableBuilder(
    column: $table.passengerNames,
    builder: (column) => column,
  );
}

class $$FlightsTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $FlightsTableTable,
          FlightEntity,
          $$FlightsTableTableFilterComposer,
          $$FlightsTableTableOrderingComposer,
          $$FlightsTableTableAnnotationComposer,
          $$FlightsTableTableCreateCompanionBuilder,
          $$FlightsTableTableUpdateCompanionBuilder,
          (
            FlightEntity,
            BaseReferences<_$AppDatabase, $FlightsTableTable, FlightEntity>,
          ),
          FlightEntity,
          PrefetchHooks Function()
        > {
  $$FlightsTableTableTableManager(_$AppDatabase db, $FlightsTableTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$FlightsTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$FlightsTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$FlightsTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> tripId = const Value.absent(),
                Value<String> userId = const Value.absent(),
                Value<String> cardType = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> schemaVersion = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<String?> direction = const Value.absent(),
                Value<String?> airline = const Value.absent(),
                Value<String?> flightNumber = const Value.absent(),
                Value<String?> confirmationCode = const Value.absent(),
                Value<String?> departureAirport = const Value.absent(),
                Value<String?> terminal = const Value.absent(),
                Value<String?> gate = const Value.absent(),
                Value<String?> scheduledDeparture = const Value.absent(),
                Value<String?> arrivalAirport = const Value.absent(),
                Value<String?> scheduledArrival = const Value.absent(),
                Value<String?> seat = const Value.absent(),
                Value<String?> boardingGroup = const Value.absent(),
                Value<bool?> hasCheckedBag = const Value.absent(),
                Value<String?> passengerNames = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => FlightsTableCompanion(
                id: id,
                tripId: tripId,
                userId: userId,
                cardType: cardType,
                createdAt: createdAt,
                updatedAt: updatedAt,
                schemaVersion: schemaVersion,
                isDeleted: isDeleted,
                deletedAt: deletedAt,
                direction: direction,
                airline: airline,
                flightNumber: flightNumber,
                confirmationCode: confirmationCode,
                departureAirport: departureAirport,
                terminal: terminal,
                gate: gate,
                scheduledDeparture: scheduledDeparture,
                arrivalAirport: arrivalAirport,
                scheduledArrival: scheduledArrival,
                seat: seat,
                boardingGroup: boardingGroup,
                hasCheckedBag: hasCheckedBag,
                passengerNames: passengerNames,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String tripId,
                required String userId,
                required String cardType,
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<int> schemaVersion = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<String?> direction = const Value.absent(),
                Value<String?> airline = const Value.absent(),
                Value<String?> flightNumber = const Value.absent(),
                Value<String?> confirmationCode = const Value.absent(),
                Value<String?> departureAirport = const Value.absent(),
                Value<String?> terminal = const Value.absent(),
                Value<String?> gate = const Value.absent(),
                Value<String?> scheduledDeparture = const Value.absent(),
                Value<String?> arrivalAirport = const Value.absent(),
                Value<String?> scheduledArrival = const Value.absent(),
                Value<String?> seat = const Value.absent(),
                Value<String?> boardingGroup = const Value.absent(),
                Value<bool?> hasCheckedBag = const Value.absent(),
                Value<String?> passengerNames = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => FlightsTableCompanion.insert(
                id: id,
                tripId: tripId,
                userId: userId,
                cardType: cardType,
                createdAt: createdAt,
                updatedAt: updatedAt,
                schemaVersion: schemaVersion,
                isDeleted: isDeleted,
                deletedAt: deletedAt,
                direction: direction,
                airline: airline,
                flightNumber: flightNumber,
                confirmationCode: confirmationCode,
                departureAirport: departureAirport,
                terminal: terminal,
                gate: gate,
                scheduledDeparture: scheduledDeparture,
                arrivalAirport: arrivalAirport,
                scheduledArrival: scheduledArrival,
                seat: seat,
                boardingGroup: boardingGroup,
                hasCheckedBag: hasCheckedBag,
                passengerNames: passengerNames,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$FlightsTableTable, FlightEntity>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $FlightsTableTable,
                    FlightEntity
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$FlightsTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $FlightsTableTable,
      FlightEntity,
      $$FlightsTableTableFilterComposer,
      $$FlightsTableTableOrderingComposer,
      $$FlightsTableTableAnnotationComposer,
      $$FlightsTableTableCreateCompanionBuilder,
      $$FlightsTableTableUpdateCompanionBuilder,
      (
        FlightEntity,
        BaseReferences<_$AppDatabase, $FlightsTableTable, FlightEntity>,
      ),
      FlightEntity,
      PrefetchHooks Function()
    >;
typedef $$ParkingTableTableCreateCompanionBuilder =
    ParkingTableCompanion Function({
      required String id,
      required String tripId,
      required String userId,
      required String cardType,
      required DateTime createdAt,
      required DateTime updatedAt,
      Value<int> schemaVersion,
      Value<bool> isDeleted,
      Value<DateTime?> deletedAt,
      Value<String?> lotName,
      Value<String?> address,
      Value<String?> spotNumber,
      Value<String?> landmark,
      Value<String?> entryTime,
      Value<String?> exitTime,
      Value<double?> dailyRate,
      Value<bool?> hasShuttle,
      Value<String?> shuttleFrequency,
      Value<bool?> needsPhoneReservation,
      Value<String?> shuttlePhone,
      Value<int> rowid,
    });
typedef $$ParkingTableTableUpdateCompanionBuilder =
    ParkingTableCompanion Function({
      Value<String> id,
      Value<String> tripId,
      Value<String> userId,
      Value<String> cardType,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<int> schemaVersion,
      Value<bool> isDeleted,
      Value<DateTime?> deletedAt,
      Value<String?> lotName,
      Value<String?> address,
      Value<String?> spotNumber,
      Value<String?> landmark,
      Value<String?> entryTime,
      Value<String?> exitTime,
      Value<double?> dailyRate,
      Value<bool?> hasShuttle,
      Value<String?> shuttleFrequency,
      Value<bool?> needsPhoneReservation,
      Value<String?> shuttlePhone,
      Value<int> rowid,
    });

class $$ParkingTableTableFilterComposer
    extends Composer<_$AppDatabase, $ParkingTableTable> {
  $$ParkingTableTableFilterComposer({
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

  ColumnFilters<String> get tripId => $composableBuilder(
    column: $table.tripId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get cardType => $composableBuilder(
    column: $table.cardType,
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

  ColumnFilters<int> get schemaVersion => $composableBuilder(
    column: $table.schemaVersion,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get lotName => $composableBuilder(
    column: $table.lotName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get address => $composableBuilder(
    column: $table.address,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get spotNumber => $composableBuilder(
    column: $table.spotNumber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get landmark => $composableBuilder(
    column: $table.landmark,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get entryTime => $composableBuilder(
    column: $table.entryTime,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get exitTime => $composableBuilder(
    column: $table.exitTime,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get dailyRate => $composableBuilder(
    column: $table.dailyRate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get hasShuttle => $composableBuilder(
    column: $table.hasShuttle,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get shuttleFrequency => $composableBuilder(
    column: $table.shuttleFrequency,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get needsPhoneReservation => $composableBuilder(
    column: $table.needsPhoneReservation,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get shuttlePhone => $composableBuilder(
    column: $table.shuttlePhone,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ParkingTableTableOrderingComposer
    extends Composer<_$AppDatabase, $ParkingTableTable> {
  $$ParkingTableTableOrderingComposer({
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

  ColumnOrderings<String> get tripId => $composableBuilder(
    column: $table.tripId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get cardType => $composableBuilder(
    column: $table.cardType,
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

  ColumnOrderings<int> get schemaVersion => $composableBuilder(
    column: $table.schemaVersion,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get lotName => $composableBuilder(
    column: $table.lotName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get address => $composableBuilder(
    column: $table.address,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get spotNumber => $composableBuilder(
    column: $table.spotNumber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get landmark => $composableBuilder(
    column: $table.landmark,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get entryTime => $composableBuilder(
    column: $table.entryTime,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get exitTime => $composableBuilder(
    column: $table.exitTime,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get dailyRate => $composableBuilder(
    column: $table.dailyRate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get hasShuttle => $composableBuilder(
    column: $table.hasShuttle,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get shuttleFrequency => $composableBuilder(
    column: $table.shuttleFrequency,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get needsPhoneReservation => $composableBuilder(
    column: $table.needsPhoneReservation,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get shuttlePhone => $composableBuilder(
    column: $table.shuttlePhone,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ParkingTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $ParkingTableTable> {
  $$ParkingTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get tripId =>
      $composableBuilder(column: $table.tripId, builder: (column) => column);

  GeneratedColumn<String> get userId =>
      $composableBuilder(column: $table.userId, builder: (column) => column);

  GeneratedColumn<String> get cardType =>
      $composableBuilder(column: $table.cardType, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<int> get schemaVersion => $composableBuilder(
    column: $table.schemaVersion,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isDeleted =>
      $composableBuilder(column: $table.isDeleted, builder: (column) => column);

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<String> get lotName =>
      $composableBuilder(column: $table.lotName, builder: (column) => column);

  GeneratedColumn<String> get address =>
      $composableBuilder(column: $table.address, builder: (column) => column);

  GeneratedColumn<String> get spotNumber => $composableBuilder(
    column: $table.spotNumber,
    builder: (column) => column,
  );

  GeneratedColumn<String> get landmark =>
      $composableBuilder(column: $table.landmark, builder: (column) => column);

  GeneratedColumn<String> get entryTime =>
      $composableBuilder(column: $table.entryTime, builder: (column) => column);

  GeneratedColumn<String> get exitTime =>
      $composableBuilder(column: $table.exitTime, builder: (column) => column);

  GeneratedColumn<double> get dailyRate =>
      $composableBuilder(column: $table.dailyRate, builder: (column) => column);

  GeneratedColumn<bool> get hasShuttle => $composableBuilder(
    column: $table.hasShuttle,
    builder: (column) => column,
  );

  GeneratedColumn<String> get shuttleFrequency => $composableBuilder(
    column: $table.shuttleFrequency,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get needsPhoneReservation => $composableBuilder(
    column: $table.needsPhoneReservation,
    builder: (column) => column,
  );

  GeneratedColumn<String> get shuttlePhone => $composableBuilder(
    column: $table.shuttlePhone,
    builder: (column) => column,
  );
}

class $$ParkingTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ParkingTableTable,
          ParkingEntity,
          $$ParkingTableTableFilterComposer,
          $$ParkingTableTableOrderingComposer,
          $$ParkingTableTableAnnotationComposer,
          $$ParkingTableTableCreateCompanionBuilder,
          $$ParkingTableTableUpdateCompanionBuilder,
          (
            ParkingEntity,
            BaseReferences<_$AppDatabase, $ParkingTableTable, ParkingEntity>,
          ),
          ParkingEntity,
          PrefetchHooks Function()
        > {
  $$ParkingTableTableTableManager(_$AppDatabase db, $ParkingTableTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ParkingTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ParkingTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ParkingTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> tripId = const Value.absent(),
                Value<String> userId = const Value.absent(),
                Value<String> cardType = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> schemaVersion = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<String?> lotName = const Value.absent(),
                Value<String?> address = const Value.absent(),
                Value<String?> spotNumber = const Value.absent(),
                Value<String?> landmark = const Value.absent(),
                Value<String?> entryTime = const Value.absent(),
                Value<String?> exitTime = const Value.absent(),
                Value<double?> dailyRate = const Value.absent(),
                Value<bool?> hasShuttle = const Value.absent(),
                Value<String?> shuttleFrequency = const Value.absent(),
                Value<bool?> needsPhoneReservation = const Value.absent(),
                Value<String?> shuttlePhone = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ParkingTableCompanion(
                id: id,
                tripId: tripId,
                userId: userId,
                cardType: cardType,
                createdAt: createdAt,
                updatedAt: updatedAt,
                schemaVersion: schemaVersion,
                isDeleted: isDeleted,
                deletedAt: deletedAt,
                lotName: lotName,
                address: address,
                spotNumber: spotNumber,
                landmark: landmark,
                entryTime: entryTime,
                exitTime: exitTime,
                dailyRate: dailyRate,
                hasShuttle: hasShuttle,
                shuttleFrequency: shuttleFrequency,
                needsPhoneReservation: needsPhoneReservation,
                shuttlePhone: shuttlePhone,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String tripId,
                required String userId,
                required String cardType,
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<int> schemaVersion = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<String?> lotName = const Value.absent(),
                Value<String?> address = const Value.absent(),
                Value<String?> spotNumber = const Value.absent(),
                Value<String?> landmark = const Value.absent(),
                Value<String?> entryTime = const Value.absent(),
                Value<String?> exitTime = const Value.absent(),
                Value<double?> dailyRate = const Value.absent(),
                Value<bool?> hasShuttle = const Value.absent(),
                Value<String?> shuttleFrequency = const Value.absent(),
                Value<bool?> needsPhoneReservation = const Value.absent(),
                Value<String?> shuttlePhone = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ParkingTableCompanion.insert(
                id: id,
                tripId: tripId,
                userId: userId,
                cardType: cardType,
                createdAt: createdAt,
                updatedAt: updatedAt,
                schemaVersion: schemaVersion,
                isDeleted: isDeleted,
                deletedAt: deletedAt,
                lotName: lotName,
                address: address,
                spotNumber: spotNumber,
                landmark: landmark,
                entryTime: entryTime,
                exitTime: exitTime,
                dailyRate: dailyRate,
                hasShuttle: hasShuttle,
                shuttleFrequency: shuttleFrequency,
                needsPhoneReservation: needsPhoneReservation,
                shuttlePhone: shuttlePhone,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ParkingTableTable, ParkingEntity>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $ParkingTableTable,
                    ParkingEntity
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ParkingTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ParkingTableTable,
      ParkingEntity,
      $$ParkingTableTableFilterComposer,
      $$ParkingTableTableOrderingComposer,
      $$ParkingTableTableAnnotationComposer,
      $$ParkingTableTableCreateCompanionBuilder,
      $$ParkingTableTableUpdateCompanionBuilder,
      (
        ParkingEntity,
        BaseReferences<_$AppDatabase, $ParkingTableTable, ParkingEntity>,
      ),
      ParkingEntity,
      PrefetchHooks Function()
    >;
typedef $$CarRentalsTableTableCreateCompanionBuilder =
    CarRentalsTableCompanion Function({
      required String id,
      required String tripId,
      required String userId,
      required String cardType,
      required DateTime createdAt,
      required DateTime updatedAt,
      Value<int> schemaVersion,
      Value<bool> isDeleted,
      Value<DateTime?> deletedAt,
      Value<String?> company,
      Value<String?> confirmationCode,
      Value<String?> pickupTime,
      Value<String?> pickupAddress,
      Value<String?> returnTime,
      Value<String?> returnAddress,
      Value<String?> carType,
      Value<bool?> isAirportLocation,
      Value<String?> phone,
      Value<int> rowid,
    });
typedef $$CarRentalsTableTableUpdateCompanionBuilder =
    CarRentalsTableCompanion Function({
      Value<String> id,
      Value<String> tripId,
      Value<String> userId,
      Value<String> cardType,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<int> schemaVersion,
      Value<bool> isDeleted,
      Value<DateTime?> deletedAt,
      Value<String?> company,
      Value<String?> confirmationCode,
      Value<String?> pickupTime,
      Value<String?> pickupAddress,
      Value<String?> returnTime,
      Value<String?> returnAddress,
      Value<String?> carType,
      Value<bool?> isAirportLocation,
      Value<String?> phone,
      Value<int> rowid,
    });

class $$CarRentalsTableTableFilterComposer
    extends Composer<_$AppDatabase, $CarRentalsTableTable> {
  $$CarRentalsTableTableFilterComposer({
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

  ColumnFilters<String> get tripId => $composableBuilder(
    column: $table.tripId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get cardType => $composableBuilder(
    column: $table.cardType,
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

  ColumnFilters<int> get schemaVersion => $composableBuilder(
    column: $table.schemaVersion,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get company => $composableBuilder(
    column: $table.company,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get confirmationCode => $composableBuilder(
    column: $table.confirmationCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get pickupTime => $composableBuilder(
    column: $table.pickupTime,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get pickupAddress => $composableBuilder(
    column: $table.pickupAddress,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get returnTime => $composableBuilder(
    column: $table.returnTime,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get returnAddress => $composableBuilder(
    column: $table.returnAddress,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get carType => $composableBuilder(
    column: $table.carType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isAirportLocation => $composableBuilder(
    column: $table.isAirportLocation,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get phone => $composableBuilder(
    column: $table.phone,
    builder: (column) => ColumnFilters(column),
  );
}

class $$CarRentalsTableTableOrderingComposer
    extends Composer<_$AppDatabase, $CarRentalsTableTable> {
  $$CarRentalsTableTableOrderingComposer({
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

  ColumnOrderings<String> get tripId => $composableBuilder(
    column: $table.tripId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get cardType => $composableBuilder(
    column: $table.cardType,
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

  ColumnOrderings<int> get schemaVersion => $composableBuilder(
    column: $table.schemaVersion,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get company => $composableBuilder(
    column: $table.company,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get confirmationCode => $composableBuilder(
    column: $table.confirmationCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get pickupTime => $composableBuilder(
    column: $table.pickupTime,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get pickupAddress => $composableBuilder(
    column: $table.pickupAddress,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get returnTime => $composableBuilder(
    column: $table.returnTime,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get returnAddress => $composableBuilder(
    column: $table.returnAddress,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get carType => $composableBuilder(
    column: $table.carType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isAirportLocation => $composableBuilder(
    column: $table.isAirportLocation,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get phone => $composableBuilder(
    column: $table.phone,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CarRentalsTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $CarRentalsTableTable> {
  $$CarRentalsTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get tripId =>
      $composableBuilder(column: $table.tripId, builder: (column) => column);

  GeneratedColumn<String> get userId =>
      $composableBuilder(column: $table.userId, builder: (column) => column);

  GeneratedColumn<String> get cardType =>
      $composableBuilder(column: $table.cardType, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<int> get schemaVersion => $composableBuilder(
    column: $table.schemaVersion,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isDeleted =>
      $composableBuilder(column: $table.isDeleted, builder: (column) => column);

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<String> get company =>
      $composableBuilder(column: $table.company, builder: (column) => column);

  GeneratedColumn<String> get confirmationCode => $composableBuilder(
    column: $table.confirmationCode,
    builder: (column) => column,
  );

  GeneratedColumn<String> get pickupTime => $composableBuilder(
    column: $table.pickupTime,
    builder: (column) => column,
  );

  GeneratedColumn<String> get pickupAddress => $composableBuilder(
    column: $table.pickupAddress,
    builder: (column) => column,
  );

  GeneratedColumn<String> get returnTime => $composableBuilder(
    column: $table.returnTime,
    builder: (column) => column,
  );

  GeneratedColumn<String> get returnAddress => $composableBuilder(
    column: $table.returnAddress,
    builder: (column) => column,
  );

  GeneratedColumn<String> get carType =>
      $composableBuilder(column: $table.carType, builder: (column) => column);

  GeneratedColumn<bool> get isAirportLocation => $composableBuilder(
    column: $table.isAirportLocation,
    builder: (column) => column,
  );

  GeneratedColumn<String> get phone =>
      $composableBuilder(column: $table.phone, builder: (column) => column);
}

class $$CarRentalsTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CarRentalsTableTable,
          CarRentalEntity,
          $$CarRentalsTableTableFilterComposer,
          $$CarRentalsTableTableOrderingComposer,
          $$CarRentalsTableTableAnnotationComposer,
          $$CarRentalsTableTableCreateCompanionBuilder,
          $$CarRentalsTableTableUpdateCompanionBuilder,
          (
            CarRentalEntity,
            BaseReferences<
              _$AppDatabase,
              $CarRentalsTableTable,
              CarRentalEntity
            >,
          ),
          CarRentalEntity,
          PrefetchHooks Function()
        > {
  $$CarRentalsTableTableTableManager(
    _$AppDatabase db,
    $CarRentalsTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CarRentalsTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CarRentalsTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CarRentalsTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> tripId = const Value.absent(),
                Value<String> userId = const Value.absent(),
                Value<String> cardType = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> schemaVersion = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<String?> company = const Value.absent(),
                Value<String?> confirmationCode = const Value.absent(),
                Value<String?> pickupTime = const Value.absent(),
                Value<String?> pickupAddress = const Value.absent(),
                Value<String?> returnTime = const Value.absent(),
                Value<String?> returnAddress = const Value.absent(),
                Value<String?> carType = const Value.absent(),
                Value<bool?> isAirportLocation = const Value.absent(),
                Value<String?> phone = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CarRentalsTableCompanion(
                id: id,
                tripId: tripId,
                userId: userId,
                cardType: cardType,
                createdAt: createdAt,
                updatedAt: updatedAt,
                schemaVersion: schemaVersion,
                isDeleted: isDeleted,
                deletedAt: deletedAt,
                company: company,
                confirmationCode: confirmationCode,
                pickupTime: pickupTime,
                pickupAddress: pickupAddress,
                returnTime: returnTime,
                returnAddress: returnAddress,
                carType: carType,
                isAirportLocation: isAirportLocation,
                phone: phone,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String tripId,
                required String userId,
                required String cardType,
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<int> schemaVersion = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<String?> company = const Value.absent(),
                Value<String?> confirmationCode = const Value.absent(),
                Value<String?> pickupTime = const Value.absent(),
                Value<String?> pickupAddress = const Value.absent(),
                Value<String?> returnTime = const Value.absent(),
                Value<String?> returnAddress = const Value.absent(),
                Value<String?> carType = const Value.absent(),
                Value<bool?> isAirportLocation = const Value.absent(),
                Value<String?> phone = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CarRentalsTableCompanion.insert(
                id: id,
                tripId: tripId,
                userId: userId,
                cardType: cardType,
                createdAt: createdAt,
                updatedAt: updatedAt,
                schemaVersion: schemaVersion,
                isDeleted: isDeleted,
                deletedAt: deletedAt,
                company: company,
                confirmationCode: confirmationCode,
                pickupTime: pickupTime,
                pickupAddress: pickupAddress,
                returnTime: returnTime,
                returnAddress: returnAddress,
                carType: carType,
                isAirportLocation: isAirportLocation,
                phone: phone,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$CarRentalsTableTable, CarRentalEntity>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $CarRentalsTableTable,
                    CarRentalEntity
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$CarRentalsTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CarRentalsTableTable,
      CarRentalEntity,
      $$CarRentalsTableTableFilterComposer,
      $$CarRentalsTableTableOrderingComposer,
      $$CarRentalsTableTableAnnotationComposer,
      $$CarRentalsTableTableCreateCompanionBuilder,
      $$CarRentalsTableTableUpdateCompanionBuilder,
      (
        CarRentalEntity,
        BaseReferences<_$AppDatabase, $CarRentalsTableTable, CarRentalEntity>,
      ),
      CarRentalEntity,
      PrefetchHooks Function()
    >;
typedef $$HotelsTableTableCreateCompanionBuilder =
    HotelsTableCompanion Function({
      required String id,
      required String tripId,
      required String userId,
      required String cardType,
      required DateTime createdAt,
      required DateTime updatedAt,
      Value<int> schemaVersion,
      Value<bool> isDeleted,
      Value<DateTime?> deletedAt,
      Value<String?> hotelName,
      Value<String?> address,
      Value<String?> checkInTime,
      Value<String?> checkOutTime,
      Value<String?> phone,
      Value<String?> confirmationCode,
      Value<bool?> includesBreakfast,
      Value<bool?> includesParking,
      Value<int> rowid,
    });
typedef $$HotelsTableTableUpdateCompanionBuilder =
    HotelsTableCompanion Function({
      Value<String> id,
      Value<String> tripId,
      Value<String> userId,
      Value<String> cardType,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<int> schemaVersion,
      Value<bool> isDeleted,
      Value<DateTime?> deletedAt,
      Value<String?> hotelName,
      Value<String?> address,
      Value<String?> checkInTime,
      Value<String?> checkOutTime,
      Value<String?> phone,
      Value<String?> confirmationCode,
      Value<bool?> includesBreakfast,
      Value<bool?> includesParking,
      Value<int> rowid,
    });

class $$HotelsTableTableFilterComposer
    extends Composer<_$AppDatabase, $HotelsTableTable> {
  $$HotelsTableTableFilterComposer({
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

  ColumnFilters<String> get tripId => $composableBuilder(
    column: $table.tripId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get cardType => $composableBuilder(
    column: $table.cardType,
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

  ColumnFilters<int> get schemaVersion => $composableBuilder(
    column: $table.schemaVersion,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get hotelName => $composableBuilder(
    column: $table.hotelName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get address => $composableBuilder(
    column: $table.address,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get checkInTime => $composableBuilder(
    column: $table.checkInTime,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get checkOutTime => $composableBuilder(
    column: $table.checkOutTime,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get phone => $composableBuilder(
    column: $table.phone,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get confirmationCode => $composableBuilder(
    column: $table.confirmationCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get includesBreakfast => $composableBuilder(
    column: $table.includesBreakfast,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get includesParking => $composableBuilder(
    column: $table.includesParking,
    builder: (column) => ColumnFilters(column),
  );
}

class $$HotelsTableTableOrderingComposer
    extends Composer<_$AppDatabase, $HotelsTableTable> {
  $$HotelsTableTableOrderingComposer({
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

  ColumnOrderings<String> get tripId => $composableBuilder(
    column: $table.tripId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get cardType => $composableBuilder(
    column: $table.cardType,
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

  ColumnOrderings<int> get schemaVersion => $composableBuilder(
    column: $table.schemaVersion,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get hotelName => $composableBuilder(
    column: $table.hotelName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get address => $composableBuilder(
    column: $table.address,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get checkInTime => $composableBuilder(
    column: $table.checkInTime,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get checkOutTime => $composableBuilder(
    column: $table.checkOutTime,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get phone => $composableBuilder(
    column: $table.phone,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get confirmationCode => $composableBuilder(
    column: $table.confirmationCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get includesBreakfast => $composableBuilder(
    column: $table.includesBreakfast,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get includesParking => $composableBuilder(
    column: $table.includesParking,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$HotelsTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $HotelsTableTable> {
  $$HotelsTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get tripId =>
      $composableBuilder(column: $table.tripId, builder: (column) => column);

  GeneratedColumn<String> get userId =>
      $composableBuilder(column: $table.userId, builder: (column) => column);

  GeneratedColumn<String> get cardType =>
      $composableBuilder(column: $table.cardType, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<int> get schemaVersion => $composableBuilder(
    column: $table.schemaVersion,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isDeleted =>
      $composableBuilder(column: $table.isDeleted, builder: (column) => column);

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<String> get hotelName =>
      $composableBuilder(column: $table.hotelName, builder: (column) => column);

  GeneratedColumn<String> get address =>
      $composableBuilder(column: $table.address, builder: (column) => column);

  GeneratedColumn<String> get checkInTime => $composableBuilder(
    column: $table.checkInTime,
    builder: (column) => column,
  );

  GeneratedColumn<String> get checkOutTime => $composableBuilder(
    column: $table.checkOutTime,
    builder: (column) => column,
  );

  GeneratedColumn<String> get phone =>
      $composableBuilder(column: $table.phone, builder: (column) => column);

  GeneratedColumn<String> get confirmationCode => $composableBuilder(
    column: $table.confirmationCode,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get includesBreakfast => $composableBuilder(
    column: $table.includesBreakfast,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get includesParking => $composableBuilder(
    column: $table.includesParking,
    builder: (column) => column,
  );
}

class $$HotelsTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $HotelsTableTable,
          HotelEntity,
          $$HotelsTableTableFilterComposer,
          $$HotelsTableTableOrderingComposer,
          $$HotelsTableTableAnnotationComposer,
          $$HotelsTableTableCreateCompanionBuilder,
          $$HotelsTableTableUpdateCompanionBuilder,
          (
            HotelEntity,
            BaseReferences<_$AppDatabase, $HotelsTableTable, HotelEntity>,
          ),
          HotelEntity,
          PrefetchHooks Function()
        > {
  $$HotelsTableTableTableManager(_$AppDatabase db, $HotelsTableTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$HotelsTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$HotelsTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$HotelsTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> tripId = const Value.absent(),
                Value<String> userId = const Value.absent(),
                Value<String> cardType = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> schemaVersion = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<String?> hotelName = const Value.absent(),
                Value<String?> address = const Value.absent(),
                Value<String?> checkInTime = const Value.absent(),
                Value<String?> checkOutTime = const Value.absent(),
                Value<String?> phone = const Value.absent(),
                Value<String?> confirmationCode = const Value.absent(),
                Value<bool?> includesBreakfast = const Value.absent(),
                Value<bool?> includesParking = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => HotelsTableCompanion(
                id: id,
                tripId: tripId,
                userId: userId,
                cardType: cardType,
                createdAt: createdAt,
                updatedAt: updatedAt,
                schemaVersion: schemaVersion,
                isDeleted: isDeleted,
                deletedAt: deletedAt,
                hotelName: hotelName,
                address: address,
                checkInTime: checkInTime,
                checkOutTime: checkOutTime,
                phone: phone,
                confirmationCode: confirmationCode,
                includesBreakfast: includesBreakfast,
                includesParking: includesParking,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String tripId,
                required String userId,
                required String cardType,
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<int> schemaVersion = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<String?> hotelName = const Value.absent(),
                Value<String?> address = const Value.absent(),
                Value<String?> checkInTime = const Value.absent(),
                Value<String?> checkOutTime = const Value.absent(),
                Value<String?> phone = const Value.absent(),
                Value<String?> confirmationCode = const Value.absent(),
                Value<bool?> includesBreakfast = const Value.absent(),
                Value<bool?> includesParking = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => HotelsTableCompanion.insert(
                id: id,
                tripId: tripId,
                userId: userId,
                cardType: cardType,
                createdAt: createdAt,
                updatedAt: updatedAt,
                schemaVersion: schemaVersion,
                isDeleted: isDeleted,
                deletedAt: deletedAt,
                hotelName: hotelName,
                address: address,
                checkInTime: checkInTime,
                checkOutTime: checkOutTime,
                phone: phone,
                confirmationCode: confirmationCode,
                includesBreakfast: includesBreakfast,
                includesParking: includesParking,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$HotelsTableTable, HotelEntity>(table),
                  BaseReferences<_$AppDatabase, $HotelsTableTable, HotelEntity>(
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

typedef $$HotelsTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $HotelsTableTable,
      HotelEntity,
      $$HotelsTableTableFilterComposer,
      $$HotelsTableTableOrderingComposer,
      $$HotelsTableTableAnnotationComposer,
      $$HotelsTableTableCreateCompanionBuilder,
      $$HotelsTableTableUpdateCompanionBuilder,
      (
        HotelEntity,
        BaseReferences<_$AppDatabase, $HotelsTableTable, HotelEntity>,
      ),
      HotelEntity,
      PrefetchHooks Function()
    >;
typedef $$SpotsTableTableCreateCompanionBuilder =
    SpotsTableCompanion Function({
      required String id,
      required String tripId,
      required String userId,
      required String cardType,
      required DateTime createdAt,
      required DateTime updatedAt,
      Value<int> schemaVersion,
      Value<bool> isDeleted,
      Value<DateTime?> deletedAt,
      Value<String?> spotName,
      Value<String?> address,
      Value<String?> category,
      Value<String?> notes,
      Value<bool?> hasVisited,
      Value<int> rowid,
    });
typedef $$SpotsTableTableUpdateCompanionBuilder =
    SpotsTableCompanion Function({
      Value<String> id,
      Value<String> tripId,
      Value<String> userId,
      Value<String> cardType,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<int> schemaVersion,
      Value<bool> isDeleted,
      Value<DateTime?> deletedAt,
      Value<String?> spotName,
      Value<String?> address,
      Value<String?> category,
      Value<String?> notes,
      Value<bool?> hasVisited,
      Value<int> rowid,
    });

class $$SpotsTableTableFilterComposer
    extends Composer<_$AppDatabase, $SpotsTableTable> {
  $$SpotsTableTableFilterComposer({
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

  ColumnFilters<String> get tripId => $composableBuilder(
    column: $table.tripId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get cardType => $composableBuilder(
    column: $table.cardType,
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

  ColumnFilters<int> get schemaVersion => $composableBuilder(
    column: $table.schemaVersion,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get spotName => $composableBuilder(
    column: $table.spotName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get address => $composableBuilder(
    column: $table.address,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get hasVisited => $composableBuilder(
    column: $table.hasVisited,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SpotsTableTableOrderingComposer
    extends Composer<_$AppDatabase, $SpotsTableTable> {
  $$SpotsTableTableOrderingComposer({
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

  ColumnOrderings<String> get tripId => $composableBuilder(
    column: $table.tripId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get cardType => $composableBuilder(
    column: $table.cardType,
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

  ColumnOrderings<int> get schemaVersion => $composableBuilder(
    column: $table.schemaVersion,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get spotName => $composableBuilder(
    column: $table.spotName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get address => $composableBuilder(
    column: $table.address,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get hasVisited => $composableBuilder(
    column: $table.hasVisited,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SpotsTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $SpotsTableTable> {
  $$SpotsTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get tripId =>
      $composableBuilder(column: $table.tripId, builder: (column) => column);

  GeneratedColumn<String> get userId =>
      $composableBuilder(column: $table.userId, builder: (column) => column);

  GeneratedColumn<String> get cardType =>
      $composableBuilder(column: $table.cardType, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<int> get schemaVersion => $composableBuilder(
    column: $table.schemaVersion,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isDeleted =>
      $composableBuilder(column: $table.isDeleted, builder: (column) => column);

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<String> get spotName =>
      $composableBuilder(column: $table.spotName, builder: (column) => column);

  GeneratedColumn<String> get address =>
      $composableBuilder(column: $table.address, builder: (column) => column);

  GeneratedColumn<String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<bool> get hasVisited => $composableBuilder(
    column: $table.hasVisited,
    builder: (column) => column,
  );
}

class $$SpotsTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SpotsTableTable,
          SpotEntity,
          $$SpotsTableTableFilterComposer,
          $$SpotsTableTableOrderingComposer,
          $$SpotsTableTableAnnotationComposer,
          $$SpotsTableTableCreateCompanionBuilder,
          $$SpotsTableTableUpdateCompanionBuilder,
          (
            SpotEntity,
            BaseReferences<_$AppDatabase, $SpotsTableTable, SpotEntity>,
          ),
          SpotEntity,
          PrefetchHooks Function()
        > {
  $$SpotsTableTableTableManager(_$AppDatabase db, $SpotsTableTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SpotsTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SpotsTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SpotsTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> tripId = const Value.absent(),
                Value<String> userId = const Value.absent(),
                Value<String> cardType = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> schemaVersion = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<String?> spotName = const Value.absent(),
                Value<String?> address = const Value.absent(),
                Value<String?> category = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<bool?> hasVisited = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SpotsTableCompanion(
                id: id,
                tripId: tripId,
                userId: userId,
                cardType: cardType,
                createdAt: createdAt,
                updatedAt: updatedAt,
                schemaVersion: schemaVersion,
                isDeleted: isDeleted,
                deletedAt: deletedAt,
                spotName: spotName,
                address: address,
                category: category,
                notes: notes,
                hasVisited: hasVisited,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String tripId,
                required String userId,
                required String cardType,
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<int> schemaVersion = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<String?> spotName = const Value.absent(),
                Value<String?> address = const Value.absent(),
                Value<String?> category = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<bool?> hasVisited = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SpotsTableCompanion.insert(
                id: id,
                tripId: tripId,
                userId: userId,
                cardType: cardType,
                createdAt: createdAt,
                updatedAt: updatedAt,
                schemaVersion: schemaVersion,
                isDeleted: isDeleted,
                deletedAt: deletedAt,
                spotName: spotName,
                address: address,
                category: category,
                notes: notes,
                hasVisited: hasVisited,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SpotsTableTable, SpotEntity>(table),
                  BaseReferences<_$AppDatabase, $SpotsTableTable, SpotEntity>(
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

typedef $$SpotsTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SpotsTableTable,
      SpotEntity,
      $$SpotsTableTableFilterComposer,
      $$SpotsTableTableOrderingComposer,
      $$SpotsTableTableAnnotationComposer,
      $$SpotsTableTableCreateCompanionBuilder,
      $$SpotsTableTableUpdateCompanionBuilder,
      (SpotEntity, BaseReferences<_$AppDatabase, $SpotsTableTable, SpotEntity>),
      SpotEntity,
      PrefetchHooks Function()
    >;
typedef $$CardImagesTableTableCreateCompanionBuilder =
    CardImagesTableCompanion Function({
      required String cardId,
      required String relPath,
      required DateTime createdAt,
      Value<int> rowid,
    });
typedef $$CardImagesTableTableUpdateCompanionBuilder =
    CardImagesTableCompanion Function({
      Value<String> cardId,
      Value<String> relPath,
      Value<DateTime> createdAt,
      Value<int> rowid,
    });

class $$CardImagesTableTableFilterComposer
    extends Composer<_$AppDatabase, $CardImagesTableTable> {
  $$CardImagesTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get cardId => $composableBuilder(
    column: $table.cardId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get relPath => $composableBuilder(
    column: $table.relPath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$CardImagesTableTableOrderingComposer
    extends Composer<_$AppDatabase, $CardImagesTableTable> {
  $$CardImagesTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get cardId => $composableBuilder(
    column: $table.cardId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get relPath => $composableBuilder(
    column: $table.relPath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CardImagesTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $CardImagesTableTable> {
  $$CardImagesTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get cardId =>
      $composableBuilder(column: $table.cardId, builder: (column) => column);

  GeneratedColumn<String> get relPath =>
      $composableBuilder(column: $table.relPath, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$CardImagesTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CardImagesTableTable,
          CardImageEntity,
          $$CardImagesTableTableFilterComposer,
          $$CardImagesTableTableOrderingComposer,
          $$CardImagesTableTableAnnotationComposer,
          $$CardImagesTableTableCreateCompanionBuilder,
          $$CardImagesTableTableUpdateCompanionBuilder,
          (
            CardImageEntity,
            BaseReferences<
              _$AppDatabase,
              $CardImagesTableTable,
              CardImageEntity
            >,
          ),
          CardImageEntity,
          PrefetchHooks Function()
        > {
  $$CardImagesTableTableTableManager(
    _$AppDatabase db,
    $CardImagesTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CardImagesTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CardImagesTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CardImagesTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> cardId = const Value.absent(),
                Value<String> relPath = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CardImagesTableCompanion(
                cardId: cardId,
                relPath: relPath,
                createdAt: createdAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String cardId,
                required String relPath,
                required DateTime createdAt,
                Value<int> rowid = const Value.absent(),
              }) => CardImagesTableCompanion.insert(
                cardId: cardId,
                relPath: relPath,
                createdAt: createdAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$CardImagesTableTable, CardImageEntity>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $CardImagesTableTable,
                    CardImageEntity
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$CardImagesTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CardImagesTableTable,
      CardImageEntity,
      $$CardImagesTableTableFilterComposer,
      $$CardImagesTableTableOrderingComposer,
      $$CardImagesTableTableAnnotationComposer,
      $$CardImagesTableTableCreateCompanionBuilder,
      $$CardImagesTableTableUpdateCompanionBuilder,
      (
        CardImageEntity,
        BaseReferences<_$AppDatabase, $CardImagesTableTable, CardImageEntity>,
      ),
      CardImageEntity,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$TripsTableTableTableManager get tripsTable =>
      $$TripsTableTableTableManager(_db, _db.tripsTable);
  $$FlightsTableTableTableManager get flightsTable =>
      $$FlightsTableTableTableManager(_db, _db.flightsTable);
  $$ParkingTableTableTableManager get parkingTable =>
      $$ParkingTableTableTableManager(_db, _db.parkingTable);
  $$CarRentalsTableTableTableManager get carRentalsTable =>
      $$CarRentalsTableTableTableManager(_db, _db.carRentalsTable);
  $$HotelsTableTableTableManager get hotelsTable =>
      $$HotelsTableTableTableManager(_db, _db.hotelsTable);
  $$SpotsTableTableTableManager get spotsTable =>
      $$SpotsTableTableTableManager(_db, _db.spotsTable);
  $$CardImagesTableTableTableManager get cardImagesTable =>
      $$CardImagesTableTableTableManager(_db, _db.cardImagesTable);
}
