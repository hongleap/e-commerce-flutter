// Product Model - Represents a product item
class Product {
  final String id;
  final String name;
  final String description;
  final double price;
  final String? imageUrl;
  final String categoryId;
  final String? categoryName;
  final int stock;
  final DateTime? createdAt;

  Product({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    this.imageUrl,
    required this.categoryId,
    this.categoryName,
    this.stock = 0,
    this.createdAt,
  });

  // Create Product from JSON
  factory Product.fromJson(Map<String, dynamic> json) {
    // Handle category - can be ObjectId string or populated object
    String categoryId = '';
    String? categoryName;
    
    if (json['category'] != null) {
      if (json['category'] is Map) {
        // Category is populated as object
        final categoryMap = json['category'] as Map<String, dynamic>;
        categoryId = categoryMap['_id']?.toString() ?? categoryMap['id']?.toString() ?? '';
        categoryName = categoryMap['name'];
      } else {
        // Category is just an ID string
        categoryId = json['category'].toString();
      }
    }
    
    // Handle images array - get primary image or first image
    String? imageUrl;
    
    // Debug: Print raw JSON to see what we're receiving
    print('🔍 Raw JSON images: ${json['images']}');
    
    if (json['images'] != null && json['images'] is List) {
      final images = json['images'] as List;
      print('📦 Images array length: ${images.length}');
      
      if (images.isNotEmpty) {
        // Find primary image or use first one
        try {
          final primaryImage = images.firstWhere(
            (img) => img is Map && img['isPrimary'] == true,
            orElse: () => images.first,
          );
          
          print('🎯 Selected image: $primaryImage');
          
          // Handle both Map and String types
          String rawUrl = '';
          if (primaryImage is Map) {
            rawUrl = primaryImage['url']?.toString() ?? '';
          } else if (primaryImage is String) {
            rawUrl = primaryImage;
          }
          
          print('📎 Raw URL: $rawUrl');
          
          // Fix incomplete placeholder URLs
          if (rawUrl.isNotEmpty && !rawUrl.startsWith('http')) {
            // If URL doesn't start with http/https, assume it's a placeholder URL
            if (rawUrl.contains('placeholder') || rawUrl.contains('?text=')) {
              imageUrl = 'https://via.placeholder.com/$rawUrl';
            } else {
              // Otherwise, it might be a relative path - prepend base URL
              imageUrl = rawUrl.startsWith('/') ? rawUrl : '/$rawUrl';
            }
          } else {
            imageUrl = rawUrl.isNotEmpty ? rawUrl : null;
          }
          
          print('✅ Final Image URL: $imageUrl');
        } catch (e) {
          print('❌ Error extracting image: $e');
        }
      }
    } else if (json['imageUrl'] != null) {
      imageUrl = json['imageUrl'];
      print('📷 Using imageUrl field: $imageUrl');
    } else if (json['image'] != null) {
      imageUrl = json['image'];
      print('📷 Using image field: $imageUrl');
    }
    
    if (imageUrl == null || imageUrl.isEmpty) {
      print('⚠️ No image URL found for product: ${json['name']}');
    }
    
    return Product(
      id: json['id']?.toString() ?? json['_id']?.toString() ?? '',
      name: json['name'] ?? '',
      description: json['description'] ?? '',
      price: (json['price'] ?? 0).toDouble(),
      imageUrl: imageUrl,
      categoryId: categoryId,
      categoryName: categoryName ?? json['categoryName'],
      stock: json['stock'] ?? 0,
      createdAt: json['createdAt'] != null 
          ? DateTime.parse(json['createdAt']) 
          : null,
    );
  }

  // Convert Product to JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'price': price,
      'imageUrl': imageUrl,
      'categoryId': categoryId,
      'categoryName': categoryName,
      'stock': stock,
      'createdAt': createdAt?.toIso8601String(),
    };
  }

  // Check if product is in stock
  bool get isInStock => stock > 0;

  // Create a copy with updated fields
  Product copyWith({
    String? id,
    String? name,
    String? description,
    double? price,
    String? imageUrl,
    String? categoryId,
    String? categoryName,
    int? stock,
    DateTime? createdAt,
  }) {
    return Product(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      price: price ?? this.price,
      imageUrl: imageUrl ?? this.imageUrl,
      categoryId: categoryId ?? this.categoryId,
      categoryName: categoryName ?? this.categoryName,
      stock: stock ?? this.stock,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
