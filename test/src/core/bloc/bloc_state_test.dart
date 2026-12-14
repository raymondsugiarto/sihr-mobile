import 'package:bloc/bloc.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hr_mobile/src/core/bloc/bloc_state.dart';
import 'package:hr_mobile/src/core/error/app_error.dart';

class _ErrorCubitEvent {}

class _ErrorBloc extends Bloc<_ErrorCubitEvent, BlocState<dynamic, String>> {
  _ErrorBloc(this.error) : super(const BlocState.initial()) {
    on<_ErrorCubitEvent>((_, emit) {
      emit.handleError(error, (appError) => BlocState.error(appError));
    });
  }

  final Object error;
}

void main() {
  group('BlocStateX', () {
    test('given [loading], when [isLoading], then returns true', () {
      expect(const BlocState<dynamic, String>.loading().isLoading, isTrue);
    });

    test('given [other states], when [isLoading], then returns false', () {
      expect(const BlocState<dynamic, String>.initial().isLoading, isFalse);
      expect(
        const BlocState<dynamic, String>.success(event: 'e').isLoading,
        isFalse,
      );
      expect(
        const BlocState<dynamic, String>.error(AppError('x')).isLoading,
        isFalse,
      );
    });
  });

  group('EmitterX', () {
    blocTest<_ErrorBloc, BlocState<dynamic, String>>(
      'given [raw error], when [handleError], then emits [error state with AppError]',
      build: () => _ErrorBloc('boom'),
      act: (bloc) => bloc.add(_ErrorCubitEvent()),
      expect: () => [const BlocState<dynamic, String>.error(AppError('boom'))],
    );

    blocTest<_ErrorBloc, BlocState<dynamic, String>>(
      'given [AppError], when [handleError], then emits [the same AppError]',
      build: () => _ErrorBloc(const AppError('boom')),
      act: (bloc) => bloc.add(_ErrorCubitEvent()),
      expect: () => [const BlocState<dynamic, String>.error(AppError('boom'))],
    );
  });
}
