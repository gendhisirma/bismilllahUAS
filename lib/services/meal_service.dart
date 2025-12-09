import 'dart:convert';
import 'package:http/http.dart' as http;
import '../constants.dart';
import '../models/category_response.dart';
import '../models/meal_response.dart';
import '../models/meal.dart';

class MealService {
  Future<CategoryResponse> getCategories() async {
    final resp = await http.get(Uri.parse("${baseUrl}categories.php"));
    if (resp.statusCode == 200) {
      return CategoryResponse.fromJson(jsonDecode(resp.body));
    } else {
      throw Exception('Failed to load categories (${resp.statusCode})');
    }
  }

  // filter.php returns only idMeal, strMeal, strMealThumb
  Future<MealResponse> getMealsByCategory(String category) async {
    final resp = await http.get(Uri.parse("${baseUrl}filter.php?c=${Uri.encodeComponent(category)}"));
    if (resp.statusCode == 200) {
      // The filter response has 'meals' with less fields,
      // but we'll map to Meal with available fields.
      final data = jsonDecode(resp.body) as Map<String, dynamic>;
      final list = (data['meals'] as List<dynamic>?) ?? [];
      final meals = list.map((e) {
        final m = e as Map<String, dynamic>;
        return Meal(
          id: m['idMeal'] ?? '',
          name: m['strMeal'] ?? '',
          thumbnail: m['strMealThumb'] ?? '',
        );
      }).toList();
      return MealResponse(meals: meals);
    } else {
      throw Exception('Failed to load meals by category (${resp.statusCode})');
    }
  }

  Future<Meal> getMealDetail(String id) async {
    final resp = await http.get(Uri.parse("${baseUrl}lookup.php?i=${Uri.encodeComponent(id)}"));
    if (resp.statusCode == 200) {
      final data = jsonDecode(resp.body) as Map<String, dynamic>;
      final list = (data['meals'] as List<dynamic>?) ?? [];
      if (list.isEmpty) throw Exception('Detail not found');
      return Meal.fromJson(list[0] as Map<String, dynamic>);
    } else {
      throw Exception('Failed to load meal detail (${resp.statusCode})');
    }
  }

  Future<MealResponse> searchMeals(String query) async {
    final resp = await http.get(Uri.parse("${baseUrl}search.php?s=${Uri.encodeComponent(query)}"));
    if (resp.statusCode == 200) {
      return MealResponse.fromJson(jsonDecode(resp.body));
    } else {
      throw Exception('Failed to search meals (${resp.statusCode})');
    }
  }
}
