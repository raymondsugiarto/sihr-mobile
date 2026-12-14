// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'emergency_contact_item.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

EmergencyContactItem _$EmergencyContactItemFromJson(
  Map<String, dynamic> json,
) => EmergencyContactItem(
  name: json['name'] as String,
  phone: json['phone'] as String,
  relation: json['relation'] as String,
);

Map<String, dynamic> _$EmergencyContactItemToJson(
  EmergencyContactItem instance,
) => <String, dynamic>{
  'name': instance.name,
  'phone': instance.phone,
  'relation': instance.relation,
};
