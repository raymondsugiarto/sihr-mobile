import 'package:hr_mobile/src/core/error/app_error.dart';
import 'package:hr_mobile/src/modules/profile/model/password_change_req.dart';
import 'package:hr_mobile/src/modules/profile/model/profile_res.dart';
import 'package:hr_mobile/src/modules/profile/model/profile_update_req.dart';
import 'package:hr_mobile/src/modules/profile/repository/profile_repository.dart';
import 'package:injectable/injectable.dart';

@singleton
class ProfileService {
  ProfileService(this.repository);

  final ProfileRepository repository;

  Future<ProfileRes> findByID() async {
    try {
      return (await repository.findByID()).data;
    } catch (error) {
      throw AppError(error);
    }
  }

  Future<ProfileRes> update(ProfileUpdateReq data) async {
    try {
      return (await repository.update(data)).data;
    } catch (error) {
      throw AppError(error);
    }
  }

  Future<void> changePassword(PasswordChangeReq data) async {
    try {
      await repository.changePassword(data);
    } catch (error) {
      throw AppError(error);
    }
  }
}
