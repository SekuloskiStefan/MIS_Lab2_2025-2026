import 'package:flutter/material.dart';
import 'package:lab_2_2025_2026/models/food_category_model.dart';
import 'package:lab_2_2025_2026/widgets/food_category_card.dart';

class FoodCategoryGrid extends StatefulWidget {
  final List<FoodCategory> foodCategory;

  const FoodCategoryGrid({super.key, required this.foodCategory});

  @override
  State<StatefulWidget> createState() => _FoodCategoryGridState();
}

class _FoodCategoryGridState extends State<FoodCategoryGrid> {
  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 4,
        crossAxisSpacing: 4,
        childAspectRatio: 200 / 244,
      ),
      itemCount: widget.foodCategory.length,
      physics: BouncingScrollPhysics(),
      itemBuilder: (context, index) {
        return FoodCategoryCard(foodCategory: widget.foodCategory[index]);
      },
    );
  }
}
