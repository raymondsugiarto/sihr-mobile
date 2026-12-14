import 'package:hr_mobile/src/entity/pagination_meta.dart';
import 'package:json_annotation/json_annotation.dart';

part 'pagination_result.g.dart';

/// Backend list payload: `{items: [...], pagination: {...}}`.
@JsonSerializable(genericArgumentFactories: true, explicitToJson: true)
class PaginationResult<T> {
  List<T> items;
  PaginationMeta pagination;

  PaginationResult({required this.items, required this.pagination});

  factory PaginationResult.fromJson(
    Map<String, dynamic> json,
    T Function(Object? json) fromJsonT,
  ) => _$PaginationResultFromJson(json, fromJsonT);

  Map<String, dynamic> toJson(Object? Function(T value) toJsonT) =>
      _$PaginationResultToJson(this, toJsonT);

  bool get isEmpty => items.isEmpty;

  static PaginationResult<T> fake<T>({
    required T Function() fakeContentGenerator,
  }) {
    return PaginationResult<T>(
      items: List<T>.generate(3, (_) => fakeContentGenerator()),
      pagination: PaginationMeta.fake(),
    );
  }
}
