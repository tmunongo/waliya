// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'phrase_item.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$PhraseItemImpl _$$PhraseItemImplFromJson(Map<String, dynamic> json) =>
    _$PhraseItemImpl(
      amharic: json['amharic'] as String,
      romanization: json['romanization'] as String,
      english: json['english'] as String,
      difficultyLevel: (json['difficultyLevel'] as num).toInt(),
      category: json['category'] as String,
      orderIndex: (json['orderIndex'] as num).toInt(),
      conjugations: (json['conjugations'] as Map<String, dynamic>?)?.map(
        (k, e) => MapEntry(k, e as String),
      ),
    );

Map<String, dynamic> _$$PhraseItemImplToJson(_$PhraseItemImpl instance) =>
    <String, dynamic>{
      'amharic': instance.amharic,
      'romanization': instance.romanization,
      'english': instance.english,
      'difficultyLevel': instance.difficultyLevel,
      'category': instance.category,
      'orderIndex': instance.orderIndex,
      'conjugations': instance.conjugations,
    };
