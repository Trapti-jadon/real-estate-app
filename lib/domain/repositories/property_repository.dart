import 'package:real_estate_app/core/errors/failure.dart';
import 'package:real_estate_app/domain/entities/property_entity.dart';

/// Repository contract — implement in [data] layer.
abstract class PropertyRepository {
  Future<({List<PropertyEntity>? data, Failure? failure})> getProperties();

  Future<({PropertyEntity? data, Failure? failure})> getPropertyById(
    String id,
  );
}
