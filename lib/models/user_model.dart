// models/user_model.dart
enum UserRole { farmer, retailer, customer, admin, agent, expert }

class UserModel {
  final String id;
  final String phoneNumber;
  final UserRole role;
  final String name;
  final String? language;

  UserModel({
    required this.id,
    required this.phoneNumber,
    required this.role,
    required this.name,
    this.language,
  });
}