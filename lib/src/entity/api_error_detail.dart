import 'package:faker/faker.dart';
import 'package:json_annotation/json_annotation.dart';

part 'api_error_detail.g.dart';

/// One field-level error of the backend error envelope.
@JsonSerializable()
class ApiErrorDetail {
  String? field;
  String message;

  ApiErrorDetail({this.field, required this.message});

  factory ApiErrorDetail.fromJson(Map<String, dynamic> json) =>
      _$ApiErrorDetailFromJson(json);

  Map<String, dynamic> toJson() => _$ApiErrorDetailToJson(this);

  factory ApiErrorDetail.fake() {
    final faker = Faker();
    return ApiErrorDetail(
      field: faker.lorem.word(),
      message: faker.lorem.sentence(),
    );
  }
}
