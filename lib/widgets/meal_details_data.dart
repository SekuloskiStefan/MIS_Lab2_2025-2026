import 'package:flutter/material.dart';

import '../models/meal_details_model.dart';

class MealDetailsData extends StatelessWidget {
  final MealDetails mealDetails;

  const MealDetailsData({super.key, required this.mealDetails});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 450,
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Information',
            style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          _infoRow('Number', '#${mealDetails.id.toString().padLeft(3, '0')}'),
          _infoRow('Name', mealDetails.name),
          _infoRow('Type', mealDetails.instructions),
        ],
      ),
    );
  }

  Widget _infoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(color: Colors.grey, fontSize: 18)),
          Text(
            value,
            softWrap: true,
            maxLines: null,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
          ),
        ],
      ),
    );
  }
}
