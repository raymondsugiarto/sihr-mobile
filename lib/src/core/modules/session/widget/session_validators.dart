import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/widgets.dart';
import 'package:form_builder_validators/form_builder_validators.dart';

/// Form validators for sign-in and password forms, with translated messages.
abstract final class SessionValidators {
  static final RegExp _companyCode = RegExp(r'^[A-Za-z0-9]{4,12}$');
  static final RegExp _letter = RegExp('[A-Za-z]');
  static final RegExp _digit = RegExp('[0-9]');

  static FormFieldValidator<String> required() =>
      FormBuilderValidators.required(errorText: 'validation.required'.tr());

  static FormFieldValidator<String> email() => FormBuilderValidators.compose([
    required(),
    (value) => FormBuilderValidators.email(errorText: 'validation.email'.tr())(
      value?.trim(),
    ),
  ]);

  /// 4-12 letters or digits, case-insensitive (PRD 3.9).
  static FormFieldValidator<String> companyCode() =>
      FormBuilderValidators.compose([
        required(),
        (value) => _companyCode.hasMatch(value?.trim() ?? '')
            ? null
            : 'validation.company_code'.tr(),
      ]);

  /// Backend policy: at least 8 characters with a letter and a digit.
  static FormFieldValidator<String> password() =>
      FormBuilderValidators.compose([
        required(),
        (value) {
          final text = value ?? '';
          final ok =
              text.length >= 8 &&
              _letter.hasMatch(text) &&
              _digit.hasMatch(text);
          return ok ? null : 'validation.password_policy'.tr();
        },
      ]);

  /// Matches the value of another field.
  static FormFieldValidator<String> matches(String? Function() other) =>
      FormBuilderValidators.compose([
        required(),
        (value) =>
            value == other() ? null : 'validation.passwords_mismatch'.tr(),
      ]);

  /// Free-text reason of at least 3 characters (backend minimum).
  static FormFieldValidator<String> reason() => FormBuilderValidators.compose([
    required(),
    (value) => (value?.trim().length ?? 0) >= 3
        ? null
        : 'validation.reason_length'.tr(),
  ]);
}
