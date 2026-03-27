import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../core/constants/api_constants.dart';
import '../models/cart_model.dart';
import '../models/product_model.dart';
import '../services/api_service.dart';

// Cart State
class CartState {
  final bool isLoading;
  final Cart cart;
  final String? error;

  CartState({
    this.isLoading = false,
    Cart? cart,
    this.error,
  }) : cart = cart ?? Cart.empty();

  CartState copyWith({
    bool? isLoading,
    Cart? cart,
    String? error,
  }) {
    return CartState(
      isLoading: isLoading ?? this.isLoading,
      cart: cart ?? this.cart,
      error: error ?? this.error,
    );
  }
}

// Cart Notifier - Manages shopping cart
class CartNotifier extends StateNotifier<CartState> {
  final ApiService _apiService = ApiService();

  CartNotifier() : super(CartState()) {
    loadCart();
  }

  // Load cart from API
  Future<void> loadCart() async {
    state = state.copyWith(isLoading: true, error: null);
    
    try {
      final response = await _apiService.get(ApiConstants.cart);
      
      // Backend response format: { success: true, data: { items: [...], ... } }
      final responseData = response.data;
      
      if (responseData is Map && responseData['success'] == true) {
        final cartData = responseData['data'];
        final cart = Cart.fromJson(cartData);
        
        state = state.copyWith(
          isLoading: false,
          cart: cart,
        );
      } else {
        state = state.copyWith(
          isLoading: false,
          cart: Cart.empty(),
        );
      }
    } catch (e) {
      // If error (like not logged in), start with empty cart
      state = state.copyWith(
        isLoading: false,
        cart: Cart.empty(),
        error: e.toString(),
      );
    }
  }

  // Add product to cart
  Future<bool> addToCart(Product product, {int quantity = 1}) async {
    state = state.copyWith(isLoading: true, error: null);
    
    try {
      await _apiService.post(
        ApiConstants.addToCart,
        data: {
          'productId': product.id,
          'quantity': quantity,
        },
      );
      
      // Reload cart to get updated data
      await loadCart();
      return true;
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: e.toString(),
      );
      return false;
    }
  }

  // Update item quantity in cart
  Future<bool> updateQuantity(String productId, int quantity) async {
    if (quantity <= 0) {
      return await removeFromCart(productId);
    }
    
    state = state.copyWith(isLoading: true, error: null);
    
    try {
      await _apiService.put(
        ApiConstants.updateCart,
        data: {
          'productId': productId,
          'quantity': quantity,
        },
      );
      
      await loadCart();
      return true;
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: e.toString(),
      );
      return false;
    }
  }

  // Remove item from cart
  Future<bool> removeFromCart(String productId) async {
    state = state.copyWith(isLoading: true, error: null);
    
    try {
      await _apiService.delete(ApiConstants.removeFromCart(productId));
      
      await loadCart();
      return true;
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: e.toString(),
      );
      return false;
    }
  }

  // Clear cart (after checkout)
  Future<void> clearCart() async {
    state = state.copyWith(cart: Cart.empty());
  }

  // Refresh cart
  Future<void> refreshCart() async {
    await loadCart();
  }
}

// Cart Provider
final cartProvider = StateNotifierProvider<CartNotifier, CartState>((ref) {
  return CartNotifier();
});
