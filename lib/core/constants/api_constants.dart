// API Constants - Base URLs and endpoints
class ApiConstants {
  // Base URL - Update based on your setup
  // For Web: http://localhost:5000
  // For Android Emulator: http://10.0.2.2:5000
  // For iOS Simulator: http://localhost:5000
  // For Physical Device: http://YOUR_IP:5000
  static const String baseUrl = 'http://localhost:5000'; // Changed for Web
  
  // Auth Endpoints
  static const String login = '/api/auth/login';
  static const String register = '/api/auth/register';
  static const String logout = '/api/auth/logout';
  static const String profile = '/api/auth/me';
  static const String refreshToken = '/api/auth/refresh';
  
  // Product Endpoints
  static const String products = '/api/products';
  static const String searchProducts = '/api/products/search';
  static String productDetail(String id) => '/api/products/$id';
  static String productsByCategory(String categoryId) => '/api/products/category/$categoryId';
  
  // Category Endpoints
  static const String categories = '/api/categories';
  static const String rootCategories = '/api/categories/root';
  static String categoryDetail(String id) => '/api/categories/$id';
  
  // Cart Endpoints
  static const String cart = '/api/cart';
  static const String cartSummary = '/api/cart/summary';
  static const String addToCart = '/api/cart/add';
  static const String updateCart = '/api/cart/update';
  static String removeFromCart(String productId) => '/api/cart/remove/$productId';
  static const String clearCart = '/api/cart/clear';
  static const String applyCoupon = '/api/cart/coupon';
  
  // Order Endpoints
  static const String orders = '/api/orders';
  static const String myOrders = '/api/orders/my-orders';
  static String orderDetail(String id) => '/api/orders/$id';
  static String cancelOrder(String id) => '/api/orders/$id/cancel';
}
