import 'package:flutter/material.dart';
import 'package:lab_2_2025_2026/models/meal_model.dart';

import '../services/api_service.dart';
import '../widgets/meal_grid.dart';

class MealsPage extends StatefulWidget {
  final String foodCategoryName;
  const MealsPage({super.key, required this.foodCategoryName});

  @override
  State<MealsPage> createState() => _MealsPageState();
}

class _MealsPageState extends State<MealsPage> {
  late final List<Meal> _mealsList;
  List<Meal> _filteredMeals = [];
  bool _isLoading = true;
  bool _isSearching = false;
  String _searchQuery = '';
  final ApiService _apiService = ApiService();
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _loadMealsList(widget.foodCategoryName);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.foodCategoryName),
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: TextField(
                    controller: _searchController,
                    decoration: InputDecoration(
                      hintText: 'Search Meals by name...',
                      prefixIcon: const Icon(Icons.search),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    onChanged: (value) {
                      setState(() {
                        _searchQuery = value;
                      });
                      _filterMeals(value);
                    },
                  ),
                ),
                Expanded(
                  child: _filteredMeals.isEmpty && _searchQuery.isNotEmpty
                      ? Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Icon(
                                Icons.search_off,
                                size: 64,
                                color: Colors.grey,
                              ),
                              const SizedBox(height: 16),
                              const Text(
                                'No Meal found',
                                style: TextStyle(
                                  fontSize: 18,
                                  color: Colors.grey,
                                ),
                              ),
                              const SizedBox(height: 8),
                              TextButton(
                                onPressed: _isSearching
                                    ? null
                                    : () async {
                                        await _searchMealsByName(_searchQuery);
                                      },
                                child: _isSearching
                                    ? const SizedBox(
                                        width: 20,
                                        height: 20,
                                        child: CircularProgressIndicator(
                                          strokeWidth: 2,
                                        ),
                                      )
                                    : const Text('Search in API'),
                              ),
                            ],
                          ),
                        )
                      : Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 12),
                          child: MealGrid(meals: _filteredMeals),
                        ),
                ),
              ],
            ),
    );
  }

  void _loadMealsList(String foodCategory) async {
    final mealsList = await _apiService.loadMealsList(foodCategory);

    setState(() {
      _mealsList = mealsList;
      _filteredMeals = mealsList;
      _isLoading = false;
    });
  }

  void _filterMeals(String query) {
    setState(() {
      _searchQuery = query;
      if (query.isEmpty) {
        _filteredMeals = _mealsList;
      } else {
        _filteredMeals = _mealsList
            .where(
              (meal) => meal.name.toLowerCase().contains(query.toLowerCase()),
            )
            .toList();
      }
    });
  }

  Future<void> _searchMealsByName(String name) async {
    if (name.isEmpty) return;

    setState(() {
      _isSearching = true;
    });

    final searchedMeals = await _apiService.searchMealByName(name);

    // _filteredMeals = _mealsList
    //     .where((meal) => meal.name.toLowerCase().contains(_searchQuery))
    //     .toList();

    setState(() {
      _isSearching = false;
      if (searchedMeals.isNotEmpty) {
        _filteredMeals = searchedMeals;
      } else {
        _filteredMeals = [];
      }
      print(_filteredMeals.toString());
    });
  }
}
