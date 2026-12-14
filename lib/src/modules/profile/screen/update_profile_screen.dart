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
import 'package:hr_mobile/src/core/style/app_spacing.dart';
import 'package:hr_mobile/src/modules/profile/bloc/profile_bloc.dart';
import 'package:hr_mobile/src/modules/profile/bloc/profile_event.dart';
import 'package:hr_mobile/src/modules/profile/model/profile_res.dart';
import 'package:hr_mobile/src/modules/profile/model/profile_update_req.dart';

/// Self-service edit of phone and address (PRD FR-2.5). Pops `true` on save.
class UpdateProfileScreen extends StatefulWidget {
  const UpdateProfileScreen({super.key, this.profile});

  final ProfileRes? profile;

  @override
  State<UpdateProfileScreen> createState() => _UpdateProfileScreenState();
}

class _UpdateProfileScreenState extends State<UpdateProfileScreen> {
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
      ProfileEvent.update(
        data: ProfileUpdateReq(
          phone: (values['phone'] as String? ?? '').trim(),
          address: (values['address'] as String? ?? '').trim(),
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
        update: (_) {
          showSuccess(context, 'profile.update.success'.tr());
          context.pop(true);
        },
      ),
      error: (error) => showError(context, error.message),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('profile.update.title'.tr())),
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
                  name: 'phone',
                  label: 'profile.update.phone'.tr(),
                  initialValue: widget.profile?.phone,
                  keyboardType: TextInputType.phone,
                  prefixIcon: Icons.phone_outlined,
                ),
                const SizedBox(height: AppSpacing.md),
                AppFormInput(
                  name: 'address',
                  label: 'profile.update.address'.tr(),
                  initialValue: widget.profile?.address,
                  maxLines: 3,
                  prefixIcon: Icons.home_outlined,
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
