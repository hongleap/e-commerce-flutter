import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../core/constants/api_constants.dart';
import '../models/order_model.dart';
import '../services/api_service.dart';

// Orders State
class OrdersState {
  final bool isLoading;
  final List<Order> orders;
  final String? error;

  OrdersState({
    this.isLoading = false,
    this.orders = const [],
    this.error,
  });

  OrdersState copyWith({
    bool? isLoading,
    List<Order>? orders,
    String? error,
  }) {
    return OrdersState(
      isLoading: isLoading ?? this.isLoading,
      orders: orders ?? this.orders,
      error: error ?? this.error,
    );
  }
}

// Orders Notifier - Manages orders
class OrdersNotifier extends StateNotifier<OrdersState> {
  final ApiService _apiService = ApiService();

  OrdersNotifier() : super(OrdersState()) {
    loadOrders();
  }

  // Load all orders from API
  Future<void> loadOrders() async {
    state = state.copyWith(isLoading: true, error: null);
    
    try {
      final response = await _apiService.get(ApiConstants.myOrders);
      
      // Backend response format: { success: true, data: [...orders...] }
      final responseData = response.data;
      List ordersData;
      
      if (responseData is Map && responseData['success'] == true) {
        ordersData = responseData['data'] as List? ?? [];
      } else if (responseData is List) {
        ordersData = responseData;
      } else {
        ordersData = [];
      }
      
      final orders = ordersData
          .map((json) => Order.fromJson(json))
          .toList();
      
      // Sort by date (newest first)
      orders.sort((a, b) => b.createdAt.compareTo(a.createdAt));
      
      state = state.copyWith(
        isLoading: false,
        orders: orders,
      );
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: e.toString(),
      );
    }
  }

  // Create new order (checkout)
  Future<Map<String, dynamic>> createOrder({
    required Map<String, dynamic> shippingAddress,
    String? paymentMethod,
  }) async {
    state = state.copyWith(isLoading: true, error: null);
    
    try {
      final response = await _apiService.post(
        ApiConstants.orders,
        data: {
          'shippingAddress': shippingAddress,
          'paymentMethod': paymentMethod ?? 'cash_on_delivery',
        },
      );
      
      // Backend response format: { success: true, data: {...order...} }
      final responseData = response.data;
      Order order;
      
      if (responseData is Map && responseData['success'] == true) {
        order = Order.fromJson(responseData['data']);
      } else {
        order = Order.fromJson(responseData);
      }
      
      // Add to orders list
      state = state.copyWith(
        isLoading: false,
        orders: [order, ...state.orders],
      );
      
      return {
        'success': true,
        'order': order,
        'message': 'Order placed successfully',
      };
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: e.toString(),
      );
      
      return {
        'success': false,
        'message': e.toString(),
      };
    }
  }

  // Get order by ID
  Order? getOrderById(String id) {
    try {
      return state.orders.firstWhere((o) => o.id == id);
    } catch (e) {
      return null;
    }
  }

  // Refresh orders
  Future<void> refreshOrders() async {
    await loadOrders();
  }
}

// Orders Provider
final ordersProvider = StateNotifierProvider<OrdersNotifier, OrdersState>((ref) {
  return OrdersNotifier();
});
