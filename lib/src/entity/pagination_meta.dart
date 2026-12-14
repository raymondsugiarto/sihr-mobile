import 'package:faker/faker.dart';
import 'package:json_annotation/json_annotation.dart';

part 'pagination_meta.g.dart';

/// Backend list metadata: 1-based `page`, `pageSize`, `totalItems`, `totalPages`.
@JsonSerializable()
class PaginationMeta {
  int page;
  int pageSize;
  int totalItems;
  int totalPages;

  PaginationMeta({
    required this.page,
    required this.pageSize,
    required this.totalItems,
    required this.totalPages,
  });

  factory PaginationMeta.fromJson(Map<String, dynamic> json) =>
      _$PaginationMetaFromJson(json);

  Map<String, dynamic> toJson() => _$PaginationMetaToJson(this);

  factory PaginationMeta.fake() {
    final faker = Faker();
    return PaginationMeta(
      page: 1,
      pageSize: 20,
      totalItems: faker.randomGenerator.integer(100),
      totalPages: faker.randomGenerator.integer(5, min: 1),
    );
  }
}
