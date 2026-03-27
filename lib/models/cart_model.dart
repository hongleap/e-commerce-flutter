import 'product_model.dart';

// Cart Item Model - Represents an item in the cart
class CartItem {
  final String productId;
  final String name;
  final double price;
  final int quantity;
  final String? image;

  CartItem({
    required this.productId,
    required this.name,
    required this.price,
    required this.quantity,
    this.image,
  });

  static String? _extractImage(Map<String, dynamic> json) {
    final directImage = json['image']?.toString();
    if (directImage != null && directImage.isNotEmpty) {
      return directImage;
    }

    final images = json['images'];
    if (images is List && images.isNotEmpty) {
      final dynamic primaryImage = images.firstWhere(
        (img) => img is Map && img['isPrimary'] == true,
        orElse: () => images.first,
      );

      if (primaryImage is Map) {
        final imageUrl = primaryImage['url']?.toString();
        if (imageUrl != null && imageUrl.isNotEmpty) {
          return imageUrl;
        }
      }
    }

    final product = json['productId'];
    if (product is Map<String, dynamic>) {
      final productImage = _extractImage(product);
      if (productImage != null && productImage.isNotEmpty) {
        return productImage;
      }
    }

    return null;
  }

  // Create CartItem from JSON
  factory CartItem.fromJson(Map<String, dynamic> json) {
    return CartItem(
      productId: json['productId'] is Map<String, dynamic>
          ? (json['productId']['_id']?.toString() ?? json['productId']['id']?.toString() ?? '')
          : (json['productId']?.toString() ?? json['_id']?.toString() ?? ''),
      name: json['name'] ?? (json['productId'] is Map<String, dynamic> ? json['productId']['name'] ?? '' : ''),
      price: (json['price'] ??
              (json['productId'] is Map<String, dynamic> ? json['productId']['price'] : 0) ??
              0)
          .toDouble(),
      quantity: json['quantity'] ?? 1,
      image: _extractImage(json),
    );
  }

  // Convert CartItem to JSON
  Map<String, dynamic> toJson() {
    return {
      'productId': productId,
      'name': name,
      'price': price,
      'quantity': quantity,
      'image': image,
    };
  }

  // Calculate subtotal for this item
  double get subtotal => price * quantity;

  // Create a copy with updated fields
  CartItem copyWith({
    String? productId,
    String? name,
    double? price,
    int? quantity,
    String? image,
  }) {
    return CartItem(
      productId: productId ?? this.productId,
      name: name ?? this.name,
      price: price ?? this.price,
      quantity: quantity ?? this.quantity,
      image: image ?? this.image,
    );
  }
  
  // Convert to Product for UI display
  Product toProduct() {
    return Product(
      id: productId,
      name: name,
      description: '',
      price: price,
      imageUrl: image,
      categoryId: '',
    );
  }
}

// Cart Model - Represents the user's shopping cart
class Cart {
  final List<CartItem> items;
  final double? totalPrice;
  final int? totalQuantity;
  final double? finalPrice;

  Cart({
    required this.items,
    this.totalPrice,
    this.totalQuantity,
    this.finalPrice,
  });

  // Create Cart from JSON
  factory Cart.fromJson(Map<String, dynamic> json) {
    final itemsList = json['items'] as List? ?? [];
    return Cart(
      items: itemsList.map((item) => CartItem.fromJson(item)).toList(),
      totalPrice: (json['totalPrice'] ?? 0).toDouble(),
      totalQuantity: json['totalQuantity'] ?? 0,
      finalPrice: (json['finalPrice'] ?? json['totalPrice'] ?? 0).toDouble(),
    );
  }

  // Convert Cart to JSON
  Map<String, dynamic> toJson() {
    return {
      'items': items.map((item) => item.toJson()).toList(),
      'totalPrice': totalPrice,
      'totalQuantity': totalQuantity,
      'finalPrice': finalPrice,
    };
  }

  // Calculate total price of all items
  double get total {
    return finalPrice ?? items.fold(0, (sum, item) => sum + item.subtotal);
  }

  // Get total number of items
  int get totalItems {
    return totalQuantity ?? items.fold(0, (sum, item) => sum + item.quantity);
  }

  // Check if cart is empty
  bool get isEmpty => items.isEmpty;

  // Create empty cart
  factory Cart.empty() {
    return Cart(
      items: [],
      totalPrice: 0,
      totalQuantity: 0,
      finalPrice: 0,
    );
  }
}
