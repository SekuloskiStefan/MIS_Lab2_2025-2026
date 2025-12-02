import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:lab_2_2025_2026/models/meal_details_model.dart';
import 'package:lab_2_2025_2026/models/meal_model.dart';

import '../models/food_category_model.dart';

class ApiService {
  Future<List<FoodCategory>> loadCategoryList() async {
    List<FoodCategory> categoryList = [];

    final categoryResponse = await http.get(
      Uri.parse('https://www.themealdb.com/api/json/v1/1/categories.php'),
    );

    if (categoryResponse.statusCode == 200) {
      final categoryData = jsonDecode(categoryResponse.body);

      final foodCategoryData = categoryData['categories'] as List<dynamic>?;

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

    final mealsResponse = await http.get(
      Uri.parse(
        'https://www.themealdb.com/api/json/v1/1/filter.php?c=${foodCategory}',
      ),
    );

    if (mealsResponse.statusCode == 200) {
      final loadMealsData = jsonDecode(mealsResponse.body);

      final mealsData = loadMealsData['meals'] as List<dynamic>?;

      mealsList = mealsData != null
          ? mealsData.map((meal) => Meal.fromJson(meal)).toList()
          : <Meal>[];
    }

    return mealsList;
  }

  Future<List<Meal>> searchMealByName(String name) async {
    List<Meal> searchedMealsList = [];

    try {
      final searchResponse = await http.get(
        Uri.parse(
          'https://www.themealdb.com/api/json/v1/1/search.php?s=${name.toLowerCase()}',
        ),
      );

      if (searchResponse.statusCode == 200) {
        final searchData = json.decode(searchResponse.body);

        final searchedMealsData = searchData['meals'] as List<dynamic>?;

        searchedMealsList = searchedMealsData != null
            ? searchedMealsData.map((meal) => Meal.fromJson(meal)).toList()
            : <Meal>[];

        return searchedMealsList;
      }
      return searchedMealsList;
    } catch (e) {
      return searchedMealsList;
    }
  }

  Future<MealDetails?> loadMealDetails(int mealID) async {
    List<MealDetails> mealDetailsList = [];

    final mealDetailsResponse = await http.get(
      Uri.parse(
        'https://www.themealdb.com/api/json/v1/1/lookup.php?i=${mealID}',
      ),
    );

    if (mealDetailsResponse.statusCode == 200) {
      final mealDetailsData = jsonDecode(mealDetailsResponse.body);

      final mealDetailsListData = mealDetailsData['meals'] as List<dynamic>?;
      mealDetailsList = mealDetailsListData != null
          ? mealDetailsListData
                .map((mealDetails) => MealDetails.fromJson(mealDetails))
                .toList()
          : <MealDetails>[];
      return mealDetailsList[0];
    }

    return null;
  }

  Future<MealDetails?> randomMealDetails() async {
    List<MealDetails> randomMealDetailsList = [];

    final randomMealDetailsResponse = await http.get(
      Uri.parse('https://www.themealdb.com/api/json/v1/1/random.php'),
    );

    if (randomMealDetailsResponse.statusCode == 200) {
      final randomMealDetailsData = jsonDecode(randomMealDetailsResponse.body);

      final randomMealDetailsListData =
          randomMealDetailsData['meals'] as List<dynamic>?;
      randomMealDetailsList = randomMealDetailsListData != null
          ? randomMealDetailsListData
                .map((mealDetails) => MealDetails.fromJson(mealDetails))
                .toList()
          : <MealDetails>[];
      return randomMealDetailsList[0];
    }

    return null;
  }
}
