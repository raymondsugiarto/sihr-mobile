import 'package:flutter/widgets.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:hr_mobile/src/config/injection/injection.dart';
import 'package:hr_mobile/src/core/modules/session/bloc/session_bloc.dart';
import 'package:hr_mobile/src/core/modules/session/bloc/session_event.dart';

/// Shared BLoC lifecycle and form helpers for session screens.
mixin SessionFormMixin<T extends StatefulWidget> on State<T> {
  final SessionBloc bloc = getIt<SessionBloc>();
  final GlobalKey<FormBuilderState> formKey = GlobalKey<FormBuilderState>();

  @override
  void initState() {
    super.initState();
    bloc.add(const SessionEvent.findCompanyCode());
  }

  @override
  void dispose() {
    bloc.close();
    super.dispose();
  }

  Map<String, dynamic>? validateSessionForm() {
    final form = formKey.currentState;
    if (form == null || !form.saveAndValidate()) {
      return null;
    }
    return form.instantValue;
  }

  void applyRememberedCompanyCode(dynamic data) {
    if (data is String) {
      formKey.currentState?.fields['companyCode']?.didChange(data);
    }
  }
}
