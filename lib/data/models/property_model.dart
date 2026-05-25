import 'package:real_estate_app/core/enums/property_listing_type.dart';
import 'package:real_estate_app/domain/entities/property_entity.dart';

/// Data transfer object — maps to/from API JSON when integrated.
class PropertyModel {
  const PropertyModel({
    required this.id,
    required this.title,
    required this.price,
    required this.listingType,
    this.address,
    this.imageUrl,
    this.rating,
  });

  final String id;
  final String title;
  final double price;
  final PropertyListingType listingType;
  final String? address;
  final String? imageUrl;
  final double? rating;

  factory PropertyModel.fromJson(Map<String, dynamic> json) {
    return PropertyModel(
      id: json['id'] as String? ?? '',
      title: json['title'] as String? ?? '',
      price: (json['price'] as num?)?.toDouble() ?? 0,
      listingType: PropertyListingType.values.firstWhere(
        (e) => e.name == json['listing_type'],
        orElse: () => PropertyListingType.sale,
      ),
      address: json['address'] as String?,
      imageUrl: json['image_url'] as String?,
      rating: (json['rating'] as num?)?.toDouble(),
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'price': price,
        'listing_type': listingType.name,
        'address': address,
        'image_url': imageUrl,
        'rating': rating,
      };

  PropertyEntity toEntity() => PropertyEntity(
        id: id,
        title: title,
        price: price,
        listingType: listingType,
        address: address,
        imageUrl: imageUrl,
      );

  factory PropertyModel.fromEntity(PropertyEntity entity) => PropertyModel(
        id: entity.id,
        title: entity.title,
        price: entity.price,
        listingType: entity.listingType,
        address: entity.address,
        imageUrl: entity.imageUrl,
      );
}
