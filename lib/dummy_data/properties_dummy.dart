import 'package:real_estate_app/core/enums/property_listing_type.dart';
import 'package:real_estate_app/data/models/property_model.dart';

/// Static property data for UI development and previews.
class PropertiesDummy {
  PropertiesDummy._();

  static final List<PropertyModel> list = [
    const PropertyModel(
      id: 'prop_001',
      title: 'Modern Villa with Pool',
      price: 850000,
      listingType: PropertyListingType.sale,
      address: '123 Palm Avenue, Miami, FL',
      rating: 4.9,
    ),
    const PropertyModel(
      id: 'prop_002',
      title: 'Downtown Luxury Apartment',
      price: 3200,
      listingType: PropertyListingType.rent,
      address: '45 Main Street, New York, NY',
      rating: 4.7,
    ),
    const PropertyModel(
      id: 'prop_003',
      title: 'Suburban Family Home',
      price: 425000,
      listingType: PropertyListingType.sale,
      address: '78 Oak Lane, Austin, TX',
      rating: 4.6,
    ),
    const PropertyModel(
      id: 'prop_004',
      title: 'Oceanfront Penthouse',
      price: 1250000,
      listingType: PropertyListingType.sale,
      address: '9 Coastal Drive, San Diego, CA',
      rating: 5.0,
    ),
    const PropertyModel(
      id: 'prop_005',
      title: 'Cozy Studio Loft',
      price: 1800,
      listingType: PropertyListingType.rent,
      address: '210 Arts District, Los Angeles, CA',
      rating: 4.5,
    ),
    const PropertyModel(
      id: 'prop_006',
      title: 'Garden Townhouse',
      price: 589000,
      listingType: PropertyListingType.sale,
      address: '56 Maple Court, Seattle, WA',
      rating: 4.8,
    ),
    const PropertyModel(
      id: 'prop_007',
      title: 'Lakeview Cottage',
      price: 365000,
      listingType: PropertyListingType.lease,
      address: '14 Lake Road, Denver, CO',
      rating: 4.4,
    ),
    const PropertyModel(
      id: 'prop_008',
      title: 'Smart City Condo',
      price: 2750,
      listingType: PropertyListingType.rent,
      address: '88 Innovation Blvd, Boston, MA',
      rating: 4.6,
    ),
  ];

  static List<PropertyModel> get featured => list.take(4).toList();

  static List<PropertyModel> get nearby => list;
}
