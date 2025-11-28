class FoodCategory {
  int id;
  String name;
  String imgURL;
  String description;

  FoodCategory({
    required this.id,
    required this.name,
    required this.imgURL,
    required this.description,
  });

  FoodCategory.fromJson(Map<String, dynamic> data)
    : id = int.parse(data['idCategory']),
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
