import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:hr_mobile/src/core/bloc/bloc_state.dart';
import 'package:hr_mobile/src/core/modules/core_ui/widget/app_snackbar.dart';
import 'package:hr_mobile/src/core/modules/session/bloc/session_bloc.dart';
import 'package:hr_mobile/src/core/modules/session/bloc/session_event.dart';
import 'package:hr_mobile/src/core/modules/session/model/session_create_req.dart';
import 'package:hr_mobile/src/core/modules/session/widget/create_session_form.dart';
import 'package:hr_mobile/src/core/modules/session/widget/session_form_mixin.dart';
import 'package:hr_mobile/src/core/modules/session/widget/session_hero_header.dart';
import 'package:hr_mobile/src/core/style/app_size.dart';
import 'package:hr_mobile/src/core/style/app_spacing.dart';
import 'package:hr_mobile/src/router/app_route.dart';

/// Sign-in with company code + email + password (PRD 3.9).
class CreateSessionScreen extends StatefulWidget {
  const CreateSessionScreen({super.key});

  @override
  State<CreateSessionScreen> createState() => _CreateSessionScreenState();
}

class _CreateSessionScreenState extends State<CreateSessionScreen>
    with SessionFormMixin {
  static const String _backgroundAsset = 'assets/images/signin_bg.jpg';

  void handleSubmit() {
    final values = validateSessionForm();
    if (values == null) {
      return;
    }
    bloc.add(
      SessionEvent.create(
        data: SessionCreateReq(
          companyCode: (values['companyCode'] as String).trim().toUpperCase(),
          email: (values['email'] as String).trim(),
          password: values['password'] as String,
        ),
      ),
    );
  }

  void handleForgotPassword() {
    context.push(AppRoute.forgotPasswordSession.path);
  }

  void handleListener(
    BuildContext context,
    BlocState<dynamic, SessionEvent> state,
  ) {
    state.whenOrNull(
      success: (data, event) => event.whenOrNull(
        findCompanyCode: () => applyRememberedCompanyCode(data),
      ),
      error: (error) => showError(context, error.message),
    );
  }

  Widget handleBuilder(
    BuildContext context,
    BlocState<dynamic, SessionEvent> state,
  ) {
    return LayoutBuilder(
      builder: (context, constraints) => SingleChildScrollView(
        child: ConstrainedBox(
          constraints: BoxConstraints(minHeight: constraints.maxHeight),
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.lg,
              vertical: AppSpacing.md,
            ),
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(
                  maxWidth: AppSize.maxFormWidth,
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const SessionHeroHeader(),
                    const SizedBox(height: AppSpacing.lg),
                    CreateSessionForm(
                      formKey: formKey,
                      isLoading: state.isLoading,
                      onSubmit: handleSubmit,
                      onForgotPassword: handleForgotPassword,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: scheme.scrim,
        body: Stack(
          fit: StackFit.expand,
          children: [
            Image.asset(
              _backgroundAsset,
              fit: BoxFit.cover,
              alignment: Alignment.topCenter,
            ),
            DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    scheme.scrim.withValues(alpha: 0.45),
                    scheme.scrim.withValues(alpha: 0.15),
                    scheme.scrim.withValues(alpha: 0.72),
                  ],
                  stops: const [0.0, 0.42, 1.0],
                ),
              ),
            ),
            SafeArea(
              child:
                  BlocConsumer<SessionBloc, BlocState<dynamic, SessionEvent>>(
                    bloc: bloc,
                    listener: handleListener,
                    builder: handleBuilder,
                  ),
            ),
          ],
        ),
      ),
    );
  }
}
