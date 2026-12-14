/// How an overtime request is filed: before working (`request`) or after
/// working (`claim`, checked against attendance by the server).
enum OvertimeSource {
  request('request'),
  claim('claim');

  const OvertimeSource(this.value);

  final String value;

  static OvertimeSource? fromValue(String? value) {
    for (final source in OvertimeSource.values) {
      if (source.value == value) {
        return source;
      }
    }
    return null;
  }
}
