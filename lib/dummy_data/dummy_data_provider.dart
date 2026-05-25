import 'package:real_estate_app/data/models/property_model.dart';
import 'package:real_estate_app/data/models/user_model.dart';
import 'package:real_estate_app/dummy_data/categories_dummy.dart';
import 'package:real_estate_app/dummy_data/properties_dummy.dart';
import 'package:real_estate_app/dummy_data/users_dummy.dart';

/// Single entry point for mock data during development.
class DummyDataProvider {
  DummyDataProvider._();

  static List<PropertyModel> get properties => PropertiesDummy.list;
  static List<PropertyModel> get featuredProperties => PropertiesDummy.featured;
  static List<PropertyModel> get nearbyProperties => PropertiesDummy.nearby;
  static List<PropertyCategory> get categories => CategoriesDummy.list;
  static List<UserModel> get users => UsersDummy.all;
  static UserModel get adminUser => UsersDummy.admin;
  static UserModel get clientUser => UsersDummy.client;
}
