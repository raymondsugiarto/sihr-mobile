/// Tenant rounding mode of paid overtime minutes.
enum OvertimeRoundingMode {
  down('down'),
  nearest('nearest');

  const OvertimeRoundingMode(this.value);

  final String value;

  static OvertimeRoundingMode? fromValue(String? value) {
    for (final mode in OvertimeRoundingMode.values) {
      if (mode.value == value) {
        return mode;
      }
    }
    return null;
  }
}
