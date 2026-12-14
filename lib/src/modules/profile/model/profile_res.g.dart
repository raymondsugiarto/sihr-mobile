// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'profile_res.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ProfileRes _$ProfileResFromJson(Map<String, dynamic> json) => ProfileRes(
  employeeNumber: json['employeeNumber'] as String,
  fullName: json['fullName'] as String,
  email: json['email'] as String,
  phone: json['phone'] as String,
  gender: json['gender'] as String,
  birthDate: json['birthDate'] as String?,
  address: json['address'] as String,
  emergencyContact: EmergencyContactItem.fromJson(
    json['emergencyContact'] as Map<String, dynamic>,
  ),
  joinDate: json['joinDate'] as String?,
  employmentType: json['employmentType'] as String,
  status: json['status'] as String,
  department: json['department'] == null
      ? null
      : RefItem.fromJson(json['department'] as Map<String, dynamic>),
  position: json['position'] == null
      ? null
      : RefItem.fromJson(json['position'] as Map<String, dynamic>),
  manager: json['manager'] == null
      ? null
      : RefItem.fromJson(json['manager'] as Map<String, dynamic>),
  workLocations:
      (json['workLocations'] as List<dynamic>?)
          ?.map((e) => RefItem.fromJson(e as Map<String, dynamic>))
          .toList() ??
      [],
  id: json['id'] as String,
  createdAt: json['createdAt'] == null
      ? null
      : DateTime.parse(json['createdAt'] as String),
  createdBy: json['createdBy'] as String?,
  updatedAt: json['updatedAt'] == null
      ? null
      : DateTime.parse(json['updatedAt'] as String),
  updatedBy: json['updatedBy'] as String?,
  deletedAt: json['deletedAt'] == null
      ? null
      : DateTime.parse(json['deletedAt'] as String),
  deletedBy: json['deletedBy'] as String?,
);

Map<String, dynamic> _$ProfileResToJson(ProfileRes instance) =>
    <String, dynamic>{
      'id': instance.id,
      'createdAt': instance.createdAt?.toIso8601String(),
      'createdBy': instance.createdBy,
      'updatedAt': instance.updatedAt?.toIso8601String(),
      'updatedBy': instance.updatedBy,
      'deletedAt': instance.deletedAt?.toIso8601String(),
      'deletedBy': instance.deletedBy,
      'employeeNumber': instance.employeeNumber,
      'fullName': instance.fullName,
      'email': instance.email,
      'phone': instance.phone,
      'gender': instance.gender,
      'birthDate': instance.birthDate,
      'address': instance.address,
      'emergencyContact': instance.emergencyContact.toJson(),
      'joinDate': instance.joinDate,
      'employmentType': instance.employmentType,
      'status': instance.status,
      'department': instance.department?.toJson(),
      'position': instance.position?.toJson(),
      'manager': instance.manager?.toJson(),
      'workLocations': instance.workLocations.map((e) => e.toJson()).toList(),
    };
