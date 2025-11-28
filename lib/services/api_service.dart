import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:lab_2_2025_2026/models/meal_model.dart';

import '../models/food_category_model.dart';

class ApiService {
  Future<List<FoodCategory>> loadCategoryList() async {
    List<FoodCategory> categoryList = [];

    final detailResponse = await http.get(
      Uri.parse('https://www.themealdb.com/api/json/v1/1/categories.php'),
    );

    if (detailResponse.statusCode == 200) {
      final detailData = jsonDecode(detailResponse.body);

      final foodCategoryData = detailData['categories'] as List<dynamic>?;

      categoryList = foodCategoryData != null
          ? foodCategoryData
                .map((foodCategory) => FoodCategory.fromJson(foodCategory))
                .toList()
          : <FoodCategory>[];
    }

    return categoryList;
  }

  Future<List<Meal>> loadMealsList(String foodCategory) async {
    List<Meal> mealsList = [];

    final detailResponse = await http.get(
      Uri.parse(
        'https://www.themealdb.com/api/json/v1/1/filter.php?c=${foodCategory}',
      ),
    );

    if (detailResponse.statusCode == 200) {
      final detailData = jsonDecode(detailResponse.body);

      final mealsData = detailData['meals'] as List<dynamic>?;

      mealsList = mealsData != null
          ? mealsData.map((meal) => Meal.fromJson(meal)).toList()
          : <Meal>[];
    }

    return mealsList;
  }

  Future<FoodCategory?> searchFoodCategoryByName(String name) async {
    try {
      final response = await http.get(
        Uri.parse('https://pokeapi.co/api/v2/pokemon/${name.toLowerCase()}'),
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        return FoodCategory.fromJson(data);
      }
      return null;
    } catch (e) {
      return null;
    }
  }
}
