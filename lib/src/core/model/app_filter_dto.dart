/// Base list filter. Field names follow the HR API: 1-based `page` and
/// `pageSize` (max 100).
abstract class AppFilterDto {
  int? page;
  int? pageSize;

  AppFilterDto({this.page, this.pageSize});

  Map<String, dynamic> toJson();
}
