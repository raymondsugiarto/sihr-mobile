import 'package:json_annotation/json_annotation.dart';

part 'api_response.g.dart';

/// The backend success envelope: `{code, message, data}`.
@JsonSerializable(genericArgumentFactories: true)
class ApiResponse<T> {
  String code;
  String message;
  T data;

  ApiResponse({required this.code, required this.message, required this.data});

  factory ApiResponse.fromJson(
    Map<String, dynamic> json,
    T Function(Object? json) fromJsonT,
  ) => _$ApiResponseFromJson(json, fromJsonT);

  Map<String, dynamic> toJson(Object? Function(T value) toJsonT) =>
      _$ApiResponseToJson(this, toJsonT);

  static ApiResponse<T> fake<T>({required T Function() fakeContentGenerator}) {
    return ApiResponse<T>(
      code: 'OK',
      message: 'success',
      data: fakeContentGenerator(),
    );
  }
}
