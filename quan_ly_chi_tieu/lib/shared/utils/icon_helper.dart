import 'package:flutter/material.dart';

/// Maps icon codePoints to const [IconData] instances.
///
/// Flutter's release build tree-shakes icon fonts, which requires all
/// [IconData] references to be compile-time constants. Since we store
/// icon codePoints in Firestore and reconstruct them at runtime, we
/// need this lookup map to return const instances instead of using
/// `IconData(codePoint, fontFamily: 'MaterialIcons')`.
///
/// This map must contain every icon available in [IconPickerGrid.availableIcons].
final Map<int, IconData> _iconMap = {
  Icons.star.codePoint: Icons.star,
  Icons.favorite.codePoint: Icons.favorite,
  Icons.pets.codePoint: Icons.pets,
  Icons.checkroom.codePoint: Icons.checkroom,
  Icons.shopping_bag.codePoint: Icons.shopping_bag,
  Icons.receipt_long.codePoint: Icons.receipt_long,
  Icons.restaurant.codePoint: Icons.restaurant,
  Icons.coffee.codePoint: Icons.coffee,
  Icons.local_hospital.codePoint: Icons.local_hospital,
  Icons.directions_car.codePoint: Icons.directions_car,
  Icons.flight.codePoint: Icons.flight,
  Icons.home.codePoint: Icons.home,
  Icons.school.codePoint: Icons.school,
  Icons.sports_esports.codePoint: Icons.sports_esports,
  Icons.movie.codePoint: Icons.movie,
  Icons.music_note.codePoint: Icons.music_note,
  Icons.fitness_center.codePoint: Icons.fitness_center,
  Icons.park.codePoint: Icons.park,
  Icons.beach_access.codePoint: Icons.beach_access,
  Icons.cake.codePoint: Icons.cake,
  // Default fallback icon
  Icons.category.codePoint: Icons.category,
};

/// Returns a const [IconData] for the given [codePoint].
/// Falls back to [Icons.category] if not found in the map.
IconData iconDataFromCodePoint(int codePoint) {
  return _iconMap[codePoint] ?? Icons.category;
}
