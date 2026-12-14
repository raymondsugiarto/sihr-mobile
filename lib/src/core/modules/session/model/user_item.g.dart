// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_item.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UserItem _$UserItemFromJson(Map<String, dynamic> json) => UserItem(
  id: json['id'] as String,
  employeeId: json['employeeId'] as String?,
  email: json['email'] as String,
  fullName: json['fullName'] as String,
  role: json['role'] as String,
  status: json['status'] as String,
);

Map<String, dynamic> _$UserItemToJson(UserItem instance) => <String, dynamic>{
  'id': instance.id,
  'employeeId': instance.employeeId,
  'email': instance.email,
  'fullName': instance.fullName,
  'role': instance.role,
  'status': instance.status,
};
