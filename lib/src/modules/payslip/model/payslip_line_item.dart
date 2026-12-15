import 'package:hr_mobile/src/modules/payslip/enum/payslip_line_kind.dart';
import 'package:json_annotation/json_annotation.dart';

part 'payslip_line_item.g.dart';

/// One earning or deduction line of a payslip. Amounts are whole rupiah.
@JsonSerializable()
class PayslipLineItem {
  String code;
  String name;
  String kind;
  String? source;
  int amount;
  bool taxable;

  PayslipLineItem({
    required this.code,
    required this.name,
    required this.kind,
    this.source,
    required this.amount,
    this.taxable = false,
  });

  PayslipLineKind? get lineKind => PayslipLineKind.fromValue(kind);

  factory PayslipLineItem.fromJson(Map<String, dynamic> json) =>
      _$PayslipLineItemFromJson(json);

  Map<String, dynamic> toJson() => _$PayslipLineItemToJson(this);

  factory PayslipLineItem.fake({
    PayslipLineKind kind = PayslipLineKind.earning,
    int amount = 1500000,
  }) => PayslipLineItem(
    code: kind == PayslipLineKind.earning ? 'ALLOWANCE' : 'BPJS',
    name: kind == PayslipLineKind.earning ? 'Transport allowance' : 'BPJS',
    kind: kind.value,
    source: 'component',
    amount: amount,
    taxable: true,
  );
}
