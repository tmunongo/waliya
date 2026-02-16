// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'fidel_practice_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$FidelPracticeState {
  String get fidelBase => throw _privateConstructorUsedError; // e.g., "ቀ"
  int get currentRound => throw _privateConstructorUsedError; // 1-3 rounds
  int get totalRounds => throw _privateConstructorUsedError;
  int get currentChallengeIndex => throw _privateConstructorUsedError;
  List<Challenge> get challenges => throw _privateConstructorUsedError;
  List<FidelPracticeResult> get results => throw _privateConstructorUsedError;
  DateTime get sessionStartTime => throw _privateConstructorUsedError;
  DateTime? get currentChallengeStartTime => throw _privateConstructorUsedError;

  @JsonKey(ignore: true)
  $FidelPracticeStateCopyWith<FidelPracticeState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $FidelPracticeStateCopyWith<$Res> {
  factory $FidelPracticeStateCopyWith(
          FidelPracticeState value, $Res Function(FidelPracticeState) then) =
      _$FidelPracticeStateCopyWithImpl<$Res, FidelPracticeState>;
  @useResult
  $Res call(
      {String fidelBase,
      int currentRound,
      int totalRounds,
      int currentChallengeIndex,
      List<Challenge> challenges,
      List<FidelPracticeResult> results,
      DateTime sessionStartTime,
      DateTime? currentChallengeStartTime});
}

/// @nodoc
class _$FidelPracticeStateCopyWithImpl<$Res, $Val extends FidelPracticeState>
    implements $FidelPracticeStateCopyWith<$Res> {
  _$FidelPracticeStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? fidelBase = null,
    Object? currentRound = null,
    Object? totalRounds = null,
    Object? currentChallengeIndex = null,
    Object? challenges = null,
    Object? results = null,
    Object? sessionStartTime = null,
    Object? currentChallengeStartTime = freezed,
  }) {
    return _then(_value.copyWith(
      fidelBase: null == fidelBase
          ? _value.fidelBase
          : fidelBase // ignore: cast_nullable_to_non_nullable
              as String,
      currentRound: null == currentRound
          ? _value.currentRound
          : currentRound // ignore: cast_nullable_to_non_nullable
              as int,
      totalRounds: null == totalRounds
          ? _value.totalRounds
          : totalRounds // ignore: cast_nullable_to_non_nullable
              as int,
      currentChallengeIndex: null == currentChallengeIndex
          ? _value.currentChallengeIndex
          : currentChallengeIndex // ignore: cast_nullable_to_non_nullable
              as int,
      challenges: null == challenges
          ? _value.challenges
          : challenges // ignore: cast_nullable_to_non_nullable
              as List<Challenge>,
      results: null == results
          ? _value.results
          : results // ignore: cast_nullable_to_non_nullable
              as List<FidelPracticeResult>,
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
abstract class _$$FidelPracticeStateImplCopyWith<$Res>
    implements $FidelPracticeStateCopyWith<$Res> {
  factory _$$FidelPracticeStateImplCopyWith(_$FidelPracticeStateImpl value,
          $Res Function(_$FidelPracticeStateImpl) then) =
      __$$FidelPracticeStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String fidelBase,
      int currentRound,
      int totalRounds,
      int currentChallengeIndex,
      List<Challenge> challenges,
      List<FidelPracticeResult> results,
      DateTime sessionStartTime,
      DateTime? currentChallengeStartTime});
}

/// @nodoc
class __$$FidelPracticeStateImplCopyWithImpl<$Res>
    extends _$FidelPracticeStateCopyWithImpl<$Res, _$FidelPracticeStateImpl>
    implements _$$FidelPracticeStateImplCopyWith<$Res> {
  __$$FidelPracticeStateImplCopyWithImpl(_$FidelPracticeStateImpl _value,
      $Res Function(_$FidelPracticeStateImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? fidelBase = null,
    Object? currentRound = null,
    Object? totalRounds = null,
    Object? currentChallengeIndex = null,
    Object? challenges = null,
    Object? results = null,
    Object? sessionStartTime = null,
    Object? currentChallengeStartTime = freezed,
  }) {
    return _then(_$FidelPracticeStateImpl(
      fidelBase: null == fidelBase
          ? _value.fidelBase
          : fidelBase // ignore: cast_nullable_to_non_nullable
              as String,
      currentRound: null == currentRound
          ? _value.currentRound
          : currentRound // ignore: cast_nullable_to_non_nullable
              as int,
      totalRounds: null == totalRounds
          ? _value.totalRounds
          : totalRounds // ignore: cast_nullable_to_non_nullable
              as int,
      currentChallengeIndex: null == currentChallengeIndex
          ? _value.currentChallengeIndex
          : currentChallengeIndex // ignore: cast_nullable_to_non_nullable
              as int,
      challenges: null == challenges
          ? _value._challenges
          : challenges // ignore: cast_nullable_to_non_nullable
              as List<Challenge>,
      results: null == results
          ? _value._results
          : results // ignore: cast_nullable_to_non_nullable
              as List<FidelPracticeResult>,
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

class _$FidelPracticeStateImpl extends _FidelPracticeState {
  const _$FidelPracticeStateImpl(
      {required this.fidelBase,
      required this.currentRound,
      required this.totalRounds,
      required this.currentChallengeIndex,
      required final List<Challenge> challenges,
      required final List<FidelPracticeResult> results,
      required this.sessionStartTime,
      this.currentChallengeStartTime})
      : _challenges = challenges,
        _results = results,
        super._();

  @override
  final String fidelBase;
// e.g., "ቀ"
  @override
  final int currentRound;
// 1-3 rounds
  @override
  final int totalRounds;
  @override
  final int currentChallengeIndex;
  final List<Challenge> _challenges;
  @override
  List<Challenge> get challenges {
    if (_challenges is EqualUnmodifiableListView) return _challenges;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_challenges);
  }

  final List<FidelPracticeResult> _results;
  @override
  List<FidelPracticeResult> get results {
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
    return 'FidelPracticeState(fidelBase: $fidelBase, currentRound: $currentRound, totalRounds: $totalRounds, currentChallengeIndex: $currentChallengeIndex, challenges: $challenges, results: $results, sessionStartTime: $sessionStartTime, currentChallengeStartTime: $currentChallengeStartTime)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FidelPracticeStateImpl &&
            (identical(other.fidelBase, fidelBase) ||
                other.fidelBase == fidelBase) &&
            (identical(other.currentRound, currentRound) ||
                other.currentRound == currentRound) &&
            (identical(other.totalRounds, totalRounds) ||
                other.totalRounds == totalRounds) &&
            (identical(other.currentChallengeIndex, currentChallengeIndex) ||
                other.currentChallengeIndex == currentChallengeIndex) &&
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
      fidelBase,
      currentRound,
      totalRounds,
      currentChallengeIndex,
      const DeepCollectionEquality().hash(_challenges),
      const DeepCollectionEquality().hash(_results),
      sessionStartTime,
      currentChallengeStartTime);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$FidelPracticeStateImplCopyWith<_$FidelPracticeStateImpl> get copyWith =>
      __$$FidelPracticeStateImplCopyWithImpl<_$FidelPracticeStateImpl>(
          this, _$identity);
}

abstract class _FidelPracticeState extends FidelPracticeState {
  const factory _FidelPracticeState(
      {required final String fidelBase,
      required final int currentRound,
      required final int totalRounds,
      required final int currentChallengeIndex,
      required final List<Challenge> challenges,
      required final List<FidelPracticeResult> results,
      required final DateTime sessionStartTime,
      final DateTime? currentChallengeStartTime}) = _$FidelPracticeStateImpl;
  const _FidelPracticeState._() : super._();

  @override
  String get fidelBase;
  @override // e.g., "ቀ"
  int get currentRound;
  @override // 1-3 rounds
  int get totalRounds;
  @override
  int get currentChallengeIndex;
  @override
  List<Challenge> get challenges;
  @override
  List<FidelPracticeResult> get results;
  @override
  DateTime get sessionStartTime;
  @override
  DateTime? get currentChallengeStartTime;
  @override
  @JsonKey(ignore: true)
  _$$FidelPracticeStateImplCopyWith<_$FidelPracticeStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$FidelPracticeResult {
  String get challengeId => throw _privateConstructorUsedError;
  String get fidelCharacter => throw _privateConstructorUsedError;
  String get sound => throw _privateConstructorUsedError;
  bool get correct => throw _privateConstructorUsedError;
  Duration get responseTime => throw _privateConstructorUsedError;
  DateTime get timestamp => throw _privateConstructorUsedError;

  @JsonKey(ignore: true)
  $FidelPracticeResultCopyWith<FidelPracticeResult> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $FidelPracticeResultCopyWith<$Res> {
  factory $FidelPracticeResultCopyWith(
          FidelPracticeResult value, $Res Function(FidelPracticeResult) then) =
      _$FidelPracticeResultCopyWithImpl<$Res, FidelPracticeResult>;
  @useResult
  $Res call(
      {String challengeId,
      String fidelCharacter,
      String sound,
      bool correct,
      Duration responseTime,
      DateTime timestamp});
}

/// @nodoc
class _$FidelPracticeResultCopyWithImpl<$Res, $Val extends FidelPracticeResult>
    implements $FidelPracticeResultCopyWith<$Res> {
  _$FidelPracticeResultCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? challengeId = null,
    Object? fidelCharacter = null,
    Object? sound = null,
    Object? correct = null,
    Object? responseTime = null,
    Object? timestamp = null,
  }) {
    return _then(_value.copyWith(
      challengeId: null == challengeId
          ? _value.challengeId
          : challengeId // ignore: cast_nullable_to_non_nullable
              as String,
      fidelCharacter: null == fidelCharacter
          ? _value.fidelCharacter
          : fidelCharacter // ignore: cast_nullable_to_non_nullable
              as String,
      sound: null == sound
          ? _value.sound
          : sound // ignore: cast_nullable_to_non_nullable
              as String,
      correct: null == correct
          ? _value.correct
          : correct // ignore: cast_nullable_to_non_nullable
              as bool,
      responseTime: null == responseTime
          ? _value.responseTime
          : responseTime // ignore: cast_nullable_to_non_nullable
              as Duration,
      timestamp: null == timestamp
          ? _value.timestamp
          : timestamp // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$FidelPracticeResultImplCopyWith<$Res>
    implements $FidelPracticeResultCopyWith<$Res> {
  factory _$$FidelPracticeResultImplCopyWith(_$FidelPracticeResultImpl value,
          $Res Function(_$FidelPracticeResultImpl) then) =
      __$$FidelPracticeResultImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String challengeId,
      String fidelCharacter,
      String sound,
      bool correct,
      Duration responseTime,
      DateTime timestamp});
}

/// @nodoc
class __$$FidelPracticeResultImplCopyWithImpl<$Res>
    extends _$FidelPracticeResultCopyWithImpl<$Res, _$FidelPracticeResultImpl>
    implements _$$FidelPracticeResultImplCopyWith<$Res> {
  __$$FidelPracticeResultImplCopyWithImpl(_$FidelPracticeResultImpl _value,
      $Res Function(_$FidelPracticeResultImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? challengeId = null,
    Object? fidelCharacter = null,
    Object? sound = null,
    Object? correct = null,
    Object? responseTime = null,
    Object? timestamp = null,
  }) {
    return _then(_$FidelPracticeResultImpl(
      challengeId: null == challengeId
          ? _value.challengeId
          : challengeId // ignore: cast_nullable_to_non_nullable
              as String,
      fidelCharacter: null == fidelCharacter
          ? _value.fidelCharacter
          : fidelCharacter // ignore: cast_nullable_to_non_nullable
              as String,
      sound: null == sound
          ? _value.sound
          : sound // ignore: cast_nullable_to_non_nullable
              as String,
      correct: null == correct
          ? _value.correct
          : correct // ignore: cast_nullable_to_non_nullable
              as bool,
      responseTime: null == responseTime
          ? _value.responseTime
          : responseTime // ignore: cast_nullable_to_non_nullable
              as Duration,
      timestamp: null == timestamp
          ? _value.timestamp
          : timestamp // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ));
  }
}

/// @nodoc

class _$FidelPracticeResultImpl implements _FidelPracticeResult {
  const _$FidelPracticeResultImpl(
      {required this.challengeId,
      required this.fidelCharacter,
      required this.sound,
      required this.correct,
      required this.responseTime,
      required this.timestamp});

  @override
  final String challengeId;
  @override
  final String fidelCharacter;
  @override
  final String sound;
  @override
  final bool correct;
  @override
  final Duration responseTime;
  @override
  final DateTime timestamp;

  @override
  String toString() {
    return 'FidelPracticeResult(challengeId: $challengeId, fidelCharacter: $fidelCharacter, sound: $sound, correct: $correct, responseTime: $responseTime, timestamp: $timestamp)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FidelPracticeResultImpl &&
            (identical(other.challengeId, challengeId) ||
                other.challengeId == challengeId) &&
            (identical(other.fidelCharacter, fidelCharacter) ||
                other.fidelCharacter == fidelCharacter) &&
            (identical(other.sound, sound) || other.sound == sound) &&
            (identical(other.correct, correct) || other.correct == correct) &&
            (identical(other.responseTime, responseTime) ||
                other.responseTime == responseTime) &&
            (identical(other.timestamp, timestamp) ||
                other.timestamp == timestamp));
  }

  @override
  int get hashCode => Object.hash(runtimeType, challengeId, fidelCharacter,
      sound, correct, responseTime, timestamp);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$FidelPracticeResultImplCopyWith<_$FidelPracticeResultImpl> get copyWith =>
      __$$FidelPracticeResultImplCopyWithImpl<_$FidelPracticeResultImpl>(
          this, _$identity);
}

abstract class _FidelPracticeResult implements FidelPracticeResult {
  const factory _FidelPracticeResult(
      {required final String challengeId,
      required final String fidelCharacter,
      required final String sound,
      required final bool correct,
      required final Duration responseTime,
      required final DateTime timestamp}) = _$FidelPracticeResultImpl;

  @override
  String get challengeId;
  @override
  String get fidelCharacter;
  @override
  String get sound;
  @override
  bool get correct;
  @override
  Duration get responseTime;
  @override
  DateTime get timestamp;
  @override
  @JsonKey(ignore: true)
  _$$FidelPracticeResultImplCopyWith<_$FidelPracticeResultImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
