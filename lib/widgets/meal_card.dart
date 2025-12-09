import 'package:flutter/material.dart';
import '../models/meal.dart';
import '../constants.dart';

class MealCard extends StatelessWidget {
  final Meal meal;
  final VoidCallback? onTap;
  const MealCard({super.key, required this.meal, this.onTap});

  @override
  Widget build(BuildContext context) {
    final img = meal.thumbnail.isNotEmpty ? meal.thumbnail : imagePlaceholder;
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      child: ListTile(
        onTap: onTap,
        leading: ClipRRect(
          borderRadius: BorderRadius.circular(6),
          child: Image.network(img, width: 72, height: 72, fit: BoxFit.cover, errorBuilder: (_, __, ___) => Image.network(imagePlaceholder)),
        ),
        title: Text(meal.name),
        subtitle: Text(meal.category.isNotEmpty ? meal.category : ''),
        trailing: const Icon(Icons.arrow_forward_ios, size: 14),
      ),
    );
  }
}
