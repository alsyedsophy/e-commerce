class Categories {
  final List<String> categories;

  Categories({required this.categories});

  factory Categories.fromJson(List<dynamic> json) {
    return Categories(categories: List<String>.from(json));
  }

  Map<String, dynamic> toMap() {
    return {'categories': categories};
  }
}
