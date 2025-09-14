class Product {
  String name;
  double price;

  Product({required this.name, required this.price});

  Map<String, dynamic> toMap() => {'name': name, 'price': price};

  factory Product.fromMap(Map<String, dynamic> map) {
    return Product(name: map['name'], price: map['price']);
  }
}
