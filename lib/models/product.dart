class Product {
  final int id;
  final String title;
  final String description;
  final double price;
  final String? imagePath;
  final int categoryId;
  final String categoryName;
  final double rating;
  final int ratingCount;
  final String? note;
  final DateTime createdAt;
  final DateTime updatedAt;

  Product({
    required this.id,
    required this.title,
    required this.description,
    required this.price,
    this.imagePath,
    required this.categoryId,
    required this.categoryName,
    required this.rating,
    required this.ratingCount,
    this.note,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'],
      title: json['title'],
      description: json['description'] ?? '',
      price: double.parse(json['price'].toString()),
      imagePath: json['image_path'],
      categoryId: json['category_id'],
      categoryName: json['category']['name'] ?? '',
      rating: double.parse(json['rating'].toString()),
      ratingCount: json['rating_count'] ?? 0,
      note: json['note'],
      createdAt: DateTime.parse(json['created_at']),
      updatedAt: DateTime.parse(json['updated_at']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'price': price,
      'image_path': imagePath,
      'category_id': categoryId,
      'category': {'name': categoryName},
      'rating': rating,
      'rating_count': ratingCount,
      'note': note,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
    };
  }

  String get formattedPrice => 'KSh ${price.toInt()}';
}
