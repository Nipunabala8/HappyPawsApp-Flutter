class Product {
  final String id;
  final String name;
  final String image;
  final double price;
  final double rating;
  final String categoryId;
  final bool isSale;
  int quantity;

  Product({
    required this.id,
    required this.name,
    required this.image,
    required this.price,
    required this.rating,
    required this.categoryId,
    this.isSale = false,
    this.quantity = 1,
  });

  Product copyWith({int? quantity}) {
    return Product(
      id: id,
      name: name,
      image: image,
      price: price,
      rating: rating,
      categoryId: categoryId,
      isSale: isSale,
      quantity: quantity ?? this.quantity,
    );
  }
}