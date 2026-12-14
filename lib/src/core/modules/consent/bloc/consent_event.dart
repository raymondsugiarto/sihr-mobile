import 'package:freezed_annotation/freezed_annotation.dart';

part 'consent_event.freezed.dart';

@freezed
sealed class ConsentEvent with _$ConsentEvent {
  /// Asks whether the location consent was already given.
  const factory ConsentEvent.check() = _Check;

  /// Gives the location consent.
  const factory ConsentEvent.accept() = _Accept;
}
