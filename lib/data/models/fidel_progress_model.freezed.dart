// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'fidel_progress_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

FidelProgressModel _$FidelProgressModelFromJson(Map<String, dynamic> json) {
  return _FidelProgressModel.fromJson(json);
}

/// @nodoc
mixin _$FidelProgressModel {
  @HiveField(0)
  String get fidelBase => throw _privateConstructorUsedError;
  @HiveField(1)
  int get practiceCount => throw _privateConstructorUsedError;
  @HiveField(2)
  int get correctCount => throw _privateConstructorUsedError;
  @HiveField(3)
  int get totalChallenges => throw _privateConstructorUsedError;
  @HiveField(4)
  double get masteryLevel => throw _privateConstructorUsedError; // 0.0 to 1.0
  @HiveField(5)
  DateTime? get lastPracticed => throw _privateConstructorUsedError;
  @HiveField(6)
  bool get unlocked => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $FidelProgressModelCopyWith<FidelProgressModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $FidelProgressModelCopyWith<$Res> {
  factory $FidelProgressModelCopyWith(
          FidelProgressModel value, $Res Function(FidelProgressModel) then) =
      _$FidelProgressModelCopyWithImpl<$Res, FidelProgressModel>;
  @useResult
  $Res call(
      {@HiveField(0) String fidelBase,
      @HiveField(1) int practiceCount,
      @HiveField(2) int correctCount,
      @HiveField(3) int totalChallenges,
      @HiveField(4) double masteryLevel,
      @HiveField(5) DateTime? lastPracticed,
      @HiveField(6) bool unlocked});
}

/// @nodoc
class _$FidelProgressModelCopyWithImpl<$Res, $Val extends FidelProgressModel>
    implements $FidelProgressModelCopyWith<$Res> {
  _$FidelProgressModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? fidelBase = null,
    Object? practiceCount = null,
    Object? correctCount = null,
    Object? totalChallenges = null,
    Object? masteryLevel = null,
    Object? lastPracticed = freezed,
    Object? unlocked = null,
  }) {
    return _then(_value.copyWith(
      fidelBase: null == fidelBase
          ? _value.fidelBase
          : fidelBase // ignore: cast_nullable_to_non_nullable
              as String,
      practiceCount: null == practiceCount
          ? _value.practiceCount
          : practiceCount // ignore: cast_nullable_to_non_nullable
              as int,
      correctCount: null == correctCount
          ? _value.correctCount
          : correctCount // ignore: cast_nullable_to_non_nullable
              as int,
      totalChallenges: null == totalChallenges
          ? _value.totalChallenges
          : totalChallenges // ignore: cast_nullable_to_non_nullable
              as int,
      masteryLevel: null == masteryLevel
          ? _value.masteryLevel
          : masteryLevel // ignore: cast_nullable_to_non_nullable
              as double,
      lastPracticed: freezed == lastPracticed
          ? _value.lastPracticed
          : lastPracticed // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      unlocked: null == unlocked
          ? _value.unlocked
          : unlocked // ignore: cast_nullable_to_non_nullable
              as bool,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$FidelProgressModelImplCopyWith<$Res>
    implements $FidelProgressModelCopyWith<$Res> {
  factory _$$FidelProgressModelImplCopyWith(_$FidelProgressModelImpl value,
          $Res Function(_$FidelProgressModelImpl) then) =
      __$$FidelProgressModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@HiveField(0) String fidelBase,
      @HiveField(1) int practiceCount,
      @HiveField(2) int correctCount,
      @HiveField(3) int totalChallenges,
      @HiveField(4) double masteryLevel,
      @HiveField(5) DateTime? lastPracticed,
      @HiveField(6) bool unlocked});
}

/// @nodoc
class __$$FidelProgressModelImplCopyWithImpl<$Res>
    extends _$FidelProgressModelCopyWithImpl<$Res, _$FidelProgressModelImpl>
    implements _$$FidelProgressModelImplCopyWith<$Res> {
  __$$FidelProgressModelImplCopyWithImpl(_$FidelProgressModelImpl _value,
      $Res Function(_$FidelProgressModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? fidelBase = null,
    Object? practiceCount = null,
    Object? correctCount = null,
    Object? totalChallenges = null,
    Object? masteryLevel = null,
    Object? lastPracticed = freezed,
    Object? unlocked = null,
  }) {
    return _then(_$FidelProgressModelImpl(
      fidelBase: null == fidelBase
          ? _value.fidelBase
          : fidelBase // ignore: cast_nullable_to_non_nullable
              as String,
      practiceCount: null == practiceCount
          ? _value.practiceCount
          : practiceCount // ignore: cast_nullable_to_non_nullable
              as int,
      correctCount: null == correctCount
          ? _value.correctCount
          : correctCount // ignore: cast_nullable_to_non_nullable
              as int,
      totalChallenges: null == totalChallenges
          ? _value.totalChallenges
          : totalChallenges // ignore: cast_nullable_to_non_nullable
              as int,
      masteryLevel: null == masteryLevel
          ? _value.masteryLevel
          : masteryLevel // ignore: cast_nullable_to_non_nullable
              as double,
      lastPracticed: freezed == lastPracticed
          ? _value.lastPracticed
          : lastPracticed // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      unlocked: null == unlocked
          ? _value.unlocked
          : unlocked // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$FidelProgressModelImpl implements _FidelProgressModel {
  const _$FidelProgressModelImpl(
      {@HiveField(0) required this.fidelBase,
      @HiveField(1) this.practiceCount = 0,
      @HiveField(2) this.correctCount = 0,
      @HiveField(3) this.totalChallenges = 0,
      @HiveField(4) this.masteryLevel = 0.0,
      @HiveField(5) this.lastPracticed,
      @HiveField(6) this.unlocked = false});

  factory _$FidelProgressModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$FidelProgressModelImplFromJson(json);

  @override
  @HiveField(0)
  final String fidelBase;
  @override
  @JsonKey()
  @HiveField(1)
  final int practiceCount;
  @override
  @JsonKey()
  @HiveField(2)
  final int correctCount;
  @override
  @JsonKey()
  @HiveField(3)
  final int totalChallenges;
  @override
  @JsonKey()
  @HiveField(4)
  final double masteryLevel;
// 0.0 to 1.0
  @override
  @HiveField(5)
  final DateTime? lastPracticed;
  @override
  @JsonKey()
  @HiveField(6)
  final bool unlocked;

  @override
  String toString() {
    return 'FidelProgressModel(fidelBase: $fidelBase, practiceCount: $practiceCount, correctCount: $correctCount, totalChallenges: $totalChallenges, masteryLevel: $masteryLevel, lastPracticed: $lastPracticed, unlocked: $unlocked)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FidelProgressModelImpl &&
            (identical(other.fidelBase, fidelBase) ||
                other.fidelBase == fidelBase) &&
            (identical(other.practiceCount, practiceCount) ||
                other.practiceCount == practiceCount) &&
            (identical(other.correctCount, correctCount) ||
                other.correctCount == correctCount) &&
            (identical(other.totalChallenges, totalChallenges) ||
                other.totalChallenges == totalChallenges) &&
            (identical(other.masteryLevel, masteryLevel) ||
                other.masteryLevel == masteryLevel) &&
            (identical(other.lastPracticed, lastPracticed) ||
                other.lastPracticed == lastPracticed) &&
            (identical(other.unlocked, unlocked) ||
                other.unlocked == unlocked));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, fidelBase, practiceCount,
      correctCount, totalChallenges, masteryLevel, lastPracticed, unlocked);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$FidelProgressModelImplCopyWith<_$FidelProgressModelImpl> get copyWith =>
      __$$FidelProgressModelImplCopyWithImpl<_$FidelProgressModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$FidelProgressModelImplToJson(
      this,
    );
  }
}

abstract class _FidelProgressModel implements FidelProgressModel {
  const factory _FidelProgressModel(
      {@HiveField(0) required final String fidelBase,
      @HiveField(1) final int practiceCount,
      @HiveField(2) final int correctCount,
      @HiveField(3) final int totalChallenges,
      @HiveField(4) final double masteryLevel,
      @HiveField(5) final DateTime? lastPracticed,
      @HiveField(6) final bool unlocked}) = _$FidelProgressModelImpl;

  factory _FidelProgressModel.fromJson(Map<String, dynamic> json) =
      _$FidelProgressModelImpl.fromJson;

  @override
  @HiveField(0)
  String get fidelBase;
  @override
  @HiveField(1)
  int get practiceCount;
  @override
  @HiveField(2)
  int get correctCount;
  @override
  @HiveField(3)
  int get totalChallenges;
  @override
  @HiveField(4)
  double get masteryLevel;
  @override // 0.0 to 1.0
  @HiveField(5)
  DateTime? get lastPracticed;
  @override
  @HiveField(6)
  bool get unlocked;
  @override
  @JsonKey(ignore: true)
  _$$FidelProgressModelImplCopyWith<_$FidelProgressModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
