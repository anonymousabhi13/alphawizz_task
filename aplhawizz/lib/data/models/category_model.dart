class CategoryModel {
  final int id;
  final String name;
  final String slug;
  final String? image;
  final String? description;
  final String status;

  CategoryModel({
    required this.id,
    required this.name,
    required this.slug,
    this.image,
    this.description,
    required this.status,
  });

  factory CategoryModel.fromJson(Map<String, dynamic> json) {
    return CategoryModel(
      id: json['id'],
      name: json['name'],
      slug: json['slug'],
      image: json['image'],
      description: json['description'],
      status: json['status'] ?? 'ACTIVE',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'slug': slug,
      'image': image,
      'description': description,
      'status': status,
    };
  }
}
