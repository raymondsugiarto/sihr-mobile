import 'package:hr_mobile/src/core/error/app_error.dart';
import 'package:hr_mobile/src/core/modules/consent/enum/consent_kind.dart';
import 'package:hr_mobile/src/core/modules/consent/model/consent_create_req.dart';
import 'package:hr_mobile/src/core/modules/consent/model/consent_filter_req.dart';
import 'package:hr_mobile/src/core/modules/consent/model/consent_res.dart';
import 'package:hr_mobile/src/core/modules/consent/repository/consent_repository.dart';
import 'package:hr_mobile/src/core/modules/consent/repository/consent_repository_local.dart';
import 'package:hr_mobile/src/core/modules/session/service/session_service.dart';
import 'package:injectable/injectable.dart';

@singleton
class ConsentService {
  ConsentService(this.repository, this.repositoryLocal, this.sessionService);

  final ConsentRepository repository;
  final ConsentRepositoryLocal repositoryLocal;
  final SessionService sessionService;

  String get _userId => sessionService.current?.user.id ?? '';

  /// True when the signed-in user already gave the location consent. The
  /// answer is cached on the device after the first positive result.
  Future<bool> check() async {
    try {
      final userId = _userId;
      if (repositoryLocal.findLocation(userId) != null) {
        return true;
      }
      final page = (await repository.findByFilter(
        ConsentFilterReq(page: 1, pageSize: 100),
      )).data;
      for (final item in page.items) {
        if (item.consentKind == ConsentKind.location) {
          await repositoryLocal.updateLocation(userId, item.policyVersion);
          return true;
        }
      }
      return false;
    } catch (error) {
      throw AppError(error);
    }
  }

  /// Records the location consent for the current policy version.
  Future<ConsentRes> accept() async {
    try {
      final consent = (await repository.create(
        ConsentCreateReq.location(),
      )).data;
      await repositoryLocal.updateLocation(_userId, consent.policyVersion);
      return consent;
    } catch (error) {
      throw AppError(error);
    }
  }
}
