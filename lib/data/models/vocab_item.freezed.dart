// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'vocab_item.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

VocabItem _$VocabItemFromJson(Map<String, dynamic> json) {
  return _VocabItem.fromJson(json);
}

/// @nodoc
mixin _$VocabItem {
  String get amharic => throw _privateConstructorUsedError;
  String get romanization => throw _privateConstructorUsedError;
  String get english => throw _privateConstructorUsedError;
  int get difficultyLevel => throw _privateConstructorUsedError;
  String get category => throw _privateConstructorUsedError;
  int get orderIndex => throw _privateConstructorUsedError;
  Map<String, String>? get conjugations => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $VocabItemCopyWith<VocabItem> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $VocabItemCopyWith<$Res> {
  factory $VocabItemCopyWith(VocabItem value, $Res Function(VocabItem) then) =
      _$VocabItemCopyWithImpl<$Res, VocabItem>;
  @useResult
  $Res call(
      {String amharic,
      String romanization,
      String english,
      int difficultyLevel,
      String category,
      int orderIndex,
      Map<String, String>? conjugations});
}

/// @nodoc
class _$VocabItemCopyWithImpl<$Res, $Val extends VocabItem>
    implements $VocabItemCopyWith<$Res> {
  _$VocabItemCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? amharic = null,
    Object? romanization = null,
    Object? english = null,
    Object? difficultyLevel = null,
    Object? category = null,
    Object? orderIndex = null,
    Object? conjugations = freezed,
  }) {
    return _then(_value.copyWith(
      amharic: null == amharic
          ? _value.amharic
          : amharic // ignore: cast_nullable_to_non_nullable
              as String,
      romanization: null == romanization
          ? _value.romanization
          : romanization // ignore: cast_nullable_to_non_nullable
              as String,
      english: null == english
          ? _value.english
          : english // ignore: cast_nullable_to_non_nullable
              as String,
      difficultyLevel: null == difficultyLevel
          ? _value.difficultyLevel
          : difficultyLevel // ignore: cast_nullable_to_non_nullable
              as int,
      category: null == category
          ? _value.category
          : category // ignore: cast_nullable_to_non_nullable
              as String,
      orderIndex: null == orderIndex
          ? _value.orderIndex
          : orderIndex // ignore: cast_nullable_to_non_nullable
              as int,
      conjugations: freezed == conjugations
          ? _value.conjugations
          : conjugations // ignore: cast_nullable_to_non_nullable
              as Map<String, String>?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$VocabItemImplCopyWith<$Res>
    implements $VocabItemCopyWith<$Res> {
  factory _$$VocabItemImplCopyWith(
          _$VocabItemImpl value, $Res Function(_$VocabItemImpl) then) =
      __$$VocabItemImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String amharic,
      String romanization,
      String english,
      int difficultyLevel,
      String category,
      int orderIndex,
      Map<String, String>? conjugations});
}

/// @nodoc
class __$$VocabItemImplCopyWithImpl<$Res>
    extends _$VocabItemCopyWithImpl<$Res, _$VocabItemImpl>
    implements _$$VocabItemImplCopyWith<$Res> {
  __$$VocabItemImplCopyWithImpl(
      _$VocabItemImpl _value, $Res Function(_$VocabItemImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? amharic = null,
    Object? romanization = null,
    Object? english = null,
    Object? difficultyLevel = null,
    Object? category = null,
    Object? orderIndex = null,
    Object? conjugations = freezed,
  }) {
    return _then(_$VocabItemImpl(
      amharic: null == amharic
          ? _value.amharic
          : amharic // ignore: cast_nullable_to_non_nullable
              as String,
      romanization: null == romanization
          ? _value.romanization
          : romanization // ignore: cast_nullable_to_non_nullable
              as String,
      english: null == english
          ? _value.english
          : english // ignore: cast_nullable_to_non_nullable
              as String,
      difficultyLevel: null == difficultyLevel
          ? _value.difficultyLevel
          : difficultyLevel // ignore: cast_nullable_to_non_nullable
              as int,
      category: null == category
          ? _value.category
          : category // ignore: cast_nullable_to_non_nullable
              as String,
      orderIndex: null == orderIndex
          ? _value.orderIndex
          : orderIndex // ignore: cast_nullable_to_non_nullable
              as int,
      conjugations: freezed == conjugations
          ? _value._conjugations
          : conjugations // ignore: cast_nullable_to_non_nullable
              as Map<String, String>?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$VocabItemImpl implements _VocabItem {
  const _$VocabItemImpl(
      {required this.amharic,
      required this.romanization,
      required this.english,
      required this.difficultyLevel,
      required this.category,
      required this.orderIndex,
      final Map<String, String>? conjugations})
      : _conjugations = conjugations;

  factory _$VocabItemImpl.fromJson(Map<String, dynamic> json) =>
      _$$VocabItemImplFromJson(json);

  @override
  final String amharic;
  @override
  final String romanization;
  @override
  final String english;
  @override
  final int difficultyLevel;
  @override
  final String category;
  @override
  final int orderIndex;
  final Map<String, String>? _conjugations;
  @override
  Map<String, String>? get conjugations {
    final value = _conjugations;
    if (value == null) return null;
    if (_conjugations is EqualUnmodifiableMapView) return _conjugations;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(value);
  }

  @override
  String toString() {
    return 'VocabItem(amharic: $amharic, romanization: $romanization, english: $english, difficultyLevel: $difficultyLevel, category: $category, orderIndex: $orderIndex, conjugations: $conjugations)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$VocabItemImpl &&
            (identical(other.amharic, amharic) || other.amharic == amharic) &&
            (identical(other.romanization, romanization) ||
                other.romanization == romanization) &&
            (identical(other.english, english) || other.english == english) &&
            (identical(other.difficultyLevel, difficultyLevel) ||
                other.difficultyLevel == difficultyLevel) &&
            (identical(other.category, category) ||
                other.category == category) &&
            (identical(other.orderIndex, orderIndex) ||
                other.orderIndex == orderIndex) &&
            const DeepCollectionEquality()
                .equals(other._conjugations, _conjugations));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      amharic,
      romanization,
      english,
      difficultyLevel,
      category,
      orderIndex,
      const DeepCollectionEquality().hash(_conjugations));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$VocabItemImplCopyWith<_$VocabItemImpl> get copyWith =>
      __$$VocabItemImplCopyWithImpl<_$VocabItemImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$VocabItemImplToJson(
      this,
    );
  }
}

abstract class _VocabItem implements VocabItem {
  const factory _VocabItem(
      {required final String amharic,
      required final String romanization,
      required final String english,
      required final int difficultyLevel,
      required final String category,
      required final int orderIndex,
      final Map<String, String>? conjugations}) = _$VocabItemImpl;

  factory _VocabItem.fromJson(Map<String, dynamic> json) =
      _$VocabItemImpl.fromJson;

  @override
  String get amharic;
  @override
  String get romanization;
  @override
  String get english;
  @override
  int get difficultyLevel;
  @override
  String get category;
  @override
  int get orderIndex;
  @override
  Map<String, String>? get conjugations;
  @override
  @JsonKey(ignore: true)
  _$$VocabItemImplCopyWith<_$VocabItemImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
