class CategoryList {
  final int id;
  final String name;
  final String slug;
  final String image;
  final DateTime creationAt;
  final DateTime updatedAt;

  CategoryList({
    required this.id,
    required this.name,
    required this.slug,
    required this.image,
    required this.creationAt,
    required this.updatedAt,
  });

  factory CategoryList.fromJson(Map<String, dynamic> json) => CategoryList(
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
  