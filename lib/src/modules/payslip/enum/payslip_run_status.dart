/// Status of the payroll run behind a payslip. `value` is the exact API string
/// in `runStatus`; an employee only ever sees approved or locked payslips.
enum PayslipRunStatus {
  approved('approved'),
  locked('locked');

  const PayslipRunStatus(this.value);

  final String value;

  static PayslipRunStatus? fromValue(String? value) {
    for (final status in PayslipRunStatus.values) {
      if (status.value == value) {
        return status;
      }
    }
    return null;
  }
}
