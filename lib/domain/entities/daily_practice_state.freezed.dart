// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'daily_practice_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$DailyPracticeState {
  int get totalItems => throw _privateConstructorUsedError;
  int get currentIndex => throw _privateConstructorUsedError;
  List<Challenge> get challenges => throw _privateConstructorUsedError;
  List<PracticeResult> get results => throw _privateConstructorUsedError;
  DateTime get sessionStartTime => throw _privateConstructorUsedError;
  DateTime? get currentChallengeStartTime => throw _privateConstructorUsedError;

  @JsonKey(ignore: true)
  $DailyPracticeStateCopyWith<DailyPracticeState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DailyPracticeStateCopyWith<$Res> {
  factory $DailyPracticeStateCopyWith(
          DailyPracticeState value, $Res Function(DailyPracticeState) then) =
      _$DailyPracticeStateCopyWithImpl<$Res, DailyPracticeState>;
  @useResult
  $Res call(
      {int totalItems,
      int currentIndex,
      List<Challenge> challenges,
      List<PracticeResult> results,
      DateTime sessionStartTime,
      DateTime? currentChallengeStartTime});
}

/// @nodoc
class _$DailyPracticeStateCopyWithImpl<$Res, $Val extends DailyPracticeState>
    implements $DailyPracticeStateCopyWith<$Res> {
  _$DailyPracticeStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? totalItems = null,
    Object? currentIndex = null,
    Object? challenges = null,
    Object? results = null,
    Object? sessionStartTime = null,
    Object? currentChallengeStartTime = freezed,
  }) {
    return _then(_value.copyWith(
      totalItems: null == totalItems
          ? _value.totalItems
          : totalItems // ignore: cast_nullable_to_non_nullable
              as int,
      currentIndex: null == currentIndex
          ? _value.currentIndex
          : currentIndex // ignore: cast_nullable_to_non_nullable
              as int,
      challenges: null == challenges
          ? _value.challenges
          : challenges // ignore: cast_nullable_to_non_nullable
              as List<Challenge>,
      results: null == results
          ? _value.results
          : results // ignore: cast_nullable_to_non_nullable
              as List<PracticeResult>,
      sessionStartTime: null == sessionStartTime
          ? _value.sessionStartTime
          : sessionStartTime // ignore: cast_nullable_to_non_nullable
              as DateTime,
      currentChallengeStartTime: freezed == currentChallengeStartTime
          ? _value.currentChallengeStartTime
          : currentChallengeStartTime // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$DailyPracticeStateImplCopyWith<$Res>
    implements $DailyPracticeStateCopyWith<$Res> {
  factory _$$DailyPracticeStateImplCopyWith(_$DailyPracticeStateImpl value,
          $Res Function(_$DailyPracticeStateImpl) then) =
      __$$DailyPracticeStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int totalItems,
      int currentIndex,
      List<Challenge> challenges,
      List<PracticeResult> results,
      DateTime sessionStartTime,
      DateTime? currentChallengeStartTime});
}

/// @nodoc
class __$$DailyPracticeStateImplCopyWithImpl<$Res>
    extends _$DailyPracticeStateCopyWithImpl<$Res, _$DailyPracticeStateImpl>
    implements _$$DailyPracticeStateImplCopyWith<$Res> {
  __$$DailyPracticeStateImplCopyWithImpl(_$DailyPracticeStateImpl _value,
      $Res Function(_$DailyPracticeStateImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? totalItems = null,
    Object? currentIndex = null,
    Object? challenges = null,
    Object? results = null,
    Object? sessionStartTime = null,
    Object? currentChallengeStartTime = freezed,
  }) {
    return _then(_$DailyPracticeStateImpl(
      totalItems: null == totalItems
          ? _value.totalItems
          : totalItems // ignore: cast_nullable_to_non_nullable
              as int,
      currentIndex: null == currentIndex
          ? _value.currentIndex
          : currentIndex // ignore: cast_nullable_to_non_nullable
              as int,
      challenges: null == challenges
          ? _value._challenges
          : challenges // ignore: cast_nullable_to_non_nullable
              as List<Challenge>,
      results: null == results
          ? _value._results
          : results // ignore: cast_nullable_to_non_nullable
              as List<PracticeResult>,
      sessionStartTime: null == sessionStartTime
          ? _value.sessionStartTime
          : sessionStartTime // ignore: cast_nullable_to_non_nullable
              as DateTime,
      currentChallengeStartTime: freezed == currentChallengeStartTime
          ? _value.currentChallengeStartTime
          : currentChallengeStartTime // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

/// @nodoc

class _$DailyPracticeStateImpl extends _DailyPracticeState {
  const _$DailyPracticeStateImpl(
      {required this.totalItems,
      required this.currentIndex,
      required final List<Challenge> challenges,
      required final List<PracticeResult> results,
      required this.sessionStartTime,
      this.currentChallengeStartTime})
      : _challenges = challenges,
        _results = results,
        super._();

  @override
  final int totalItems;
  @override
  final int currentIndex;
  final List<Challenge> _challenges;
  @override
  List<Challenge> get challenges {
    if (_challenges is EqualUnmodifiableListView) return _challenges;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_challenges);
  }

  final List<PracticeResult> _results;
  @override
  List<PracticeResult> get results {
    if (_results is EqualUnmodifiableListView) return _results;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_results);
  }

  @override
  final DateTime sessionStartTime;
  @override
  final DateTime? currentChallengeStartTime;

  @override
  String toString() {
    return 'DailyPracticeState(totalItems: $totalItems, currentIndex: $currentIndex, challenges: $challenges, results: $results, sessionStartTime: $sessionStartTime, currentChallengeStartTime: $currentChallengeStartTime)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DailyPracticeStateImpl &&
            (identical(other.totalItems, totalItems) ||
                other.totalItems == totalItems) &&
            (identical(other.currentIndex, currentIndex) ||
                other.currentIndex == currentIndex) &&
            const DeepCollectionEquality()
                .equals(other._challenges, _challenges) &&
            const DeepCollectionEquality().equals(other._results, _results) &&
            (identical(other.sessionStartTime, sessionStartTime) ||
                other.sessionStartTime == sessionStartTime) &&
            (identical(other.currentChallengeStartTime,
                    currentChallengeStartTime) ||
                other.currentChallengeStartTime == currentChallengeStartTime));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      totalItems,
      currentIndex,
      const DeepCollectionEquality().hash(_challenges),
      const DeepCollectionEquality().hash(_results),
      sessionStartTime,
      currentChallengeStartTime);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$DailyPracticeStateImplCopyWith<_$DailyPracticeStateImpl> get copyWith =>
      __$$DailyPracticeStateImplCopyWithImpl<_$DailyPracticeStateImpl>(
          this, _$identity);
}

abstract class _DailyPracticeState extends DailyPracticeState {
  const factory _DailyPracticeState(
      {required final int totalItems,
      required final int currentIndex,
      required final List<Challenge> challenges,
      required final List<PracticeResult> results,
      required final DateTime sessionStartTime,
      final DateTime? currentChallengeStartTime}) = _$DailyPracticeStateImpl;
  const _DailyPracticeState._() : super._();

  @override
  int get totalItems;
  @override
  int get currentIndex;
  @override
  List<Challenge> get challenges;
  @override
  List<PracticeResult> get results;
  @override
  DateTime get sessionStartTime;
  @override
  DateTime? get currentChallengeStartTime;
  @override
  @JsonKey(ignore: true)
  _$$DailyPracticeStateImplCopyWith<_$DailyPracticeStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$PracticeResult {
  String get challengeId => throw _privateConstructorUsedError;
  String get itemId => throw _privateConstructorUsedError;
  bool get correct => throw _privateConstructorUsedError;
  Duration get responseTime => throw _privateConstructorUsedError;
  int get qualityScore => throw _privateConstructorUsedError;
  DateTime get timestamp => throw _privateConstructorUsedError;

  @JsonKey(ignore: true)
  $PracticeResultCopyWith<PracticeResult> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PracticeResultCopyWith<$Res> {
  factory $PracticeResultCopyWith(
          PracticeResult value, $Res Function(PracticeResult) then) =
      _$PracticeResultCopyWithImpl<$Res, PracticeResult>;
  @useResult
  $Res call(
      {String challengeId,
      String itemId,
      bool correct,
      Duration responseTime,
      int qualityScore,
      DateTime timestamp});
}

/// @nodoc
class _$PracticeResultCopyWithImpl<$Res, $Val extends PracticeResult>
    implements $PracticeResultCopyWith<$Res> {
  _$PracticeResultCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? challengeId = null,
    Object? itemId = null,
    Object? correct = null,
    Object? responseTime = null,
    Object? qualityScore = null,
    Object? timestamp = null,
  }) {
    return _then(_value.copyWith(
      challengeId: null == challengeId
          ? _value.challengeId
          : challengeId // ignore: cast_nullable_to_non_nullable
              as String,
      itemId: null == itemId
          ? _value.itemId
          : itemId // ignore: cast_nullable_to_non_nullable
              as String,
      correct: null == correct
          ? _value.correct
          : correct // ignore: cast_nullable_to_non_nullable
              as bool,
      responseTime: null == responseTime
          ? _value.responseTime
          : responseTime // ignore: cast_nullable_to_non_nullable
              as Duration,
      qualityScore: null == qualityScore
          ? _value.qualityScore
          : qualityScore // ignore: cast_nullable_to_non_nullable
              as int,
      timestamp: null == timestamp
          ? _value.timestamp
          : timestamp // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$PracticeResultImplCopyWith<$Res>
    implements $PracticeResultCopyWith<$Res> {
  factory _$$PracticeResultImplCopyWith(_$PracticeResultImpl value,
          $Res Function(_$PracticeResultImpl) then) =
      __$$PracticeResultImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String challengeId,
      String itemId,
      bool correct,
      Duration responseTime,
      int qualityScore,
      DateTime timestamp});
}

/// @nodoc
class __$$PracticeResultImplCopyWithImpl<$Res>
    extends _$PracticeResultCopyWithImpl<$Res, _$PracticeResultImpl>
    implements _$$PracticeResultImplCopyWith<$Res> {
  __$$PracticeResultImplCopyWithImpl(
      _$PracticeResultImpl _value, $Res Function(_$PracticeResultImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? challengeId = null,
    Object? itemId = null,
    Object? correct = null,
    Object? responseTime = null,
    Object? qualityScore = null,
    Object? timestamp = null,
  }) {
    return _then(_$PracticeResultImpl(
      challengeId: null == challengeId
          ? _value.challengeId
          : challengeId // ignore: cast_nullable_to_non_nullable
              as String,
      itemId: null == itemId
          ? _value.itemId
          : itemId // ignore: cast_nullable_to_non_nullable
              as String,
      correct: null == correct
          ? _value.correct
          : correct // ignore: cast_nullable_to_non_nullable
              as bool,
      responseTime: null == responseTime
          ? _value.responseTime
          : responseTime // ignore: cast_nullable_to_non_nullable
              as Duration,
      qualityScore: null == qualityScore
          ? _value.qualityScore
          : qualityScore // ignore: cast_nullable_to_non_nullable
              as int,
      timestamp: null == timestamp
          ? _value.timestamp
          : timestamp // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ));
  }
}

/// @nodoc

class _$PracticeResultImpl implements _PracticeResult {
  const _$PracticeResultImpl(
      {required this.challengeId,
      required this.itemId,
      required this.correct,
      required this.responseTime,
      required this.qualityScore,
      required this.timestamp});

  @override
  final String challengeId;
  @override
  final String itemId;
  @override
  final bool correct;
  @override
  final Duration responseTime;
  @override
  final int qualityScore;
  @override
  final DateTime timestamp;

  @override
  String toString() {
    return 'PracticeResult(challengeId: $challengeId, itemId: $itemId, correct: $correct, responseTime: $responseTime, qualityScore: $qualityScore, timestamp: $timestamp)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PracticeResultImpl &&
            (identical(other.challengeId, challengeId) ||
                other.challengeId == challengeId) &&
            (identical(other.itemId, itemId) || other.itemId == itemId) &&
            (identical(other.correct, correct) || other.correct == correct) &&
            (identical(other.responseTime, responseTime) ||
                other.responseTime == responseTime) &&
            (identical(other.qualityScore, qualityScore) ||
                other.qualityScore == qualityScore) &&
            (identical(other.timestamp, timestamp) ||
                other.timestamp == timestamp));
  }

  @override
  int get hashCode => Object.hash(runtimeType, challengeId, itemId, correct,
      responseTime, qualityScore, timestamp);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$PracticeResultImplCopyWith<_$PracticeResultImpl> get copyWith =>
      __$$PracticeResultImplCopyWithImpl<_$PracticeResultImpl>(
          this, _$identity);
}

abstract class _PracticeResult implements PracticeResult {
  const factory _PracticeResult(
      {required final String challengeId,
      required final String itemId,
      required final bool correct,
      required final Duration responseTime,
      required final int qualityScore,
      required final DateTime timestamp}) = _$PracticeResultImpl;

  @override
  String get challengeId;
  @override
  String get itemId;
  @override
  bool get correct;
  @override
  Duration get responseTime;
  @override
  int get qualityScore;
  @override
  DateTime get timestamp;
  @override
  @JsonKey(ignore: true)
  _$$PracticeResultImplCopyWith<_$PracticeResultImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
