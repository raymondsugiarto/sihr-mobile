import 'package:bloc/bloc.dart';
import 'package:hr_mobile/src/core/bloc/bloc_state.dart';
import 'package:hr_mobile/src/entity/pagination_result.dart';
import 'package:hr_mobile/src/modules/payslip/bloc/payslip_event.dart';
import 'package:hr_mobile/src/modules/payslip/model/payslip_detail_res.dart';
import 'package:hr_mobile/src/modules/payslip/model/payslip_res.dart';
import 'package:hr_mobile/src/modules/payslip/service/payslip_service.dart';
import 'package:injectable/injectable.dart';

@injectable
class PayslipBloc extends Bloc<PayslipEvent, BlocState<dynamic, PayslipEvent>> {
  PayslipBloc(this.service) : super(const BlocState.initial()) {
    on<PayslipEvent>((event, emit) async {
      await event.map(
        findByFilter: (event) async {
          try {
            emit(const BlocState.loading());
            final data = await service.findByFilter(event.params);
            emit(
              BlocState<PaginationResult<PayslipRes>, PayslipEvent>.success(
                data: data,
                event: event,
              ),
            );
          } catch (error) {
            emit.handleError(error, (appError) => BlocState.error(appError));
          }
        },
        findByID: (event) async {
          try {
            emit(const BlocState.loading());
            final data = await service.findByID(event.id);
            emit(
              BlocState<PayslipDetailRes, PayslipEvent>.success(
                data: data,
                event: event,
              ),
            );
          } catch (error) {
            emit.handleError(error, (appError) => BlocState.error(appError));
          }
        },
        download: (event) async {
          try {
            emit(const BlocState.loading());
            await service.download(event.id, event.data);
            emit(BlocState<void, PayslipEvent>.success(event: event));
          } catch (error) {
            emit.handleError(error, (appError) => BlocState.error(appError));
          }
        },
      );
    });
  }

  final PayslipService service;
}
