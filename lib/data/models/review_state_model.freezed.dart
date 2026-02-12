// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'review_state_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

ReviewStateModel _$ReviewStateModelFromJson(Map<String, dynamic> json) {
  return _ReviewStateModel.fromJson(json);
}

/// @nodoc
mixin _$ReviewStateModel {
  @HiveField(0)
  String get itemId => throw _privateConstructorUsedError;
  @HiveField(1)
  int get interval => throw _privateConstructorUsedError;
  @HiveField(2)
  int get repetitions => throw _privateConstructorUsedError;
  @HiveField(3)
  double get easiness => throw _privateConstructorUsedError;
  @HiveField(4)
  DateTime get nextReview => throw _privateConstructorUsedError;
  @HiveField(5)
  DateTime? get lastReviewed => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $ReviewStateModelCopyWith<ReviewStateModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ReviewStateModelCopyWith<$Res> {
  factory $ReviewStateModelCopyWith(
          ReviewStateModel value, $Res Function(ReviewStateModel) then) =
      _$ReviewStateModelCopyWithImpl<$Res, ReviewStateModel>;
  @useResult
  $Res call(
      {@HiveField(0) String itemId,
      @HiveField(1) int interval,
      @HiveField(2) int repetitions,
      @HiveField(3) double easiness,
      @HiveField(4) DateTime nextReview,
      @HiveField(5) DateTime? lastReviewed});
}

/// @nodoc
class _$ReviewStateModelCopyWithImpl<$Res, $Val extends ReviewStateModel>
    implements $ReviewStateModelCopyWith<$Res> {
  _$ReviewStateModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? itemId = null,
    Object? interval = null,
    Object? repetitions = null,
    Object? easiness = null,
    Object? nextReview = null,
    Object? lastReviewed = freezed,
  }) {
    return _then(_value.copyWith(
      itemId: null == itemId
          ? _value.itemId
          : itemId // ignore: cast_nullable_to_non_nullable
              as String,
      interval: null == interval
          ? _value.interval
          : interval // ignore: cast_nullable_to_non_nullable
              as int,
      repetitions: null == repetitions
          ? _value.repetitions
          : repetitions // ignore: cast_nullable_to_non_nullable
              as int,
      easiness: null == easiness
          ? _value.easiness
          : easiness // ignore: cast_nullable_to_non_nullable
              as double,
      nextReview: null == nextReview
          ? _value.nextReview
          : nextReview // ignore: cast_nullable_to_non_nullable
              as DateTime,
      lastReviewed: freezed == lastReviewed
          ? _value.lastReviewed
          : lastReviewed // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ReviewStateModelImplCopyWith<$Res>
    implements $ReviewStateModelCopyWith<$Res> {
  factory _$$ReviewStateModelImplCopyWith(_$ReviewStateModelImpl value,
          $Res Function(_$ReviewStateModelImpl) then) =
      __$$ReviewStateModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@HiveField(0) String itemId,
      @HiveField(1) int interval,
      @HiveField(2) int repetitions,
      @HiveField(3) double easiness,
      @HiveField(4) DateTime nextReview,
      @HiveField(5) DateTime? lastReviewed});
}

/// @nodoc
class __$$ReviewStateModelImplCopyWithImpl<$Res>
    extends _$ReviewStateModelCopyWithImpl<$Res, _$ReviewStateModelImpl>
    implements _$$ReviewStateModelImplCopyWith<$Res> {
  __$$ReviewStateModelImplCopyWithImpl(_$ReviewStateModelImpl _value,
      $Res Function(_$ReviewStateModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? itemId = null,
    Object? interval = null,
    Object? repetitions = null,
    Object? easiness = null,
    Object? nextReview = null,
    Object? lastReviewed = freezed,
  }) {
    return _then(_$ReviewStateModelImpl(
      itemId: null == itemId
          ? _value.itemId
          : itemId // ignore: cast_nullable_to_non_nullable
              as String,
      interval: null == interval
          ? _value.interval
          : interval // ignore: cast_nullable_to_non_nullable
              as int,
      repetitions: null == repetitions
          ? _value.repetitions
          : repetitions // ignore: cast_nullable_to_non_nullable
              as int,
      easiness: null == easiness
          ? _value.easiness
          : easiness // ignore: cast_nullable_to_non_nullable
              as double,
      nextReview: null == nextReview
          ? _value.nextReview
          : nextReview // ignore: cast_nullable_to_non_nullable
              as DateTime,
      lastReviewed: freezed == lastReviewed
          ? _value.lastReviewed
          : lastReviewed // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
@HiveType(typeId: 0)
class _$ReviewStateModelImpl implements _ReviewStateModel {
  const _$ReviewStateModelImpl(
      {@HiveField(0) required this.itemId,
      @HiveField(1) this.interval = 1,
      @HiveField(2) this.repetitions = 0,
      @HiveField(3) this.easiness = 2.5,
      @HiveField(4) required this.nextReview,
      @HiveField(5) this.lastReviewed});

  factory _$ReviewStateModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$ReviewStateModelImplFromJson(json);

  @override
  @HiveField(0)
  final String itemId;
  @override
  @JsonKey()
  @HiveField(1)
  final int interval;
  @override
  @JsonKey()
  @HiveField(2)
  final int repetitions;
  @override
  @JsonKey()
  @HiveField(3)
  final double easiness;
  @override
  @HiveField(4)
  final DateTime nextReview;
  @override
  @HiveField(5)
  final DateTime? lastReviewed;

  @override
  String toString() {
    return 'ReviewStateModel(itemId: $itemId, interval: $interval, repetitions: $repetitions, easiness: $easiness, nextReview: $nextReview, lastReviewed: $lastReviewed)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ReviewStateModelImpl &&
            (identical(other.itemId, itemId) || other.itemId == itemId) &&
            (identical(other.interval, interval) ||
                other.interval == interval) &&
            (identical(other.repetitions, repetitions) ||
                other.repetitions == repetitions) &&
            (identical(other.easiness, easiness) ||
                other.easiness == easiness) &&
            (identical(other.nextReview, nextReview) ||
                other.nextReview == nextReview) &&
            (identical(other.lastReviewed, lastReviewed) ||
                other.lastReviewed == lastReviewed));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, itemId, interval, repetitions,
      easiness, nextReview, lastReviewed);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ReviewStateModelImplCopyWith<_$ReviewStateModelImpl> get copyWith =>
      __$$ReviewStateModelImplCopyWithImpl<_$ReviewStateModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ReviewStateModelImplToJson(
      this,
    );
  }
}

abstract class _ReviewStateModel implements ReviewStateModel {
  const factory _ReviewStateModel(
      {@HiveField(0) required final String itemId,
      @HiveField(1) final int interval,
      @HiveField(2) final int repetitions,
      @HiveField(3) final double easiness,
      @HiveField(4) required final DateTime nextReview,
      @HiveField(5) final DateTime? lastReviewed}) = _$ReviewStateModelImpl;

  factory _ReviewStateModel.fromJson(Map<String, dynamic> json) =
      _$ReviewStateModelImpl.fromJson;

  @override
  @HiveField(0)
  String get itemId;
  @override
  @HiveField(1)
  int get interval;
  @override
  @HiveField(2)
  int get repetitions;
  @override
  @HiveField(3)
  double get easiness;
  @override
  @HiveField(4)
  DateTime get nextReview;
  @override
  @HiveField(5)
  DateTime? get lastReviewed;
  @override
  @JsonKey(ignore: true)
  _$$ReviewStateModelImplCopyWith<_$ReviewStateModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
