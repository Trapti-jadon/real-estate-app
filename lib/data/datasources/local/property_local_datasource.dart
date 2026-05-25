import 'package:real_estate_app/data/models/property_model.dart';

/// Local cache / offline storage contract.
abstract class PropertyLocalDataSource {
  Future<void> cacheProperties(List<PropertyModel> properties);
  Future<List<PropertyModel>?> getCachedProperties();
}

/// Placeholder implementation for project bootstrap.
class PropertyLocalDataSourceImpl implements PropertyLocalDataSource {
  @override
  Future<void> cacheProperties(List<PropertyModel> properties) async {
    throw UnimplementedError('Integrate local storage');
  }

  @override
  Future<List<PropertyModel>?> getCachedProperties() async {
    throw UnimplementedError('Integrate local storage');
  }
}
