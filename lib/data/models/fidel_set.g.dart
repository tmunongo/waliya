// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'fidel_set.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$FidelSetImpl _$$FidelSetImplFromJson(Map<String, dynamic> json) =>
    _$FidelSetImpl(
      base: json['base'] as String,
      orderIndex: (json['orderIndex'] as num).toInt(),
      variations: (json['variations'] as List<dynamic>)
          .map((e) => FidelVariation.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$FidelSetImplToJson(_$FidelSetImpl instance) =>
    <String, dynamic>{
      'base': instance.base,
      'orderIndex': instance.orderIndex,
      'variations': instance.variations,
    };

_$FidelVariationImpl _$$FidelVariationImplFromJson(Map<String, dynamic> json) =>
    _$FidelVariationImpl(
      fidel: json['fidel'] as String,
      sound: json['sound'] as String,
    );

Map<String, dynamic> _$$FidelVariationImplToJson(
        _$FidelVariationImpl instance) =>
    <String, dynamic>{
      'fidel': instance.fidel,
      'sound': instance.sound,
    };
