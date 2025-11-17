class Category {
  final int id;
  final String name;
  final String? imageUrl;
  final int productsCount;

  Category({
    required this.id,
    required this.name,
    this.imageUrl,
    this.productsCount = 0,
  });

  factory Category.fromJson(Map<String, dynamic> json) {
    return Category(
      id: json['id'] as int,
      name: json['name'] as String,
      imageUrl: json['image_url'] as String?,
      productsCount: json['products_count'] ?? 0,
    );
  }
}