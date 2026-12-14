// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'leave_calendar_entry_item.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LeaveCalendarEntryItem _$LeaveCalendarEntryItemFromJson(
  Map<String, dynamic> json,
) => LeaveCalendarEntryItem(
  requestId: json['requestId'] as String,
  leaveTypeId: json['leaveTypeId'] as String,
  leaveTypeCode: json['leaveTypeCode'] as String,
  leaveTypeName: json['leaveTypeName'] as String,
  status: json['status'] as String,
  units: (json['units'] as num).toDouble(),
);

Map<String, dynamic> _$LeaveCalendarEntryItemToJson(
  LeaveCalendarEntryItem instance,
) => <String, dynamic>{
  'requestId': instance.requestId,
  'leaveTypeId': instance.leaveTypeId,
  'leaveTypeCode': instance.leaveTypeCode,
  'leaveTypeName': instance.leaveTypeName,
  'status': instance.status,
  'units': instance.units,
};
