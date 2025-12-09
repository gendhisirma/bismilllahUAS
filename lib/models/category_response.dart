import 'category.dart';

class CategoryResponse {
  final List<Category> categories;
  CategoryResponse({required this.categories});

  factory CategoryResponse.fromJson(Map<String, dynamic> json) {
    final list = (json['categories'] as List<dynamic>?) ?? [];
    return CategoryResponse(
      categories: list.map((e) => Category.fromJson(e as Map<String, dynamic>)).toList(),
    );
  }
}
