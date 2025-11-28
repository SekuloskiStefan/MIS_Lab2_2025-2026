class Meal {
  int id;
  String name;
  String imgURL;
  String description;

  Meal({
    required this.id,
    required this.name,
    required this.imgURL,
    required this.description,
  });

  Meal.fromJson(Map<String, dynamic> data)
    : id = data['idCategory'],
      name = data['strCategory'],
      imgURL = data['strCategoryThumb'],
      description = data['strCategoryDescription'];

  Map<String, dynamic> toJson() => {
    'idCategory': id,
    'strCategory': name,
    'strCategoryThumb': imgURL,
    'strCategoryDescription': description,
  };
}
