import 'package:flutter/material.dart';
import 'package:lab_2_2025_2026/models/food_category_model.dart';
import 'package:lab_2_2025_2026/screens/meals.dart';

class FoodCategoryCard extends StatelessWidget {
  final FoodCategory foodCategory;

  const FoodCategoryCard({super.key, required this.foodCategory});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => MealsPage(foodCategoryName: foodCategory.name),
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
              Expanded(child: Image.network(foodCategory.imgURL)),
              Divider(),
              Text(foodCategory.name, style: TextStyle(fontSize: 20)),
              Divider(),
              Text(
                foodCategory.description,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(fontSize: 15),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
