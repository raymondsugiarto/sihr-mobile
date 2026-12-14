import 'dart:ui';

import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:hr_mobile/src/core/modules/core_ui/widget/app_button.dart';
import 'package:hr_mobile/src/core/modules/core_ui/widget/app_form_input.dart';
import 'package:hr_mobile/src/core/modules/session/widget/session_validators.dart';
import 'package:hr_mobile/src/core/style/app_roundness.dart';
import 'package:hr_mobile/src/core/style/app_size.dart';
import 'package:hr_mobile/src/core/style/app_spacing.dart';

/// Frosted elevated card containing the sign-in form fields and actions.
class CreateSessionForm extends StatefulWidget {
  const CreateSessionForm({
    super.key,
    required this.formKey,
    required this.isLoading,
    required this.onSubmit,
    required this.onForgotPassword,
  });

  final GlobalKey<FormBuilderState> formKey;
  final bool isLoading;
  final VoidCallback onSubmit;
  final VoidCallback onForgotPassword;

  @override
  State<CreateSessionForm> createState() => _CreateSessionFormState();
}

class _CreateSessionFormState extends State<CreateSessionForm> {
  bool _obscurePassword = true;

  void handleTogglePasswordVisibility() {
    setState(() => _obscurePassword = !_obscurePassword);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final isDark = theme.brightness == Brightness.dark;
    final cardColor = (isDark ? scheme.surfaceContainerHigh : scheme.surface)
        .withValues(alpha: isDark ? 0.86 : 0.94);

    return ClipRRect(
      borderRadius: BorderRadius.circular(AppRoundness.xl),
      child: BackdropFilter(
        filter: ImageFilter.blur(
          sigmaX: AppSize.glassBlur,
          sigmaY: AppSize.glassBlur,
        ),
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: cardColor,
            borderRadius: BorderRadius.circular(AppRoundness.xl),
            border: Border.all(
              color: scheme.outlineVariant.withValues(alpha: 0.55),
              width: AppSize.border,
            ),
            boxShadow: [
              BoxShadow(
                color: scheme.shadow.withValues(alpha: 0.28),
                blurRadius: AppSpacing.lg,
                offset: const Offset(0, AppSpacing.sm),
              ),
            ],
          ),
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: Theme(
              data: theme.copyWith(
                inputDecorationTheme: theme.inputDecorationTheme.copyWith(
                  filled: true,
                  fillColor: scheme.surfaceContainerHighest.withValues(
                    alpha: 0.45,
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(AppRoundness.md),
                    borderSide: BorderSide(
                      color: scheme.outlineVariant,
                      width: AppSize.border,
                    ),
                  ),
                ),
              ),
              child: AutofillGroup(
                child: FormBuilder(
                  key: widget.formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      AppFormInput(
                        name: 'companyCode',
                        label: 'session.sign_in.company_code'.tr(),
                        prefixIcon: Icons.business_outlined,
                        textCapitalization: TextCapitalization.characters,
                        textInputAction: TextInputAction.next,
                        validator: SessionValidators.companyCode(),
                      ),
                      const SizedBox(height: AppSpacing.md),
                      AppFormInput(
                        name: 'email',
                        label: 'session.sign_in.email'.tr(),
                        prefixIcon: Icons.alternate_email,
                        keyboardType: TextInputType.emailAddress,
                        textInputAction: TextInputAction.next,
                        autofillHints: const [AutofillHints.email],
                        validator: SessionValidators.email(),
                      ),
                      const SizedBox(height: AppSpacing.md),
                      AppFormInput(
                        name: 'password',
                        label: 'session.sign_in.password'.tr(),
                        prefixIcon: Icons.lock_outline,
                        obscureText: _obscurePassword,
                        textInputAction: TextInputAction.done,
                        autofillHints: const [AutofillHints.password],
                        validator: SessionValidators.required(),
                        onSubmitted: widget.isLoading
                            ? null
                            : (_) => widget.onSubmit(),
                        suffixIcon: IconButton(
                          onPressed: handleTogglePasswordVisibility,
                          tooltip:
                              (_obscurePassword
                                      ? 'session.sign_in.show_password'
                                      : 'session.sign_in.hide_password')
                                  .tr(),
                          icon: Icon(
                            _obscurePassword
                                ? Icons.visibility_outlined
                                : Icons.visibility_off_outlined,
                          ),
                        ),
                      ),
                      const SizedBox(height: AppSpacing.xs),
                      Align(
                        alignment: AlignmentDirectional.centerEnd,
                        child: AppButton(
                          label: 'session.sign_in.forgot_password'.tr(),
                          variant: AppButtonVariant.text,
                          onPressed: widget.onForgotPassword,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.sm),
                      AppButton(
                        label: 'session.sign_in.submit'.tr(),
                        isLoading: widget.isLoading,
                        onPressed: widget.onSubmit,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
