/// Tenant user roles from the HR API (MO-ENUM-001).
enum UserRole {
  tenantAdmin('tenant_admin'),
  hr('hr'),
  manager('manager'),
  employee('employee');

  const UserRole(this.value);

  final String value;

  static UserRole? fromValue(String? value) {
    for (final role in UserRole.values) {
      if (role.value == value) {
        return role;
      }
    }
    return null;
  }
}
