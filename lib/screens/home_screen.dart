import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/meal_provider.dart';
import '../widgets/loading_widget.dart';
import '../widgets/category_card.dart';
import 'category_meals_screen.dart';
import 'search_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late MealProvider provider;

  @override
  void initState() {
    super.initState();
    provider = Provider.of<MealProvider>(context, listen: false);
    provider.loadCategories();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Meal Explorer'),
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const SearchScreen())),
          )
        ],
      ),
      body: Consumer<MealProvider>(
        builder: (context, prov, _) {
          if (prov.isLoading) return const LoadingWidget(message: 'Loading categories...');
          if (prov.errorMessage != null) {
            return Center(
              child: Column(mainAxisSize: MainAxisSize.min, children: [
                Text('Error: ${prov.errorMessage}'),
                const SizedBox(height: 8),
                ElevatedButton(onPressed: () => prov.loadCategories(), child: const Text('Retry')),
              ]),
            );
          }
          if (prov.categories.isEmpty) return const Center(child: Text('No categories found'));
          return RefreshIndicator(
            onRefresh: () => prov.loadCategories(),
            child: GridView.builder(
              padding: const EdgeInsets.all(12),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 3/2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
              ),
              itemCount: prov.categories.length,
              itemBuilder: (context, i) {
                final c = prov.categories[i];
                return CategoryCard(
                  category: c,
                  onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => CategoryMealsScreen(category: c.name))),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
