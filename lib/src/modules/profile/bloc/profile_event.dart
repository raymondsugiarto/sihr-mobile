import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hr_mobile/src/modules/profile/model/password_change_req.dart';
import 'package:hr_mobile/src/modules/profile/model/profile_update_req.dart';

part 'profile_event.freezed.dart';

@freezed
sealed class ProfileEvent with _$ProfileEvent {
  const factory ProfileEvent.findByID() = _FindByID;

  const factory ProfileEvent.update({required ProfileUpdateReq data}) = _Update;

  const factory ProfileEvent.changePassword({required PasswordChangeReq data}) =
      _ChangePassword;
}
