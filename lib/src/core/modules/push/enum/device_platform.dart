/// Push platform of a registered device. `value` is the exact API string.
enum DevicePlatform {
  android('android'),
  ios('ios');

  const DevicePlatform(this.value);

  final String value;

  static DevicePlatform? fromValue(String? value) {
    for (final platform in DevicePlatform.values) {
      if (platform.value == value) {
        return platform;
      }
    }
    return null;
  }
}
