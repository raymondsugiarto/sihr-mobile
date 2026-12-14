import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hr_mobile/src/core/modules/session/model/password_forgot_req.dart';
import 'package:hr_mobile/src/core/modules/session/model/session_create_req.dart';

part 'session_event.freezed.dart';

@freezed
sealed class SessionEvent with _$SessionEvent {
  /// Sign in.
  const factory SessionEvent.create({required SessionCreateReq data}) = _Create;

  /// Sign out.
  const factory SessionEvent.delete() = _Delete;

  /// The company code remembered from the last sign-in (PRD 3.9).
  const factory SessionEvent.findCompanyCode() = _FindCompanyCode;

  const factory SessionEvent.forgotPassword({required PasswordForgotReq data}) =
      _ForgotPassword;
}
