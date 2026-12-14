// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'roster_assignment_res.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RosterAssignmentRes _$RosterAssignmentResFromJson(Map<String, dynamic> json) =>
    RosterAssignmentRes(
      date: json['date'] as String,
      type: json['type'] as String,
      shift: json['shift'] == null
          ? null
          : ShiftItem.fromJson(json['shift'] as Map<String, dynamic>),
      startsAt: json['startsAt'] == null
          ? null
          : DateTime.parse(json['startsAt'] as String),
      endsAt: json['endsAt'] == null
          ? null
          : DateTime.parse(json['endsAt'] as String),
      status: json['status'] as String,
      note: json['note'] as String,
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

Map<String, dynamic> _$RosterAssignmentResToJson(
  RosterAssignmentRes instance,
) => <String, dynamic>{
  'id': instance.id,
  'createdAt': instance.createdAt?.toIso8601String(),
  'createdBy': instance.createdBy,
  'updatedAt': instance.updatedAt?.toIso8601String(),
  'updatedBy': instance.updatedBy,
  'deletedAt': instance.deletedAt?.toIso8601String(),
  'deletedBy': instance.deletedBy,
  'date': instance.date,
  'type': instance.type,
  'shift': instance.shift?.toJson(),
  'startsAt': instance.startsAt?.toIso8601String(),
  'endsAt': instance.endsAt?.toIso8601String(),
  'status': instance.status,
  'note': instance.note,
};
