class MealDetails {
  int id;
  String name;
  String category;
  String area;
  String instructions;
  String imgURL;
  String? youtubeURL;
  List<Ingredient> ingredients;

  MealDetails({
    required this.id,
    required this.name,
    required this.category,
    required this.area,
    required this.instructions,
    required this.imgURL,
    this.youtubeURL,
    required this.ingredients,
  });

  factory MealDetails.fromJson(Map<String, dynamic> data) {
    List<Ingredient> ingredients = [];

    for (int i = 1; i <= 20; i++) {
      final ingredient = data['strIngredient$i'];
      final measure = data['strMeasure$i'];

      if (ingredient != null && ingredient.toString().isNotEmpty) {
        ingredients.add(
          Ingredient(
            name: ingredient.toString().trim(),
            measure: measure?.toString().trim() ?? '',
          ),
        );
      }
    }

    return MealDetails(
      id: int.parse(data['idMeal']),
      name: data['strMeal'] ?? '',
      category: data['strCategory'] ?? '',
      area: data['strArea'] ?? '',
      instructions: data['strInstructions'] ?? '',
      imgURL: data['strMealThumb'] ?? '',
      youtubeURL: data['strYoutube'],
      ingredients: ingredients,
    );
  }

  Map<String, dynamic> toJson() => {
    'idMeal': id,
    'strMeal': name,
    'strCategory': category,
    'strArea': area,
    'strInstructions': instructions,
    'strMealThumb': imgURL,
    'strYoutube': youtubeURL ?? '',
    for (int i = 0; i < ingredients.length; i++)
      'strIngredient${i + 1}': ingredients[i].name,
    for (int i = 0; i < ingredients.length; i++)
      'strMeasure${i + 1}': ingredients[i].measure,
  };
}

class Ingredient {
  String name;
  String measure;

  Ingredient({required this.name, required this.measure});
}
