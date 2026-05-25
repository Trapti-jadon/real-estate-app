import 'package:real_estate_app/core/enums/property_listing_type.dart';

/// Domain entity — independent of API/JSON shape.
class PropertyEntity {
  const PropertyEntity({
    required this.id,
    required this.title,
    required this.price,
    required this.listingType,
    this.address,
    this.imageUrl,
  });

  final String id;
  final String title;
  final double price;
  final PropertyListingType listingType;
  final String? address;
  final String? imageUrl;
}
