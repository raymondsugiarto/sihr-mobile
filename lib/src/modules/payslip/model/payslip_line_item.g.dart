// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'payslip_line_item.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PayslipLineItem _$PayslipLineItemFromJson(Map<String, dynamic> json) =>
    PayslipLineItem(
      code: json['code'] as String,
      name: json['name'] as String,
      kind: json['kind'] as String,
      source: json['source'] as String?,
      amount: (json['amount'] as num).toInt(),
      taxable: json['taxable'] as bool? ?? false,
    );

Map<String, dynamic> _$PayslipLineItemToJson(PayslipLineItem instance) =>
    <String, dynamic>{
      'code': instance.code,
      'name': instance.name,
      'kind': instance.kind,
      'source': instance.source,
      'amount': instance.amount,
      'taxable': instance.taxable,
    };
