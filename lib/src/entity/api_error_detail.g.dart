// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'api_error_detail.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ApiErrorDetail _$ApiErrorDetailFromJson(Map<String, dynamic> json) =>
    ApiErrorDetail(
      field: json['field'] as String?,
      message: json['message'] as String,
    );

Map<String, dynamic> _$ApiErrorDetailToJson(ApiErrorDetail instance) =>
    <String, dynamic>{'field': instance.field, 'message': instance.message};
