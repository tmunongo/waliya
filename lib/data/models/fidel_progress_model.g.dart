// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'fidel_progress_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class FidelProgressModelAdapter extends TypeAdapter<FidelProgressModel> {
  @override
  final int typeId = 4;

  @override
  FidelProgressModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return FidelProgressModel(
      fidelBase: fields[0] as String,
      practiceCount: fields[1] as int,
      correctCount: fields[2] as int,
      totalChallenges: fields[3] as int,
      masteryLevel: fields[4] as double,
      lastPracticed: fields[5] as DateTime?,
      unlocked: fields[6] as bool,
    );
  }

  @override
  void write(BinaryWriter writer, FidelProgressModel obj) {
    writer
      ..writeByte(7)
      ..writeByte(0)
      ..write(obj.fidelBase)
      ..writeByte(1)
      ..write(obj.practiceCount)
      ..writeByte(2)
      ..write(obj.correctCount)
      ..writeByte(3)
      ..write(obj.totalChallenges)
      ..writeByte(4)
      ..write(obj.masteryLevel)
      ..writeByte(5)
      ..write(obj.lastPracticed)
      ..writeByte(6)
      ..write(obj.unlocked);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is FidelProgressModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$FidelProgressModelImpl _$$FidelProgressModelImplFromJson(
        Map<String, dynamic> json) =>
    _$FidelProgressModelImpl(
      fidelBase: json['fidelBase'] as String,
      practiceCount: (json['practiceCount'] as num?)?.toInt() ?? 0,
      correctCount: (json['correctCount'] as num?)?.toInt() ?? 0,
      totalChallenges: (json['totalChallenges'] as num?)?.toInt() ?? 0,
      masteryLevel: (json['masteryLevel'] as num?)?.toDouble() ?? 0.0,
      lastPracticed: json['lastPracticed'] == null
          ? null
          : DateTime.parse(json['lastPracticed'] as String),
      unlocked: json['unlocked'] as bool? ?? false,
    );

Map<String, dynamic> _$$FidelProgressModelImplToJson(
        _$FidelProgressModelImpl instance) =>
    <String, dynamic>{
      'fidelBase': instance.fidelBase,
      'practiceCount': instance.practiceCount,
      'correctCount': instance.correctCount,
      'totalChallenges': instance.totalChallenges,
      'masteryLevel': instance.masteryLevel,
      'lastPracticed': instance.lastPracticed?.toIso8601String(),
      'unlocked': instance.unlocked,
    };
