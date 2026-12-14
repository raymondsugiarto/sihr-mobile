import 'package:faker/faker.dart';
import 'package:hr_mobile/src/entity/api_error_detail.dart';
import 'package:json_annotation/json_annotation.dart';

part 'api_error_response.g.dart';

/// The backend error envelope: `{code, message, errors[]}`.
@JsonSerializable(explicitToJson: true)
class ApiErrorResponse {
  String code;
  String message;
  @JsonKey(defaultValue: <ApiErrorDetail>[])
  List<ApiErrorDetail> errors;
  @JsonKey(includeFromJson: false, includeToJson: false)
  int? statusCode;

  ApiErrorResponse({
    required this.code,
    required this.message,
    required this.errors,
    this.statusCode,
  });

  factory ApiErrorResponse.fromJson(Map<String, dynamic> json) =>
      _$ApiErrorResponseFromJson(json);

  Map<String, dynamic> toJson() => _$ApiErrorResponseToJson(this);

  /// True when the backend rejected [name] (422 field error).
  bool hasField(String name) => errors.any((e) => e.field == name);

  factory ApiErrorResponse.fake() {
    final faker = Faker();
    return ApiErrorResponse(
      code: 'VALIDATION_ERROR',
      message: faker.lorem.sentence(),
      errors: [ApiErrorDetail.fake()],
      statusCode: 422,
    );
  }
}
