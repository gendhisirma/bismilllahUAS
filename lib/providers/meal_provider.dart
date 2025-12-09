import 'package:flutter/material.dart';
import '../services/meal_service.dart';
import '../models/category.dart';
import '../models/meal.dart';

class MealProvider extends ChangeNotifier {
  final MealService _service = MealService();

  List<Category> categories = [];
  List<Meal> meals = [];
  Meal? selectedMeal;

  bool isLoading = false;
  String? errorMessage;

  // Load categories
  Future<void> loadCategories() async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();
    try {
      final resp = await _service.getCategories();
      categories = resp.categories;
    } catch (e) {
      errorMessage = e.toString();
    }
    isLoading = false;
    notifyListeners();
  }

  // Load meals by category (filter)
  Future<void> loadMealsByCategory(String category) async {
    isLoading = true;
    errorMessage = null;
    meals = [];
    notifyListeners();
    try {
      final resp = await _service.getMealsByCategory(category);
      meals = resp.meals;
    } catch (e) {
      errorMessage = e.toString();
    }
    isLoading = false;
    notifyListeners();
  }

  // Search meals (returns list)
  Future<List<Meal>> searchMeals(String query) async {
    try {
      final resp = await _service.searchMeals(query);
      return resp.meals;
    } catch (e) {
      return [];
    }
  }

  // Load detail meal
  Future<void> loadMealDetail(String id) async {
    isLoading = true;
    errorMessage = null;
    selectedMeal = null;
    notifyListeners();
    try {
      selectedMeal = await _service.getMealDetail(id);
    } catch (e) {
      errorMessage = e.toString();
    }
    isLoading = false;
    notifyListeners();
  }
}
