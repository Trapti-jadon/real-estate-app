import 'package:real_estate_app/core/enums/user_role.dart';
import 'package:real_estate_app/data/models/user_model.dart';

/// Static user data for UI development and role switching previews.
class UsersDummy {
  UsersDummy._();

  static const UserModel admin = UserModel(
    id: 'user_admin_001',
    name: 'Admin User',
    email: 'admin@realestate.app',
    role: UserRole.admin,
  );

  static const UserModel client = UserModel(
    id: 'user_client_001',
    name: 'Client User',
    email: 'client@realestate.app',
    role: UserRole.client,
  );

  static List<UserModel> get all => [admin, client];
}
