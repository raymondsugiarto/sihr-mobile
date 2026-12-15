/// Kind of a payslip line. `value` is the exact API string in `lines[].kind`.
enum PayslipLineKind {
  earning('earning'),
  deduction('deduction');

  const PayslipLineKind(this.value);

  final String value;

  static PayslipLineKind? fromValue(String? value) {
    for (final kind in PayslipLineKind.values) {
      if (kind.value == value) {
        return kind;
      }
    }
    return null;
  }
}
