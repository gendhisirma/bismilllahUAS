import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/meal_provider.dart';
import '../widgets/meal_card.dart';
import '../widgets/loading_widget.dart';
import 'detail_screen.dart';

class CategoryMealsScreen extends StatefulWidget {
  final String category;
  const CategoryMealsScreen({super.key, required this.category});

  @override
  State<CategoryMealsScreen> createState() => _CategoryMealsScreenState();
}

class _CategoryMealsScreenState extends State<CategoryMealsScreen> {
  late MealProvider provider;

  @override
  void initState() {
    super.initState();
    provider = Provider.of<MealProvider>(context, listen: false);
    provider.loadMealsByCategory(widget.category);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.category),
      ),
      body: Consumer<MealProvider>(builder: (context, prov, _) {
        if (prov.isLoading) return const LoadingWidget(message: 'Loading meals...');
        if (prov.errorMessage != null) {
          return Center(
            child: Column(mainAxisSize: MainAxisSize.min, children: [
              Text('Error: ${prov.errorMessage}'),
              const SizedBox(height: 8),
              ElevatedButton(onPressed: () => prov.loadMealsByCategory(widget.category), child: const Text('Retry')),
            ]),
          );
        }
        if (prov.meals.isEmpty) return const Center(child: Text('No meals in this category'));
        return RefreshIndicator(
          onRefresh: () => prov.loadMealsByCategory(widget.category),
          child: ListView.builder(
            padding: const EdgeInsets.symmetric(vertical: 8),
            itemCount: prov.meals.length,
            itemBuilder: (context, i) {
              final m = prov.meals[i];
              return MealCard(
                meal: m,
                onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => DetailScreen(mealId: m.id))),
              );
            },
          ),
        );
      }),
    );
  }
}
