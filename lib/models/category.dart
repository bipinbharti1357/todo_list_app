class Category {
  String name;
  String image;

  Category({required this.name, required this.image});

  Map<String, dynamic> toJson() => {
    'name': name,
    'image': image,
  };

  factory Category.fromJson(Map<String, dynamic> json) {
    return Category(
      name: json['name'],
      image: json['image'],
    );
  }
}
