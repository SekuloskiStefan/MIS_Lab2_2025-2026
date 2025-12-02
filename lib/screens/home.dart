import 'package:flutter/material.dart';
import 'package:lab_2_2025_2026/models/food_category_model.dart';
import 'package:lab_2_2025_2026/widgets/food_category_grid.dart';

import '../models/meal_details_model.dart';
import '../services/api_service.dart';
import 'meal_details.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  late final List<FoodCategory> _foodCategoryList;
  List<FoodCategory> _filteredCategories = [];
  bool _isLoading = true;
  bool _isSearching = false;
  String _searchQuery = '';
  final ApiService _apiService = ApiService();
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _loadFoodCategoryList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(widget.title),
            ElevatedButton(
              onPressed: () async {
                MealDetails? randomMeal = await _apiService.randomMealDetails();
                MealDetails mealDetails;
                if (randomMeal != null) {
                  mealDetails = randomMeal;
                } else {
                  mealDetails = MealDetails(
                    id: 0,
                    name: '',
                    category: '',
                    area: '',
                    instructions: '',
                    imgURL: '',
                    ingredients: [],
                  );
                }

                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => MealDetailsPage(mealDetails: mealDetails),
                  ),
                );
              },
              child: const Text('Random recipe'),
            ),
          ],
        ),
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
                      hintText: 'Search Food Category by name...',
                      prefixIcon: const Icon(Icons.search),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    onChanged: (value) {
                      setState(() {
                        _searchQuery = value;
                      });
                      _filterCategories(value);
                    },
                  ),
                ),
                Expanded(
                  child: _filteredCategories.isEmpty && _searchQuery.isNotEmpty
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
                                'No Food Category found',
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
                                        await _searchFoodCategoryByName(
                                          _searchQuery,
                                        );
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
                          child: FoodCategoryGrid(
                            foodCategory: _filteredCategories,
                          ),
                        ),
                ),
              ],
            ),
    );
  }

  void _loadFoodCategoryList() async {
    final foodCategoryList = await _apiService.loadCategoryList();

    setState(() {
      _foodCategoryList = foodCategoryList;
      _filteredCategories = foodCategoryList;
      _isLoading = false;
    });
  }

  void _filterCategories(String query) {
    setState(() {
      _searchQuery = query;
      if (query.isEmpty) {
        _filteredCategories = _foodCategoryList;
      } else {
        _filteredCategories = _foodCategoryList
            .where(
              (foodCategory) =>
                  foodCategory.name.toLowerCase().contains(query.toLowerCase()),
            )
            .toList();
      }
    });
  }

  Future<void> _searchFoodCategoryByName(String name) async {
    if (name.isEmpty) return;

    setState(() {
      _isSearching = true;
    });

    _filteredCategories = _foodCategoryList
        .where((category) => category.name.toLowerCase().contains(_searchQuery))
        .toList();

    setState(() {
      _isSearching = false;
      print(_filteredCategories.toString());
    });
  }
}
