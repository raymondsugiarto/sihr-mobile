import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:hr_mobile/src/config/injection/injection.dart';
import 'package:hr_mobile/src/core/bloc/bloc_state.dart';
import 'package:hr_mobile/src/core/modules/consent/bloc/consent_bloc.dart';
import 'package:hr_mobile/src/core/modules/consent/bloc/consent_event.dart';
import 'package:hr_mobile/src/router/app_route.dart';
import 'package:material_ui/material_ui.dart';

/// Shows the location consent screen once after sign-in when the user has not
/// accepted it yet. A failed lookup is ignored; the clock action still asks
/// when the server requires consent. Declining keeps the user in the app.
class LocationConsentGate extends StatefulWidget {
  const LocationConsentGate({super.key, required this.child});

  final Widget child;

  @override
  State<LocationConsentGate> createState() => _LocationConsentGateState();
}

class _LocationConsentGateState extends State<LocationConsentGate> {
  final ConsentBloc bloc = getIt<ConsentBloc>();

  @override
  void initState() {
    super.initState();
    bloc.add(const ConsentEvent.check());
  }

  @override
  void dispose() {
    bloc.close();
    super.dispose();
  }

  void handleListener(
    BuildContext context,
    BlocState<dynamic, ConsentEvent> state,
  ) {
    state.whenOrNull(
      success: (data, event) => event.whenOrNull(
        check: () {
          if (data == false) {
            context.push<bool>(AppRoute.createConsent.path);
          }
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<ConsentBloc, BlocState<dynamic, ConsentEvent>>(
      bloc: bloc,
      listener: handleListener,
      child: widget.child,
    );
  }
}
