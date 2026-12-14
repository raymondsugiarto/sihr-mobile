import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hr_mobile/src/core/error/app_error.dart';

part 'bloc_state.freezed.dart';

/// Shared state for every feature BLoC (MO-BLOC-008).
@freezed
sealed class BlocState<T, V> with _$BlocState<T, V> {
  const factory BlocState.initial() = _Initial<T, V>;
  const factory BlocState.loading() = _Loading<T, V>;
  const factory BlocState.success({T? data, required V event}) = _Success<T, V>;
  const factory BlocState.error(AppError error) = _Error<T, V>;
}

extension BlocStateX on BlocState<dynamic, dynamic> {
  bool get isLoading => maybeWhen(loading: () => true, orElse: () => false);
}

extension EmitterX<S> on Emitter<S> {
  /// Emits the state built from [error], wrapped as an [AppError].
  void handleError(Object error, S Function(AppError appError) builder) {
    this(builder(error is AppError ? error : AppError(error)));
  }
}
