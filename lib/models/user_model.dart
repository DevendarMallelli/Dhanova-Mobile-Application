enum UserRole {
  admin,
  resident,
  security,
  facilityManager,
}

class UserModel {
  final String id;
  final String email;
  final String name;
  final UserRole role;
  final String? avatar;
  final String? unit;

  UserModel({
    required this.id,
    required this.email,
    required this.name,
    required this.role,
    this.avatar,
    this.unit,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] ?? '',
      email: json['email'] ?? '',
      name: json['name'] ?? '',
      role: UserRole.values.firstWhere(
        (role) => role.name == json['role'],
        orElse: () => UserRole.resident,
      ),
      avatar: json['avatar'],
      unit: json['unit'],
    );
  }

  String get roleDisplayName {
    switch (role) {
      case UserRole.admin:
        return 'Admin';
      case UserRole.resident:
        return 'Resident';
      case UserRole.security:
        return 'Security Guard';
      case UserRole.facilityManager:
        return 'Facility Manager';
    }
  }
}