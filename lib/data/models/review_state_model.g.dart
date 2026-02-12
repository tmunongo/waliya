// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'review_state_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class ReviewStateModelImplAdapter extends TypeAdapter<_$ReviewStateModelImpl> {
  @override
  final int typeId = 0;

  @override
  _$ReviewStateModelImpl read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return _$ReviewStateModelImpl(
      itemId: fields[0] as String,
      interval: fields[1] as int,
      repetitions: fields[2] as int,
      easiness: fields[3] as double,
      nextReview: fields[4] as DateTime,
      lastReviewed: fields[5] as DateTime?,
    );
  }

  @override
  void write(BinaryWriter writer, _$ReviewStateModelImpl obj) {
    writer
      ..writeByte(6)
      ..writeByte(0)
      ..write(obj.itemId)
      ..writeByte(1)
      ..write(obj.interval)
      ..writeByte(2)
      ..write(obj.repetitions)
      ..writeByte(3)
      ..write(obj.easiness)
      ..writeByte(4)
      ..write(obj.nextReview)
      ..writeByte(5)
      ..write(obj.lastReviewed);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ReviewStateModelImplAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ReviewStateModelImpl _$$ReviewStateModelImplFromJson(
        Map<String, dynamic> json) =>
    _$ReviewStateModelImpl(
      itemId: json['itemId'] as String,
      interval: (json['interval'] as num?)?.toInt() ?? 1,
      repetitions: (json['repetitions'] as num?)?.toInt() ?? 0,
      easiness: (json['easiness'] as num?)?.toDouble() ?? 2.5,
      nextReview: DateTime.parse(json['nextReview'] as String),
      lastReviewed: json['lastReviewed'] == null
          ? null
          : DateTime.parse(json['lastReviewed'] as String),
    );

Map<String, dynamic> _$$ReviewStateModelImplToJson(
        _$ReviewStateModelImpl instance) =>
    <String, dynamic>{
      'itemId': instance.itemId,
      'interval': instance.interval,
      'repetitions': instance.repetitions,
      'easiness': instance.easiness,
      'nextReview': instance.nextReview.toIso8601String(),
      'lastReviewed': instance.lastReviewed?.toIso8601String(),
    };
