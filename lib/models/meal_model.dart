class Meal {
  int id;
  String name;
  String imgURL;

  Meal({required this.id, required this.name, required this.imgURL});

  Meal.fromJson(Map<String, dynamic> data)
    : id = int.parse(data['idMeal']),
      name = data['strMeal'],
      imgURL = data['strMealThumb'];

  Map<String, dynamic> toJson() => {
    'idMeal': id,
    'strMeal': name,
    'strMealThumb': imgURL,
  };
}
