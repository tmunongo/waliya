// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'progression_state.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ProgressionStateImpl _$$ProgressionStateImplFromJson(
        Map<String, dynamic> json) =>
    _$ProgressionStateImpl(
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

Map<String, dynamic> _$$ProgressionStateImplToJson(
        _$ProgressionStateImpl instance) =>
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
