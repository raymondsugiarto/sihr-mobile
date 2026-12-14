/// What a consent covers. `value` is the exact API string.
enum ConsentKind {
  location('location');

  const ConsentKind(this.value);

  final String value;

  static ConsentKind? fromValue(String? value) {
    for (final kind in ConsentKind.values) {
      if (kind.value == value) {
        return kind;
      }
    }
    return null;
  }
}
