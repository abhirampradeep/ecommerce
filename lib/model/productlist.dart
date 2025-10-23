class Category {
  final int id;
  final String name;
  final String slug;
  final String image;
  final DateTime creationAt;
  final DateTime updatedAt;

  Category({
    required this.id,
    required this.name,
    required this.slug,
    required this.image,
    required this.creationAt,
    required this.updatedAt,
  });

  factory Category.fromJson(Map<String, dynamic> json) => Category(
    id: json['id'],
    name: json['name'],
    slug: json['slug'],
    image: json['image'],
    creationAt: DateTime.parse(json['creationAt']),
    updatedAt: DateTime.parse(json['updatedAt']),
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'slug': slug,
    'image': image,
    'creationAt': creationAt.toIso8601String(),
    'updatedAt': updatedAt.toIso8601String(),
  };
}

class ProductList {
  final int id;
  final String title;
  final String slug;
  final double price;
  final String description;
  final Category category;
  final List<String> images;
  final DateTime creationAt;
  final DateTime updatedAt;

  ProductList({
    required this.id,
    required this.title,
    required this.slug,
    required this.price,
    required this.description,
    required this.category,
    required this.images,
    required this.creationAt,
    required this.updatedAt,
  });

  factory ProductList.fromJson(Map<String, dynamic> json) => ProductList(
    id: json['id'],
    title: json['title'],
    slug: json['slug'],
    price: (json['price'] as num).toDouble(),
    description: json['description'],
    category: Category.fromJson(json['category']),
    images: List<String>.from(json['images']),
    creationAt: DateTime.parse(json['creationAt']),
    updatedAt: DateTime.parse(json['updatedAt']),
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'title': title,
    'slug': slug,
    'price': price,
    'description': description,
    'category': category.toJson(),
    'images': images,
    'creationAt': creationAt.toIso8601String(),
    'updatedAt': updatedAt.toIso8601String(),
  };
}
