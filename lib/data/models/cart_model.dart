import 'product_model.dart';

/// Cart model representing a user's shopping cart
class CartModel {
  final int id;
  final int userId;
  final List<CartItem> products;
  final DateTime? date;

  CartModel({
    required this.id,
    required this.userId,
    required this.products,
    this.date,
  });

  factory CartModel.fromJson(Map<String, dynamic> json) {
    return CartModel(
      id: json['id'] as int,
      userId: json['userId'] as int,
      products: (json['products'] as List<dynamic>)
          .map((item) => CartItem.fromJson(item as Map<String, dynamic>))
          .toList(),
      date: json['date'] != null
          ? DateTime.parse(json['date'] as String)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'userId': userId,
      'products': products.map((item) => item.toJson()).toList(),
      if (date != null) 'date': date!.toIso8601String(),
    };
  }

  /// Calculate total price of all items in cart
  double get totalPrice {
    return products.fold(0.0, (sum, item) => sum + item.totalPrice);
  }

  /// Get total number of items in cart
  int get totalItems {
    return products.fold(0, (sum, item) => sum + item.quantity);
  }

  CartModel copyWith({
    int? id,
    int? userId,
    List<CartItem>? products,
    DateTime? date,
  }) {
    return CartModel(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      products: products ?? this.products,
      date: date ?? this.date,
    );
  }
}

/// Individual item in a cart
class CartItem {
  final int productId;
  final int quantity;

  // Optional: Store full product details for display
  ProductModel? product;

  CartItem({required this.productId, required this.quantity, this.product});

  factory CartItem.fromJson(Map<String, dynamic> json) {
    return CartItem(
      productId: json['productId'] as int,
      quantity: json['quantity'] as int,
    );
  }

  Map<String, dynamic> toJson() {
    return {'productId': productId, 'quantity': quantity};
  }

  /// Calculate total price for this item
  double get totalPrice {
    return product != null ? product!.price * quantity : 0.0;
  }

  CartItem copyWith({int? productId, int? quantity, ProductModel? product}) {
    return CartItem(
      productId: productId ?? this.productId,
      quantity: quantity ?? this.quantity,
      product: product ?? this.product,
    );
  }
}
