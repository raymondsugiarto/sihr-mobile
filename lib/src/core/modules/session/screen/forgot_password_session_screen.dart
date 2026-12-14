import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:go_router/go_router.dart';
import 'package:hr_mobile/src/core/bloc/bloc_state.dart';
import 'package:hr_mobile/src/core/modules/core_ui/widget/app_button.dart';
import 'package:hr_mobile/src/core/modules/core_ui/widget/app_form_input.dart';
import 'package:hr_mobile/src/core/modules/core_ui/widget/app_snackbar.dart';
import 'package:hr_mobile/src/core/modules/session/bloc/session_bloc.dart';
import 'package:hr_mobile/src/core/modules/session/bloc/session_event.dart';
import 'package:hr_mobile/src/core/modules/session/model/password_forgot_req.dart';
import 'package:hr_mobile/src/core/modules/session/widget/session_form_mixin.dart';
import 'package:hr_mobile/src/core/modules/session/widget/session_validators.dart';
import 'package:hr_mobile/src/core/style/app_spacing.dart';
import 'package:hr_mobile/src/core/typography/app_text_style.dart';

class ForgotPasswordSessionScreen extends StatefulWidget {
  const ForgotPasswordSessionScreen({super.key});

  @override
  State<ForgotPasswordSessionScreen> createState() =>
      _ForgotPasswordSessionScreenState();
}

class _ForgotPasswordSessionScreenState
    extends State<ForgotPasswordSessionScreen>
    with SessionFormMixin {
  void handleSubmit() {
    final values = validateSessionForm();
    if (values == null) {
      return;
    }
    bloc.add(
      SessionEvent.forgotPassword(
        data: PasswordForgotReq(
          companyCode: (values['companyCode'] as String).trim().toUpperCase(),
          email: (values['email'] as String).trim(),
        ),
      ),
    );
  }

  void handleListener(
    BuildContext context,
    BlocState<dynamic, SessionEvent> state,
  ) {
    state.whenOrNull(
      success: (data, event) => event.whenOrNull(
        findCompanyCode: () => applyRememberedCompanyCode(data),
        forgotPassword: (_) {
          showSuccess(context, 'session.forgot.success'.tr());
          context.pop();
        },
      ),
      error: (error) => showError(context, error.message),
    );
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(title: Text('session.forgot.title'.tr())),
      body: BlocConsumer<SessionBloc, BlocState<dynamic, SessionEvent>>(
        bloc: bloc,
        listener: handleListener,
        builder: (context, state) => SingleChildScrollView(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: FormBuilder(
            key: formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  'session.forgot.subtitle'.tr(),
                  style: AppTextStyle.body.copyWith(
                    color: scheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: AppSpacing.lg),
                AppFormInput(
                  name: 'companyCode',
                  label: 'session.sign_in.company_code'.tr(),
                  textCapitalization: TextCapitalization.characters,
                  validator: SessionValidators.companyCode(),
                ),
                const SizedBox(height: AppSpacing.md),
                AppFormInput(
                  name: 'email',
                  label: 'session.sign_in.email'.tr(),
                  keyboardType: TextInputType.emailAddress,
                  validator: SessionValidators.email(),
                ),
                const SizedBox(height: AppSpacing.lg),
                AppButton(
                  label: 'session.forgot.submit'.tr(),
                  isLoading: state.isLoading,
                  onPressed: handleSubmit,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
