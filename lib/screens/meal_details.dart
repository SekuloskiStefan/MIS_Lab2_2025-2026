import 'package:flutter/material.dart';

import '../models/meal_details_model.dart';
import '../widgets/meal_details_image.dart';
import '../widgets/meal_details_title.dart';
import '../widgets/meal_details_data.dart';

class MealDetailsPage extends StatelessWidget {
  const MealDetailsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final mealDetails =
        ModalRoute.of(context)!.settings.arguments as MealDetails;

    return Scaffold(
      backgroundColor: Colors.red.shade50,
      body: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 50.0, left: 16.0),
              child: Align(
                alignment: Alignment.topLeft,
                child: IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(Icons.arrow_back, color: Colors.black),
                ),
              ),
            ),
            const SizedBox(height: 20),
            MealDetailsImage(image: mealDetails.imgURL),
            const SizedBox(height: 20),
            MealDetailsTitle(id: mealDetails.id, name: mealDetails.name),
            const SizedBox(height: 30),
            MealDetailsData(mealDetails: mealDetails),
          ],
        ),
      ),
    );
  }
}
