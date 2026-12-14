/// Approval status shared by attendance events and correction requests.
enum ApprovalStatus {
  approved('approved'),
  pending('pending'),
  rejected('rejected'),
  cancelled('cancelled');

  const ApprovalStatus(this.value);

  final String value;

  static ApprovalStatus? fromValue(String? value) {
    for (final status in ApprovalStatus.values) {
      if (status.value == value) {
        return status;
      }
    }
    return null;
  }
}
