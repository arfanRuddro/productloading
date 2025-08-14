class Product {
  final String id;
  final String name;
  final String price;
  final String desc;
  final String imageUrl;

  Product({
    required this.id,
    required this.name,
    required this.price,
    required this.desc,
    required this.imageUrl,
  });

  factory Product.fromjson(Map<String, dynamic> data) {
    return Product(
      id: data["id"],
      name: data["name"],
      price: data["price"],
      desc: data["desc"],
      imageUrl: data["imageUrl"],
    );
  }
}