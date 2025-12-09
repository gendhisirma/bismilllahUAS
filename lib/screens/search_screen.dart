import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/meal_provider.dart';
import '../widgets/loading_widget.dart';
import '../widgets/meal_card.dart';
import 'detail_screen.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});
  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _ctrl = TextEditingController();
  bool searching = false;
  List<dynamic> results = [];

  Future<void> _doSearch(String q) async {
    if (q.trim().isEmpty) return;
    setState(() {
      searching = true;
      results = [];
    });
    final prov = Provider.of<MealProvider>(context, listen: false);
    final list = await prov.searchMeals(q);
    setState(() {
      results = list;
      searching = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final prov = Provider.of<MealProvider>(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Search meals')),
      body: Column(children: [
        Padding(
          padding: const EdgeInsets.all(12),
          child: Row(children: [
            Expanded(
              child: TextField(
                controller: _ctrl,
                decoration: const InputDecoration(hintText: 'Search by name...', border: OutlineInputBorder()),
                onSubmitted: (v) => _doSearch(v),
              ),
            ),
            const SizedBox(width: 8),
            ElevatedButton(onPressed: () => _doSearch(_ctrl.text), child: const Text('Search')),
          ]),
        ),
        Expanded(
          child: searching
              ? const LoadingWidget(message: 'Searching...')
              : results.isEmpty
              ? const Center(child: Text('No results'))
              : ListView.builder(
            itemCount: results.length,
            itemBuilder: (context, i) {
              final m = results[i];
              return MealCard(
                meal: m,
                onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => DetailScreen(mealId: m.id))),
              );
            },
          ),
        ),
      ]),
    );
  }
}
