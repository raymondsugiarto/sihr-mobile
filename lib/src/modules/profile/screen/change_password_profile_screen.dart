import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:go_router/go_router.dart';
import 'package:hr_mobile/src/config/injection/injection.dart';
import 'package:hr_mobile/src/core/bloc/bloc_state.dart';
import 'package:hr_mobile/src/core/modules/core_ui/widget/app_button.dart';
import 'package:hr_mobile/src/core/modules/core_ui/widget/app_form_input.dart';
import 'package:hr_mobile/src/core/modules/core_ui/widget/app_snackbar.dart';
import 'package:hr_mobile/src/core/modules/session/widget/session_validators.dart';
import 'package:hr_mobile/src/core/style/app_spacing.dart';
import 'package:hr_mobile/src/modules/profile/bloc/profile_bloc.dart';
import 'package:hr_mobile/src/modules/profile/bloc/profile_event.dart';
import 'package:hr_mobile/src/modules/profile/model/password_change_req.dart';

class ChangePasswordProfileScreen extends StatefulWidget {
  const ChangePasswordProfileScreen({super.key});

  @override
  State<ChangePasswordProfileScreen> createState() =>
      _ChangePasswordProfileScreenState();
}

class _ChangePasswordProfileScreenState
    extends State<ChangePasswordProfileScreen> {
  final ProfileBloc bloc = getIt<ProfileBloc>();
  final GlobalKey<FormBuilderState> formKey = GlobalKey<FormBuilderState>();

  @override
  void dispose() {
    bloc.close();
    super.dispose();
  }

  void handleSubmit() {
    final form = formKey.currentState;
    if (form == null || !form.saveAndValidate()) {
      return;
    }
    final values = form.instantValue;
    bloc.add(
      ProfileEvent.changePassword(
        data: PasswordChangeReq(
          currentPassword: values['currentPassword'] as String,
          newPassword: values['newPassword'] as String,
        ),
      ),
    );
  }

  void handleListener(
    BuildContext context,
    BlocState<dynamic, ProfileEvent> state,
  ) {
    state.whenOrNull(
      success: (_, event) => event.whenOrNull(
        changePassword: (_) {
          showSuccess(context, 'profile.password.success'.tr());
          context.pop();
        },
      ),
      error: (error) => showError(context, error.message),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('profile.password.title'.tr())),
      body: BlocConsumer<ProfileBloc, BlocState<dynamic, ProfileEvent>>(
        bloc: bloc,
        listener: handleListener,
        builder: (context, state) => SingleChildScrollView(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: FormBuilder(
            key: formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                AppFormInput(
                  name: 'currentPassword',
                  label: 'profile.password.current'.tr(),
                  obscureText: true,
                  validator: SessionValidators.required(),
                ),
                const SizedBox(height: AppSpacing.md),
                AppFormInput(
                  name: 'newPassword',
                  label: 'profile.password.new'.tr(),
                  obscureText: true,
                  validator: SessionValidators.password(),
                ),
                const SizedBox(height: AppSpacing.md),
                AppFormInput(
                  name: 'confirmPassword',
                  label: 'profile.password.confirm'.tr(),
                  obscureText: true,
                  validator: SessionValidators.matches(
                    () =>
                        formKey.currentState?.fields['newPassword']?.value
                            as String?,
                  ),
                ),
                const SizedBox(height: AppSpacing.lg),
                AppButton(
                  label: 'common.save'.tr(),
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
