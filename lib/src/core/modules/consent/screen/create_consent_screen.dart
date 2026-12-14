import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:hr_mobile/src/config/injection/injection.dart';
import 'package:hr_mobile/src/core/bloc/bloc_state.dart';
import 'package:hr_mobile/src/core/modules/consent/bloc/consent_bloc.dart';
import 'package:hr_mobile/src/core/modules/consent/bloc/consent_event.dart';
import 'package:hr_mobile/src/core/modules/consent/model/consent_policy.dart';
import 'package:hr_mobile/src/core/modules/core_ui/widget/app_button.dart';
import 'package:hr_mobile/src/core/modules/core_ui/widget/app_snackbar.dart';
import 'package:hr_mobile/src/core/style/app_size.dart';
import 'package:hr_mobile/src/core/style/app_spacing.dart';
import 'package:hr_mobile/src/core/typography/app_text_style.dart';
import 'package:material_ui/material_ui.dart';

/// Location consent in plain language (PRD 3.7). Pops `true` once accepted and
/// `false` when the user declines or goes back.
class CreateConsentScreen extends StatefulWidget {
  const CreateConsentScreen({super.key});

  @override
  State<CreateConsentScreen> createState() => _CreateConsentScreenState();
}

class _CreateConsentScreenState extends State<CreateConsentScreen> {
  final ConsentBloc bloc = getIt<ConsentBloc>();

  @override
  void dispose() {
    bloc.close();
    super.dispose();
  }

  void handleAccept() => bloc.add(const ConsentEvent.accept());

  void handleDecline() => context.pop(false);

  void handleListener(
    BuildContext context,
    BlocState<dynamic, ConsentEvent> state,
  ) {
    state.whenOrNull(
      success: (_, event) => event.whenOrNull(accept: () => context.pop(true)),
      error: (error) => showError(context, error.message),
    );
  }

  Widget handlePoint(BuildContext context, IconData icon, String textKey) {
    final scheme = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.md),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: scheme.primary, size: AppSize.iconMd),
          const SizedBox(width: AppSpacing.md),
          Expanded(child: Text(textKey.tr(), style: AppTextStyle.body)),
        ],
      ),
    );
  }

  Widget handleBuilder(
    BuildContext context,
    BlocState<dynamic, ConsentEvent> state,
  ) {
    final scheme = Theme.of(context).colorScheme;
    return SafeArea(
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: AppSize.maxFormWidth),
          child: ListView(
            padding: const EdgeInsets.all(AppSpacing.lg),
            children: [
              Icon(
                Icons.location_on_outlined,
                size: AppSize.iconLg,
                color: scheme.primary,
              ),
              const SizedBox(height: AppSpacing.md),
              Semantics(
                header: true,
                child: Text(
                  'consent.location.title'.tr(),
                  style: AppTextStyle.headline,
                ),
              ),
              const SizedBox(height: AppSpacing.sm),
              Text(
                'consent.location.intro'.tr(),
                style: AppTextStyle.body.copyWith(
                  color: scheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: AppSpacing.lg),
              handlePoint(
                context,
                Icons.touch_app_outlined,
                'consent.location.point_moment',
              ),
              handlePoint(
                context,
                Icons.phone_android,
                'consent.location.point_foreground',
              ),
              handlePoint(
                context,
                Icons.location_off_outlined,
                'consent.location.point_no_tracking',
              ),
              handlePoint(
                context,
                Icons.block,
                'consent.location.point_no_ads',
              ),
              const SizedBox(height: AppSpacing.sm),
              Text(
                'consent.location.policy'.tr(),
                style: AppTextStyle.caption.copyWith(
                  color: scheme.onSurfaceVariant,
                ),
              ),
              Semantics(
                label: 'consent.location.policy_link'.tr(
                  namedArgs: {'url': privacyPolicyUrl},
                ),
                excludeSemantics: true,
                child: SelectableText(
                  privacyPolicyUrl,
                  style: AppTextStyle.caption.copyWith(
                    color: scheme.primary,
                    decoration: TextDecoration.underline,
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.lg),
              AppButton(
                label: 'consent.location.accept'.tr(),
                icon: Icons.check,
                isLoading: state.isLoading,
                onPressed: handleAccept,
              ),
              const SizedBox(height: AppSpacing.sm),
              AppButton(
                label: 'consent.location.decline'.tr(),
                variant: AppButtonVariant.text,
                onPressed: state.isLoading ? null : handleDecline,
              ),
              const SizedBox(height: AppSpacing.xs),
              Text(
                'consent.location.decline_note'.tr(),
                textAlign: TextAlign.center,
                style: AppTextStyle.caption.copyWith(
                  color: scheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) {
          handleDecline();
        }
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text('consent.location.app_bar'.tr()),
          automaticallyImplyLeading: false,
        ),
        body: BlocConsumer<ConsentBloc, BlocState<dynamic, ConsentEvent>>(
          bloc: bloc,
          listener: handleListener,
          builder: handleBuilder,
        ),
      ),
    );
  }
}
