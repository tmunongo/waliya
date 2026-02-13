// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'progression_state_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class ProgressionStateModelAdapter extends TypeAdapter<ProgressionStateModel> {
  @override
  final int typeId = 1;

  @override
  ProgressionStateModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return ProgressionStateModel(
      highestFloorReached: fields[0] as int,
      currentFloor: fields[1] as int,
      totalChallengesCompleted: fields[2] as int,
      totalCorrectAnswers: fields[3] as int,
      perfectFloorsCount: fields[4] as int,
      dailyStreak: fields[5] as int,
      lastPlayedDate: fields[6] as DateTime?,
      categoryMastery: (fields[7] as Map).cast<String, int>(),
    );
  }

  @override
  void write(BinaryWriter writer, ProgressionStateModel obj) {
    writer
      ..writeByte(8)
      ..writeByte(0)
      ..write(obj.highestFloorReached)
      ..writeByte(1)
      ..write(obj.currentFloor)
      ..writeByte(2)
      ..write(obj.totalChallengesCompleted)
      ..writeByte(3)
      ..write(obj.totalCorrectAnswers)
      ..writeByte(4)
      ..write(obj.perfectFloorsCount)
      ..writeByte(5)
      ..write(obj.dailyStreak)
      ..writeByte(6)
      ..write(obj.lastPlayedDate)
      ..writeByte(7)
      ..write(obj.categoryMastery);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ProgressionStateModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ProgressionStateModelImpl _$$ProgressionStateModelImplFromJson(
        Map<String, dynamic> json) =>
    _$ProgressionStateModelImpl(
      highestFloorReached: (json['highestFloorReached'] as num?)?.toInt() ?? 1,
      currentFloor: (json['currentFloor'] as num?)?.toInt() ?? 1,
      totalChallengesCompleted:
          (json['totalChallengesCompleted'] as num?)?.toInt() ?? 0,
      totalCorrectAnswers: (json['totalCorrectAnswers'] as num?)?.toInt() ?? 0,
      perfectFloorsCount: (json['perfectFloorsCount'] as num?)?.toInt() ?? 0,
      dailyStreak: (json['dailyStreak'] as num?)?.toInt() ?? 0,
      lastPlayedDate: json['lastPlayedDate'] == null
          ? null
          : DateTime.parse(json['lastPlayedDate'] as String),
      categoryMastery: (json['categoryMastery'] as Map<String, dynamic>?)?.map(
            (k, e) => MapEntry(k, (e as num).toInt()),
          ) ??
          const {},
    );

Map<String, dynamic> _$$ProgressionStateModelImplToJson(
        _$ProgressionStateModelImpl instance) =>
    <String, dynamic>{
      'highestFloorReached': instance.highestFloorReached,
      'currentFloor': instance.currentFloor,
      'totalChallengesCompleted': instance.totalChallengesCompleted,
      'totalCorrectAnswers': instance.totalCorrectAnswers,
      'perfectFloorsCount': instance.perfectFloorsCount,
      'dailyStreak': instance.dailyStreak,
      'lastPlayedDate': instance.lastPlayedDate?.toIso8601String(),
      'categoryMastery': instance.categoryMastery,
    };
