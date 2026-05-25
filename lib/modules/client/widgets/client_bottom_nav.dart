import 'package:flutter/material.dart';
import 'package:real_estate_app/shared/widgets/navigation/floating_bottom_nav.dart';

/// Client shell floating bottom navigation.
class ClientBottomNav extends StatelessWidget {
  const ClientBottomNav({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  final int currentIndex;
  final ValueChanged<int> onTap;

  @override
  Widget build(BuildContext context) {
    return FloatingBottomNavBar(
      currentIndex: currentIndex,
      onTap: onTap,
    );
  }
}
