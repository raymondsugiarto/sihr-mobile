import 'package:hr_mobile/src/core/model/app_filter_dto.dart';
import 'package:json_annotation/json_annotation.dart';

part 'consent_filter_req.g.dart';

/// `GET /consents/me?page=&pageSize=`.
@JsonSerializable(includeIfNull: false)
class ConsentFilterReq extends AppFilterDto {
  ConsentFilterReq({super.page, super.pageSize});

  factory ConsentFilterReq.fromJson(Map<String, dynamic> json) =>
      _$ConsentFilterReqFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$ConsentFilterReqToJson(this);

  factory ConsentFilterReq.fake() => ConsentFilterReq(page: 1, pageSize: 100);
}
