import 'package:faker/faker.dart';
import 'package:json_annotation/json_annotation.dart';

part 'tenant_item.g.dart';

/// The company (tenant) the user signed in to.
@JsonSerializable()
class TenantItem {
  String id;
  String code;
  String name;

  TenantItem({required this.id, required this.code, required this.name});

  factory TenantItem.fromJson(Map<String, dynamic> json) =>
      _$TenantItemFromJson(json);

  Map<String, dynamic> toJson() => _$TenantItemToJson(this);

  factory TenantItem.fake() {
    final faker = Faker();
    return TenantItem(
      id: faker.guid.guid(),
      code: 'ACME',
      name: faker.company.name(),
    );
  }
}
