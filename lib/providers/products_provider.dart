import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../core/constants/api_constants.dart';
import '../models/product_model.dart';
import '../models/category_model.dart';
import '../services/api_service.dart';

// Products State
class ProductsState {
  final bool isLoading;
  final List<Product> products;
  final List<Product> filteredProducts;
  final List<Category> categories;
  final String? selectedCategoryId;
  final String searchQuery;
  final String? error;

  ProductsState({
    this.isLoading = false,
    this.products = const [],
    this.filteredProducts = const [],
    this.categories = const [],
    this.selectedCategoryId,
    this.searchQuery = '',
    this.error,
  });

  ProductsState copyWith({
    bool? isLoading,
    List<Product>? products,
    List<Product>? filteredProducts,
    List<Category>? categories,
    String? selectedCategoryId,
    String? searchQuery,
    String? error,
  }) {
    return ProductsState(
      isLoading: isLoading ?? this.isLoading,
      products: products ?? this.products,
      filteredProducts: filteredProducts ?? this.filteredProducts,
      categories: categories ?? this.categories,
      selectedCategoryId: selectedCategoryId ?? this.selectedCategoryId,
      searchQuery: searchQuery ?? this.searchQuery,
      error: error ?? this.error,
    );
  }
}

// Products Notifier - Manages products and categories
class ProductsNotifier extends StateNotifier<ProductsState> {
  final ApiService _apiService = ApiService();

  ProductsNotifier() : super(ProductsState()) {
    loadProducts();
    loadCategories();
  }

  // Load all products from API
  Future<void> loadProducts() async {
    state = state.copyWith(isLoading: true, error: null);
    
    try {
      final response = await _apiService.get(ApiConstants.products);
      
      // Backend response format: { success: true, data: [...products...] }
      final responseData = response.data;
      List productsData = [];
      
      if (responseData is Map) {
        // Response is wrapped in success object
        if (responseData['success'] == true) {
          final data = responseData['data'];
          if (data is List) {
            productsData = data;
          } else if (data is Map && data['products'] is List) {
            // In case data is wrapped again: { data: { products: [...] } }
            productsData = data['products'];
          } else {
            print('❌ Unexpected data format: ${data.runtimeType}');
            print('Data content: $data');
          }
        }
      } else if (responseData is List) {
        // Response is direct array
        productsData = responseData;
      } else {
        print('❌ Unexpected response format: ${responseData.runtimeType}');
      }
      
      final products = productsData
          .map((json) => Product.fromJson(json))
          .toList();
      
      state = state.copyWith(
        isLoading: false,
        products: products,
        filteredProducts: products,
      );
      
      // Apply existing filters
      _applyFilters();
    } catch (e, stackTrace) {
      print('❌ Error loading products: $e');
      print('Stack trace: $stackTrace');
      state = state.copyWith(
        isLoading: false,
        error: e.toString(),
      );
    }
  }

  // Load categories from API
  Future<void> loadCategories() async {
    try {
      // Use root categories endpoint
      final response = await _apiService.get(ApiConstants.rootCategories);
      
      // Backend response format: { success: true, data: [...categories...] }
      final responseData = response.data;
      List categoriesData = [];
      
      if (responseData is Map) {
        if (responseData['success'] == true) {
          final data = responseData['data'];
          if (data is List) {
            categoriesData = data;
          } else {
            print('❌ Unexpected categories data format: ${data.runtimeType}');
          }
        }
      } else if (responseData is List) {
        categoriesData = responseData;
      } else {
        print('❌ Unexpected categories response format: ${responseData.runtimeType}');
      }
      
      final categories = categoriesData
          .map((json) => Category.fromJson(json))
          .toList();
      
      state = state.copyWith(categories: categories);
    } catch (e, stackTrace) {
      print('❌ Failed to load categories: $e');
      print('Stack trace: $stackTrace');
    }
  }

  // Search products by name
  void searchProducts(String query) {
    state = state.copyWith(searchQuery: query);
    _applyFilters();
  }

  // Filter by category
  void filterByCategory(String? categoryId) {
    state = state.copyWith(selectedCategoryId: categoryId);
    _applyFilters();
  }

  // Apply all filters (search + category)
  void _applyFilters() {
    var filtered = state.products;

    // Filter by category
    if (state.selectedCategoryId != null) {
      filtered = filtered
          .where((p) => p.categoryId == state.selectedCategoryId)
          .toList();
    }

    // Filter by search query
    if (state.searchQuery.isNotEmpty) {
      filtered = filtered
          .where((p) =>
              p.name.toLowerCase().contains(state.searchQuery.toLowerCase()) ||
              p.description.toLowerCase().contains(state.searchQuery.toLowerCase()))
          .toList();
    }

    state = state.copyWith(filteredProducts: filtered);
  }

  // Refresh products (pull-to-refresh)
  Future<void> refreshProducts() async {
    await loadProducts();
  }

  // Get product by ID
  Product? getProductById(String id) {
    try {
      return state.products.firstWhere((p) => p.id == id);
    } catch (e) {
      return null;
    }
  }
}

// Products Provider
final productsProvider = StateNotifierProvider<ProductsNotifier, ProductsState>((ref) {
  return ProductsNotifier();
});
