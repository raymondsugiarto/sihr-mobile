import 'package:bloc/bloc.dart';
import 'package:hr_mobile/src/core/bloc/bloc_state.dart';
import 'package:hr_mobile/src/modules/overtime_rule/bloc/overtime_rule_event.dart';
import 'package:hr_mobile/src/modules/overtime_rule/model/overtime_rule_res.dart';
import 'package:hr_mobile/src/modules/overtime_rule/service/overtime_rule_service.dart';
import 'package:injectable/injectable.dart';

@injectable
class OvertimeRuleBloc
    extends Bloc<OvertimeRuleEvent, BlocState<dynamic, OvertimeRuleEvent>> {
  OvertimeRuleBloc(this.service) : super(const BlocState.initial()) {
    on<OvertimeRuleEvent>((event, emit) async {
      await event.map(
        findAll: (event) async {
          try {
            emit(const BlocState.loading());
            final data = await service.findAll();
            emit(
              BlocState<OvertimeRuleRes, OvertimeRuleEvent>.success(
                data: data,
                event: event,
              ),
            );
          } catch (error) {
            emit.handleError(error, (appError) => BlocState.error(appError));
          }
        },
      );
    });
  }

  final OvertimeRuleService service;
}
