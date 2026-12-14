enum RosterAssignmentType {
  shift('shift'),
  dayOff('day_off'),
  holiday('holiday');

  const RosterAssignmentType(this.value);

  final String value;

  static RosterAssignmentType? fromValue(String? value) {
    for (final type in RosterAssignmentType.values) {
      if (type.value == value) {
        return type;
      }
    }
    return null;
  }
}
