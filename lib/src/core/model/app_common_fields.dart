/// Audit fields shared by every backend entity response (MO-STRUCT-005).
///
/// The HR API returns `id`, `createdAt` and `updatedAt`; the remaining fields
/// stay null until the API exposes them.
abstract class AppCommonFields {
  String id;
  DateTime? createdAt;
  String? createdBy;
  DateTime? updatedAt;
  String? updatedBy;
  DateTime? deletedAt;
  String? deletedBy;

  AppCommonFields({
    required this.id,
    this.createdAt,
    this.createdBy,
    this.updatedAt,
    this.updatedBy,
    this.deletedAt,
    this.deletedBy,
  });

  Map<String, dynamic> toJson();
}
