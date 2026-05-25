import 'package:real_estate_app/core/enums/user_role.dart';

/// Domain entity for authenticated users.
class UserEntity {
  const UserEntity({
    required this.id,
    required this.name,
    required this.email,
    required this.role,
  });

  final String id;
  final String name;
  final String email;
  final UserRole role;
}
