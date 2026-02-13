// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'progression_state_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

ProgressionStateModel _$ProgressionStateModelFromJson(
    Map<String, dynamic> json) {
  return _ProgressionStateModel.fromJson(json);
}

/// @nodoc
mixin _$ProgressionStateModel {
  @HiveField(0)
  int get highestFloorReached => throw _privateConstructorUsedError;
  @HiveField(1)
  int get currentFloor => throw _privateConstructorUsedError;
  @HiveField(2)
  int get totalChallengesCompleted => throw _privateConstructorUsedError;
  @HiveField(3)
  int get totalCorrectAnswers => throw _privateConstructorUsedError;
  @HiveField(4)
  int get perfectFloorsCount => throw _privateConstructorUsedError;
  @HiveField(5)
  int get dailyStreak => throw _privateConstructorUsedError;
  @HiveField(6)
  DateTime? get lastPlayedDate => throw _privateConstructorUsedError;
  @HiveField(7)
  Map<String, int> get categoryMastery => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $ProgressionStateModelCopyWith<ProgressionStateModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ProgressionStateModelCopyWith<$Res> {
  factory $ProgressionStateModelCopyWith(ProgressionStateModel value,
          $Res Function(ProgressionStateModel) then) =
      _$ProgressionStateModelCopyWithImpl<$Res, ProgressionStateModel>;
  @useResult
  $Res call(
      {@HiveField(0) int highestFloorReached,
      @HiveField(1) int currentFloor,
      @HiveField(2) int totalChallengesCompleted,
      @HiveField(3) int totalCorrectAnswers,
      @HiveField(4) int perfectFloorsCount,
      @HiveField(5) int dailyStreak,
      @HiveField(6) DateTime? lastPlayedDate,
      @HiveField(7) Map<String, int> categoryMastery});
}

/// @nodoc
class _$ProgressionStateModelCopyWithImpl<$Res,
        $Val extends ProgressionStateModel>
    implements $ProgressionStateModelCopyWith<$Res> {
  _$ProgressionStateModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? highestFloorReached = null,
    Object? currentFloor = null,
    Object? totalChallengesCompleted = null,
    Object? totalCorrectAnswers = null,
    Object? perfectFloorsCount = null,
    Object? dailyStreak = null,
    Object? lastPlayedDate = freezed,
    Object? categoryMastery = null,
  }) {
    return _then(_value.copyWith(
      highestFloorReached: null == highestFloorReached
          ? _value.highestFloorReached
          : highestFloorReached // ignore: cast_nullable_to_non_nullable
              as int,
      currentFloor: null == currentFloor
          ? _value.currentFloor
          : currentFloor // ignore: cast_nullable_to_non_nullable
              as int,
      totalChallengesCompleted: null == totalChallengesCompleted
          ? _value.totalChallengesCompleted
          : totalChallengesCompleted // ignore: cast_nullable_to_non_nullable
              as int,
      totalCorrectAnswers: null == totalCorrectAnswers
          ? _value.totalCorrectAnswers
          : totalCorrectAnswers // ignore: cast_nullable_to_non_nullable
              as int,
      perfectFloorsCount: null == perfectFloorsCount
          ? _value.perfectFloorsCount
          : perfectFloorsCount // ignore: cast_nullable_to_non_nullable
              as int,
      dailyStreak: null == dailyStreak
          ? _value.dailyStreak
          : dailyStreak // ignore: cast_nullable_to_non_nullable
              as int,
      lastPlayedDate: freezed == lastPlayedDate
          ? _value.lastPlayedDate
          : lastPlayedDate // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      categoryMastery: null == categoryMastery
          ? _value.categoryMastery
          : categoryMastery // ignore: cast_nullable_to_non_nullable
              as Map<String, int>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ProgressionStateModelImplCopyWith<$Res>
    implements $ProgressionStateModelCopyWith<$Res> {
  factory _$$ProgressionStateModelImplCopyWith(
          _$ProgressionStateModelImpl value,
          $Res Function(_$ProgressionStateModelImpl) then) =
      __$$ProgressionStateModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@HiveField(0) int highestFloorReached,
      @HiveField(1) int currentFloor,
      @HiveField(2) int totalChallengesCompleted,
      @HiveField(3) int totalCorrectAnswers,
      @HiveField(4) int perfectFloorsCount,
      @HiveField(5) int dailyStreak,
      @HiveField(6) DateTime? lastPlayedDate,
      @HiveField(7) Map<String, int> categoryMastery});
}

/// @nodoc
class __$$ProgressionStateModelImplCopyWithImpl<$Res>
    extends _$ProgressionStateModelCopyWithImpl<$Res,
        _$ProgressionStateModelImpl>
    implements _$$ProgressionStateModelImplCopyWith<$Res> {
  __$$ProgressionStateModelImplCopyWithImpl(_$ProgressionStateModelImpl _value,
      $Res Function(_$ProgressionStateModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? highestFloorReached = null,
    Object? currentFloor = null,
    Object? totalChallengesCompleted = null,
    Object? totalCorrectAnswers = null,
    Object? perfectFloorsCount = null,
    Object? dailyStreak = null,
    Object? lastPlayedDate = freezed,
    Object? categoryMastery = null,
  }) {
    return _then(_$ProgressionStateModelImpl(
      highestFloorReached: null == highestFloorReached
          ? _value.highestFloorReached
          : highestFloorReached // ignore: cast_nullable_to_non_nullable
              as int,
      currentFloor: null == currentFloor
          ? _value.currentFloor
          : currentFloor // ignore: cast_nullable_to_non_nullable
              as int,
      totalChallengesCompleted: null == totalChallengesCompleted
          ? _value.totalChallengesCompleted
          : totalChallengesCompleted // ignore: cast_nullable_to_non_nullable
              as int,
      totalCorrectAnswers: null == totalCorrectAnswers
          ? _value.totalCorrectAnswers
          : totalCorrectAnswers // ignore: cast_nullable_to_non_nullable
              as int,
      perfectFloorsCount: null == perfectFloorsCount
          ? _value.perfectFloorsCount
          : perfectFloorsCount // ignore: cast_nullable_to_non_nullable
              as int,
      dailyStreak: null == dailyStreak
          ? _value.dailyStreak
          : dailyStreak // ignore: cast_nullable_to_non_nullable
              as int,
      lastPlayedDate: freezed == lastPlayedDate
          ? _value.lastPlayedDate
          : lastPlayedDate // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      categoryMastery: null == categoryMastery
          ? _value._categoryMastery
          : categoryMastery // ignore: cast_nullable_to_non_nullable
              as Map<String, int>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ProgressionStateModelImpl implements _ProgressionStateModel {
  const _$ProgressionStateModelImpl(
      {@HiveField(0) this.highestFloorReached = 1,
      @HiveField(1) this.currentFloor = 1,
      @HiveField(2) this.totalChallengesCompleted = 0,
      @HiveField(3) this.totalCorrectAnswers = 0,
      @HiveField(4) this.perfectFloorsCount = 0,
      @HiveField(5) this.dailyStreak = 0,
      @HiveField(6) this.lastPlayedDate,
      @HiveField(7) final Map<String, int> categoryMastery = const {}})
      : _categoryMastery = categoryMastery;

  factory _$ProgressionStateModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$ProgressionStateModelImplFromJson(json);

  @override
  @JsonKey()
  @HiveField(0)
  final int highestFloorReached;
  @override
  @JsonKey()
  @HiveField(1)
  final int currentFloor;
  @override
  @JsonKey()
  @HiveField(2)
  final int totalChallengesCompleted;
  @override
  @JsonKey()
  @HiveField(3)
  final int totalCorrectAnswers;
  @override
  @JsonKey()
  @HiveField(4)
  final int perfectFloorsCount;
  @override
  @JsonKey()
  @HiveField(5)
  final int dailyStreak;
  @override
  @HiveField(6)
  final DateTime? lastPlayedDate;
  final Map<String, int> _categoryMastery;
  @override
  @JsonKey()
  @HiveField(7)
  Map<String, int> get categoryMastery {
    if (_categoryMastery is EqualUnmodifiableMapView) return _categoryMastery;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_categoryMastery);
  }

  @override
  String toString() {
    return 'ProgressionStateModel(highestFloorReached: $highestFloorReached, currentFloor: $currentFloor, totalChallengesCompleted: $totalChallengesCompleted, totalCorrectAnswers: $totalCorrectAnswers, perfectFloorsCount: $perfectFloorsCount, dailyStreak: $dailyStreak, lastPlayedDate: $lastPlayedDate, categoryMastery: $categoryMastery)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ProgressionStateModelImpl &&
            (identical(other.highestFloorReached, highestFloorReached) ||
                other.highestFloorReached == highestFloorReached) &&
            (identical(other.currentFloor, currentFloor) ||
                other.currentFloor == currentFloor) &&
            (identical(
                    other.totalChallengesCompleted, totalChallengesCompleted) ||
                other.totalChallengesCompleted == totalChallengesCompleted) &&
            (identical(other.totalCorrectAnswers, totalCorrectAnswers) ||
                other.totalCorrectAnswers == totalCorrectAnswers) &&
            (identical(other.perfectFloorsCount, perfectFloorsCount) ||
                other.perfectFloorsCount == perfectFloorsCount) &&
            (identical(other.dailyStreak, dailyStreak) ||
                other.dailyStreak == dailyStreak) &&
            (identical(other.lastPlayedDate, lastPlayedDate) ||
                other.lastPlayedDate == lastPlayedDate) &&
            const DeepCollectionEquality()
                .equals(other._categoryMastery, _categoryMastery));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      highestFloorReached,
      currentFloor,
      totalChallengesCompleted,
      totalCorrectAnswers,
      perfectFloorsCount,
      dailyStreak,
      lastPlayedDate,
      const DeepCollectionEquality().hash(_categoryMastery));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ProgressionStateModelImplCopyWith<_$ProgressionStateModelImpl>
      get copyWith => __$$ProgressionStateModelImplCopyWithImpl<
          _$ProgressionStateModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ProgressionStateModelImplToJson(
      this,
    );
  }
}

abstract class _ProgressionStateModel implements ProgressionStateModel {
  const factory _ProgressionStateModel(
          {@HiveField(0) final int highestFloorReached,
          @HiveField(1) final int currentFloor,
          @HiveField(2) final int totalChallengesCompleted,
          @HiveField(3) final int totalCorrectAnswers,
          @HiveField(4) final int perfectFloorsCount,
          @HiveField(5) final int dailyStreak,
          @HiveField(6) final DateTime? lastPlayedDate,
          @HiveField(7) final Map<String, int> categoryMastery}) =
      _$ProgressionStateModelImpl;

  factory _ProgressionStateModel.fromJson(Map<String, dynamic> json) =
      _$ProgressionStateModelImpl.fromJson;

  @override
  @HiveField(0)
  int get highestFloorReached;
  @override
  @HiveField(1)
  int get currentFloor;
  @override
  @HiveField(2)
  int get totalChallengesCompleted;
  @override
  @HiveField(3)
  int get totalCorrectAnswers;
  @override
  @HiveField(4)
  int get perfectFloorsCount;
  @override
  @HiveField(5)
  int get dailyStreak;
  @override
  @HiveField(6)
  DateTime? get lastPlayedDate;
  @override
  @HiveField(7)
  Map<String, int> get categoryMastery;
  @override
  @JsonKey(ignore: true)
  _$$ProgressionStateModelImplCopyWith<_$ProgressionStateModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}
