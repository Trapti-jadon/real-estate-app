import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

/// Property category for home screen filters.
class PropertyCategory {
  const PropertyCategory({
    required this.id,
    required this.name,
    required this.icon,
  });

  final String id;
  final String name;
  final IconData icon;
}

class CategoriesDummy {
  CategoriesDummy._();

  static const List<PropertyCategory> list = [
    PropertyCategory(id: 'all', name: 'All', icon: Iconsax.category),
    PropertyCategory(id: 'house', name: 'House', icon: Iconsax.home),
    PropertyCategory(id: 'apartment', name: 'Apartment', icon: Iconsax.building),
    PropertyCategory(id: 'villa', name: 'Villa', icon: Iconsax.buildings_2),
    PropertyCategory(id: 'office', name: 'Office', icon: Iconsax.building_4),
    PropertyCategory(id: 'land', name: 'Land', icon: Iconsax.map),
  ];
}
