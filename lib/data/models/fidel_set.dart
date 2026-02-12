import 'package:freezed_annotation/freezed_annotation.dart';

part 'fidel_set.freezed.dart';
part 'fidel_set.g.dart';

@freezed
class FidelSet with _$FidelSet {
  const factory FidelSet({
    required String base,
    required int orderIndex,
    required List<FidelVariation> variations,
  }) = _FidelSet;

  factory FidelSet.fromJson(Map<String, dynamic> json) =>
      _$FidelSetFromJson(json);
}

@freezed
class FidelVariation with _$FidelVariation {
  const factory FidelVariation({required String fidel, required String sound}) =
      _FidelVariation;

  factory FidelVariation.fromJson(Map<String, dynamic> json) =>
      _$FidelVariationFromJson(json);
}
