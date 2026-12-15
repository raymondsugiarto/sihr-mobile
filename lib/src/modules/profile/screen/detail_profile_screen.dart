import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:hr_mobile/src/config/injection/injection.dart';
import 'package:hr_mobile/src/core/bloc/bloc_state.dart';
import 'package:hr_mobile/src/core/modules/core_ui/widget/app_button.dart';
import 'package:hr_mobile/src/core/modules/core_ui/widget/app_confirmation_dialog.dart';
import 'package:hr_mobile/src/core/modules/core_ui/widget/app_error_screen.dart';
import 'package:hr_mobile/src/core/modules/core_ui/widget/app_loading_screen.dart';
import 'package:hr_mobile/src/core/modules/core_ui/widget/app_snackbar.dart';
import 'package:hr_mobile/src/core/modules/session/bloc/session_bloc.dart';
import 'package:hr_mobile/src/core/modules/session/bloc/session_event.dart';
import 'package:hr_mobile/src/core/style/app_spacing.dart';
import 'package:hr_mobile/src/modules/notification/widget/notification_bell_button.dart';
import 'package:hr_mobile/src/modules/profile/bloc/profile_bloc.dart';
import 'package:hr_mobile/src/modules/profile/bloc/profile_event.dart';
import 'package:hr_mobile/src/modules/profile/model/profile_res.dart';
import 'package:hr_mobile/src/modules/profile/widget/profile_info_card.dart';
import 'package:hr_mobile/src/router/app_route.dart';

/// Profile tab: employee details, contact edit, password and sign out.
class DetailProfileScreen extends StatefulWidget {
  const DetailProfileScreen({super.key});

  @override
  State<DetailProfileScreen> createState() => _DetailProfileScreenState();
}

class _DetailProfileScreenState extends State<DetailProfileScreen> {
  final ProfileBloc bloc = getIt<ProfileBloc>();
  final SessionBloc sessionBloc = getIt<SessionBloc>();

  @override
  void initState() {
    super.initState();
    bloc.add(const ProfileEvent.findByID());
  }

  @override
  void dispose() {
    bloc.close();
    sessionBloc.close();
    super.dispose();
  }

  Future<void> handleEdit(ProfileRes profile) async {
    final updated = await context.push<bool>(
      AppRoute.updateProfile.path,
      extra: profile,
    );
    if (updated == true && mounted) {
      bloc.add(const ProfileEvent.findByID());
    }
  }

  Future<void> handleSignOut() async {
    final confirmed = await AppConfirmationDialog.show(
      context,
      title: 'session.sign_out.title'.tr(),
      message: 'session.sign_out.message'.tr(),
      confirmLabel: 'session.sign_out.action'.tr(),
      cancelLabel: 'common.cancel'.tr(),
    );
    if (confirmed && mounted) {
      sessionBloc.add(const SessionEvent.delete());
    }
  }

  Widget handleBuilder(
    BuildContext context,
    BlocState<dynamic, ProfileEvent> state,
  ) {
    return state.maybeWhen(
      success: (data, _) {
        if (data is! ProfileRes) {
          return const AppLoadingScreen();
        }
        return ListView(
          padding: const EdgeInsets.all(AppSpacing.md),
          children: [
            ProfileInfoCard(profile: data),
            const SizedBox(height: AppSpacing.lg),
            AppButton(
              label: 'profile.detail.edit'.tr(),
              icon: Icons.edit_outlined,
              variant: AppButtonVariant.outlined,
              onPressed: () => handleEdit(data),
            ),
            const SizedBox(height: AppSpacing.sm),
            AppButton(
              label: 'profile.detail.leave'.tr(),
              icon: Icons.beach_access_outlined,
              variant: AppButtonVariant.outlined,
              onPressed: () => context.push(AppRoute.searchLeave.path),
            ),
            const SizedBox(height: AppSpacing.sm),
            AppButton(
              label: 'profile.detail.overtime'.tr(),
              icon: Icons.more_time_outlined,
              variant: AppButtonVariant.outlined,
              onPressed: () => context.push(AppRoute.searchOvertime.path),
            ),
            const SizedBox(height: AppSpacing.sm),
            AppButton(
              label: 'profile.detail.payslips'.tr(),
              icon: Icons.receipt_long_outlined,
              variant: AppButtonVariant.outlined,
              onPressed: () => context.push(AppRoute.searchPayslip.path),
            ),
            const SizedBox(height: AppSpacing.sm),
            AppButton(
              label: 'profile.detail.change_password'.tr(),
              icon: Icons.lock_reset,
              variant: AppButtonVariant.outlined,
              onPressed: () =>
                  context.push(AppRoute.changePasswordProfile.path),
            ),
            const SizedBox(height: AppSpacing.sm),
            BlocConsumer<SessionBloc, BlocState<dynamic, SessionEvent>>(
              bloc: sessionBloc,
              listener: (context, s) =>
                  s.whenOrNull(error: (e) => showError(context, e.message)),
              builder: (context, s) => AppButton(
                label: 'session.sign_out.action'.tr(),
                icon: Icons.logout,
                variant: AppButtonVariant.text,
                isLoading: s.isLoading,
                onPressed: handleSignOut,
              ),
            ),
          ],
        );
      },
      error: (error) => AppErrorScreen(
        message: error.message,
        retryLabel: 'common.retry'.tr(),
        onRetry: () => bloc.add(const ProfileEvent.findByID()),
      ),
      orElse: () => const AppLoadingScreen(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('profile.detail.title'.tr()),
        actions: const [NotificationBellButton()],
      ),
      body: BlocBuilder<ProfileBloc, BlocState<dynamic, ProfileEvent>>(
        bloc: bloc,
        builder: handleBuilder,
      ),
    );
  }
}
