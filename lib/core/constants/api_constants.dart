/// API Constants for the application
class ApiConstants {
  // Base URL
  static const String baseUrl = 'https://fakestoreapi.com';

  // Product Endpoints
  static const String products = '/products';
  static const String categories = '/products/categories';
  static const String productsByCategory = '/products/category';

  // Auth Endpoints
  static const String login = '/auth/login';

  // User Endpoints
  static const String users = '/users';

  // Cart Endpoints
  static const String carts = '/carts';
  static const String userCarts = '/carts/user';

  // Helper methods to build full URLs
  static String getFullUrl(String endpoint) {
    return '$baseUrl$endpoint';
  }

  static String getProductById(int id) {
    return '$baseUrl$products/$id';
  }

  static String getCartById(int id) {
    return '$baseUrl$carts/$id';
  }

  static String getUserById(int id) {
    return '$baseUrl$users/$id';
  }

  static String getUserCarts(int userId) {
    return '$baseUrl$userCarts/$userId';
  }

  static String getProductsByCategory(String category) {
    return '$baseUrl$productsByCategory/$category';
  }
}
