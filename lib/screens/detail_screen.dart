import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/meal_provider.dart';
import '../widgets/loading_widget.dart';

class DetailScreen extends StatefulWidget {
  final String mealId;
  const DetailScreen({super.key, required this.mealId});

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  bool loading = true;
  String? error;
  dynamic meal;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() {
      loading = true;
      error = null;
    });
    final prov = Provider.of<MealProvider>(context, listen: false);
    await prov.loadMealDetail(widget.mealId);
    if (prov.errorMessage != null) {
      setState(() {
        loading = false;
        error = prov.errorMessage;
      });
    } else {
      setState(() {
        loading = false;
        meal = prov.selectedMeal;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Meal Detail'),
      ),
      body: loading
          ? const LoadingWidget(message: 'Loading detail...')
          : error != null
          ? Center(
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          Text('Error: $error'),
          const SizedBox(height: 8),
          ElevatedButton(onPressed: _load, child: const Text('Retry')),
        ]),
      )
          : SingleChildScrollView(
        padding: const EdgeInsets.all(12),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          if (meal.thumbnail.isNotEmpty)
            Center(child: Image.network(meal.thumbnail, height: 240, fit: BoxFit.cover)),
          const SizedBox(height: 12),
          Text(meal.name, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          if (meal.category.isNotEmpty) Text('Category: ${meal.category}'),
          if (meal.area.isNotEmpty) Text('Area: ${meal.area}'),
          const SizedBox(height: 12),
          const Text('Instructions:', style: TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          Text(meal.instructions),
        ]),
      ),
    );
  }
}
