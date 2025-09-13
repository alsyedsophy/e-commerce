class CartModel {
  final int id;
  final int userId;
  final DateTime date;
  final List<OrderProduct> products;
  int? v;

  CartModel({
    required this.id,
    required this.userId,
    required this.date,
    required this.products,
    this.v,
  });

  factory CartModel.fromJson(Map<String, dynamic> json) {
    return CartModel(
      id: json['id'],
      userId: json['userId'],
      date: DateTime.parse(json['date']),
      products: List<OrderProduct>.from(
        json['products'].map((product) => OrderProduct.fromJson(product)),
      ),
      v: json['__v'] ?? 0,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'userId': userId,
      'date': date.toIso8601String(),
      'products': products.map((product) => product.toMap()).toList(),
      '__v': v ?? 0,
    };
  }
}

class OrderProduct {
  final int productId;
  final int quantity;

  OrderProduct({required this.productId, required this.quantity});

  factory OrderProduct.fromJson(Map<String, dynamic> json) {
    return OrderProduct(
      productId: json['productId'],
      quantity: json['quantity'],
    );
  }

  Map<String, dynamic> toMap() {
    return {'productId': productId, 'quantity': quantity};
  }
}
