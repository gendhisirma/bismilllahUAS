import 'meal.dart';

class MealResponse {
  final List<Meal> meals;
  MealResponse({required this.meals});

  factory MealResponse.fromJson(Map<String, dynamic> json) {
    final list = (json['meals'] as List<dynamic>?) ?? [];
    return MealResponse(
      meals: list.map((e) => Meal.fromJson(e as Map<String, dynamic>)).toList(),
    );
  }
}
