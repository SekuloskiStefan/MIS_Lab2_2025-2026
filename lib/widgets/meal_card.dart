import 'package:flutter/material.dart';
import 'package:lab_2_2025_2026/models/meal_details_model.dart';

import '../models/meal_model.dart';
import '../screens/meal_details.dart';
import '../services/api_service.dart';

class MealCard extends StatelessWidget {
  final Meal meal;
  final ApiService _apiService = ApiService();

  MealCard({super.key, required this.meal});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () async {
        MealDetails? clickedMeal = await _apiService.loadMealDetails(meal.id);
        MealDetails mealDetails;
        if (clickedMeal != null) {
          mealDetails = clickedMeal;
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
      child: Card(
        shape: RoundedRectangleBorder(
          side: BorderSide(color: Colors.red.shade300, width: 3),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Padding(
          padding: EdgeInsets.all(10),
          child: Column(
            children: [
              Expanded(child: Image.network(meal.imgURL)),
              Divider(),
              Text(
                meal.name,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(fontSize: 18),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
