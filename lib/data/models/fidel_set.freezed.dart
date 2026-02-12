// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'fidel_set.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

FidelSet _$FidelSetFromJson(Map<String, dynamic> json) {
  return _FidelSet.fromJson(json);
}

/// @nodoc
mixin _$FidelSet {
  String get base => throw _privateConstructorUsedError;
  int get orderIndex => throw _privateConstructorUsedError;
  List<FidelVariation> get variations => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $FidelSetCopyWith<FidelSet> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $FidelSetCopyWith<$Res> {
  factory $FidelSetCopyWith(FidelSet value, $Res Function(FidelSet) then) =
      _$FidelSetCopyWithImpl<$Res, FidelSet>;
  @useResult
  $Res call({String base, int orderIndex, List<FidelVariation> variations});
}

/// @nodoc
class _$FidelSetCopyWithImpl<$Res, $Val extends FidelSet>
    implements $FidelSetCopyWith<$Res> {
  _$FidelSetCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? base = null,
    Object? orderIndex = null,
    Object? variations = null,
  }) {
    return _then(_value.copyWith(
      base: null == base
          ? _value.base
          : base // ignore: cast_nullable_to_non_nullable
              as String,
      orderIndex: null == orderIndex
          ? _value.orderIndex
          : orderIndex // ignore: cast_nullable_to_non_nullable
              as int,
      variations: null == variations
          ? _value.variations
          : variations // ignore: cast_nullable_to_non_nullable
              as List<FidelVariation>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$FidelSetImplCopyWith<$Res>
    implements $FidelSetCopyWith<$Res> {
  factory _$$FidelSetImplCopyWith(
          _$FidelSetImpl value, $Res Function(_$FidelSetImpl) then) =
      __$$FidelSetImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String base, int orderIndex, List<FidelVariation> variations});
}

/// @nodoc
class __$$FidelSetImplCopyWithImpl<$Res>
    extends _$FidelSetCopyWithImpl<$Res, _$FidelSetImpl>
    implements _$$FidelSetImplCopyWith<$Res> {
  __$$FidelSetImplCopyWithImpl(
      _$FidelSetImpl _value, $Res Function(_$FidelSetImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? base = null,
    Object? orderIndex = null,
    Object? variations = null,
  }) {
    return _then(_$FidelSetImpl(
      base: null == base
          ? _value.base
          : base // ignore: cast_nullable_to_non_nullable
              as String,
      orderIndex: null == orderIndex
          ? _value.orderIndex
          : orderIndex // ignore: cast_nullable_to_non_nullable
              as int,
      variations: null == variations
          ? _value._variations
          : variations // ignore: cast_nullable_to_non_nullable
              as List<FidelVariation>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$FidelSetImpl implements _FidelSet {
  const _$FidelSetImpl(
      {required this.base,
      required this.orderIndex,
      required final List<FidelVariation> variations})
      : _variations = variations;

  factory _$FidelSetImpl.fromJson(Map<String, dynamic> json) =>
      _$$FidelSetImplFromJson(json);

  @override
  final String base;
  @override
  final int orderIndex;
  final List<FidelVariation> _variations;
  @override
  List<FidelVariation> get variations {
    if (_variations is EqualUnmodifiableListView) return _variations;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_variations);
  }

  @override
  String toString() {
    return 'FidelSet(base: $base, orderIndex: $orderIndex, variations: $variations)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FidelSetImpl &&
            (identical(other.base, base) || other.base == base) &&
            (identical(other.orderIndex, orderIndex) ||
                other.orderIndex == orderIndex) &&
            const DeepCollectionEquality()
                .equals(other._variations, _variations));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, base, orderIndex,
      const DeepCollectionEquality().hash(_variations));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$FidelSetImplCopyWith<_$FidelSetImpl> get copyWith =>
      __$$FidelSetImplCopyWithImpl<_$FidelSetImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$FidelSetImplToJson(
      this,
    );
  }
}

abstract class _FidelSet implements FidelSet {
  const factory _FidelSet(
      {required final String base,
      required final int orderIndex,
      required final List<FidelVariation> variations}) = _$FidelSetImpl;

  factory _FidelSet.fromJson(Map<String, dynamic> json) =
      _$FidelSetImpl.fromJson;

  @override
  String get base;
  @override
  int get orderIndex;
  @override
  List<FidelVariation> get variations;
  @override
  @JsonKey(ignore: true)
  _$$FidelSetImplCopyWith<_$FidelSetImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

FidelVariation _$FidelVariationFromJson(Map<String, dynamic> json) {
  return _FidelVariation.fromJson(json);
}

/// @nodoc
mixin _$FidelVariation {
  String get fidel => throw _privateConstructorUsedError;
  String get sound => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $FidelVariationCopyWith<FidelVariation> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $FidelVariationCopyWith<$Res> {
  factory $FidelVariationCopyWith(
          FidelVariation value, $Res Function(FidelVariation) then) =
      _$FidelVariationCopyWithImpl<$Res, FidelVariation>;
  @useResult
  $Res call({String fidel, String sound});
}

/// @nodoc
class _$FidelVariationCopyWithImpl<$Res, $Val extends FidelVariation>
    implements $FidelVariationCopyWith<$Res> {
  _$FidelVariationCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? fidel = null,
    Object? sound = null,
  }) {
    return _then(_value.copyWith(
      fidel: null == fidel
          ? _value.fidel
          : fidel // ignore: cast_nullable_to_non_nullable
              as String,
      sound: null == sound
          ? _value.sound
          : sound // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$FidelVariationImplCopyWith<$Res>
    implements $FidelVariationCopyWith<$Res> {
  factory _$$FidelVariationImplCopyWith(_$FidelVariationImpl value,
          $Res Function(_$FidelVariationImpl) then) =
      __$$FidelVariationImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String fidel, String sound});
}

/// @nodoc
class __$$FidelVariationImplCopyWithImpl<$Res>
    extends _$FidelVariationCopyWithImpl<$Res, _$FidelVariationImpl>
    implements _$$FidelVariationImplCopyWith<$Res> {
  __$$FidelVariationImplCopyWithImpl(
      _$FidelVariationImpl _value, $Res Function(_$FidelVariationImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? fidel = null,
    Object? sound = null,
  }) {
    return _then(_$FidelVariationImpl(
      fidel: null == fidel
          ? _value.fidel
          : fidel // ignore: cast_nullable_to_non_nullable
              as String,
      sound: null == sound
          ? _value.sound
          : sound // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$FidelVariationImpl implements _FidelVariation {
  const _$FidelVariationImpl({required this.fidel, required this.sound});

  factory _$FidelVariationImpl.fromJson(Map<String, dynamic> json) =>
      _$$FidelVariationImplFromJson(json);

  @override
  final String fidel;
  @override
  final String sound;

  @override
  String toString() {
    return 'FidelVariation(fidel: $fidel, sound: $sound)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FidelVariationImpl &&
            (identical(other.fidel, fidel) || other.fidel == fidel) &&
            (identical(other.sound, sound) || other.sound == sound));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, fidel, sound);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$FidelVariationImplCopyWith<_$FidelVariationImpl> get copyWith =>
      __$$FidelVariationImplCopyWithImpl<_$FidelVariationImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$FidelVariationImplToJson(
      this,
    );
  }
}

abstract class _FidelVariation implements FidelVariation {
  const factory _FidelVariation(
      {required final String fidel,
      required final String sound}) = _$FidelVariationImpl;

  factory _FidelVariation.fromJson(Map<String, dynamic> json) =
      _$FidelVariationImpl.fromJson;

  @override
  String get fidel;
  @override
  String get sound;
  @override
  @JsonKey(ignore: true)
  _$$FidelVariationImplCopyWith<_$FidelVariationImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
