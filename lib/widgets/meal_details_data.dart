import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../models/meal_details_model.dart';

class MealDetailsData extends StatelessWidget {
  final MealDetails mealDetails;

  const MealDetailsData({super.key, required this.mealDetails});

  @override
  Widget build(BuildContext context) {
    String ingredients = "";
    for (int i = 0; i < mealDetails.ingredients.length; i++) {
      ingredients +=
          "* ${mealDetails.ingredients[i].name} => ${mealDetails.ingredients[i].measure}\n";
    }

    final Uri youtubeUrl = Uri.parse(mealDetails.youtubeURL!);

    Future<void> openYoutube() async {
      if (!await launchUrl(youtubeUrl, mode: LaunchMode.externalApplication)) {
        throw Exception('Could not launch $youtubeUrl');
      }
    }

    return Container(
      // height: 450,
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
          // _infoRow('Number', '#${mealDetails.id.toString().padLeft(3, '0')}'),
          _infoRow('Name', mealDetails.name),
          _infoRow('Instructions', mealDetails.instructions),
          _infoRow('Ingredients', ingredients),
          (mealDetails.youtubeURL != null && mealDetails.youtubeURL!.isNotEmpty)
              ? ElevatedButton(
                  onPressed: openYoutube,
                  child: const Text('YouTube Video'),
                )
              : SizedBox(),
          SizedBox(height: 10),
        ],
      ),
    );
  }

  Widget _infoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            textAlign: TextAlign.left,
            style: const TextStyle(color: Colors.grey, fontSize: 22),
          ),
          SizedBox(height: 5),
          Text(
            value,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
          ),
        ],
      ),
    );
  }
}
