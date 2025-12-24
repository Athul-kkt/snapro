enum UserType {
  client,
  photographer,
  assistant,
  admin,
}

extension UserTypeExtension on UserType {
  String get name {
    switch (this) {
      case UserType.client:
        return 'user';
      case UserType.photographer:
        return 'photographer';
      case UserType.assistant:
        return 'assistant';
      case UserType.admin:
        return 'admin';
    }
  }

  String get displayName {
    switch (this) {
      case UserType.client:
        return 'Client';
      case UserType.photographer:
        return 'Photographer';
      case UserType.assistant:
        return 'Assistant';
      case UserType.admin:
        return 'Admin';
    }
  }
  

  static UserType fromString(String role) {
    switch (role.toLowerCase()) {
      case 'client':
        return UserType.client;
      case 'photographer':
        return UserType.photographer;
      case 'assistant':
        return UserType.assistant;
      case 'admin':
        return UserType.admin;
      default:
        throw Exception('Invalid user role: $role');
    }
  }
}
