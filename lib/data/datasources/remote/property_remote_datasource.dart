import 'package:real_estate_app/data/models/property_model.dart';

/// Remote data source contract — implement with HTTP client later.
abstract class PropertyRemoteDataSource {
  Future<List<PropertyModel>> fetchProperties();
  Future<PropertyModel> fetchPropertyById(String id);
}

/// Placeholder implementation for project bootstrap.
class PropertyRemoteDataSourceImpl implements PropertyRemoteDataSource {
  @override
  Future<List<PropertyModel>> fetchProperties() async {
    throw UnimplementedError('Integrate API client');
  }

  @override
  Future<PropertyModel> fetchPropertyById(String id) async {
    throw UnimplementedError('Integrate API client');
  }
}
