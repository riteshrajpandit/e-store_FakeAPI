import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../core/constants/api_constants.dart';
import '../../core/utils/logger.dart';
import '../models/cart_model.dart';
import 'product_repository.dart';

/// Repository for handling cart-related API calls
class CartRepository {
  final http.Client _client;
  final ProductRepository _productRepository;

  CartRepository({http.Client? client, ProductRepository? productRepository})
    : _client = client ?? http.Client(),
      _productRepository = productRepository ?? ProductRepository();

  /// Fetch all carts
  Future<List<CartModel>> fetchCarts() async {
    try {
      final url = Uri.parse(ApiConstants.getFullUrl(ApiConstants.carts));
      Logger.info('Fetching carts from: $url');

      final response = await _client.get(url);

      if (response.statusCode == 200) {
        final List<dynamic> jsonData = json.decode(response.body);
        final carts = jsonData
            .map((json) => CartModel.fromJson(json as Map<String, dynamic>))
            .toList();

        Logger.info('Successfully fetched ${carts.length} carts');
        return carts;
      } else {
        Logger.error('Failed to fetch carts. Status: ${response.statusCode}');
        throw Exception('Failed to load carts: ${response.statusCode}');
      }
    } catch (e) {
      Logger.error('Error fetching carts', error: e);
      throw Exception('Error fetching carts: $e');
    }
  }

  /// Fetch a single cart by ID
  Future<CartModel> fetchCartById(int id) async {
    try {
      final url = Uri.parse(ApiConstants.getCartById(id));
      Logger.info('Fetching cart with ID: $id');

      final response = await _client.get(url);

      if (response.statusCode == 200) {
        final jsonData = json.decode(response.body);
        return CartModel.fromJson(jsonData as Map<String, dynamic>);
      } else {
        throw Exception('Failed to load cart: ${response.statusCode}');
      }
    } catch (e) {
      Logger.error('Error fetching cart by ID', error: e);
      throw Exception('Error fetching cart: $e');
    }
  }

  /// Fetch carts for a specific user
  Future<List<CartModel>> fetchUserCarts(int userId) async {
    try {
      final url = Uri.parse(ApiConstants.getUserCarts(userId));
      Logger.info('Fetching carts for user: $userId');

      final response = await _client.get(url);

      if (response.statusCode == 200) {
        final List<dynamic> jsonData = json.decode(response.body);
        return jsonData
            .map((json) => CartModel.fromJson(json as Map<String, dynamic>))
            .toList();
      } else {
        throw Exception('Failed to load user carts: ${response.statusCode}');
      }
    } catch (e) {
      Logger.error('Error fetching user carts', error: e);
      throw Exception('Error fetching user carts: $e');
    }
  }

  /// Create a new cart
  Future<CartModel> createCart(CartModel cart) async {
    try {
      final url = Uri.parse(ApiConstants.getFullUrl(ApiConstants.carts));
      Logger.info('Creating new cart for user: ${cart.userId}');

      final response = await _client.post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: json.encode(cart.toJson()),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        final jsonData = json.decode(response.body);
        Logger.info('Cart created successfully');
        return CartModel.fromJson(jsonData as Map<String, dynamic>);
      } else {
        throw Exception('Failed to create cart: ${response.statusCode}');
      }
    } catch (e) {
      Logger.error('Error creating cart', error: e);
      throw Exception('Error creating cart: $e');
    }
  }

  /// Update an existing cart
  Future<CartModel> updateCart(int id, CartModel cart) async {
    try {
      final url = Uri.parse(ApiConstants.getCartById(id));
      Logger.info('Updating cart with ID: $id');

      final response = await _client.put(
        url,
        headers: {'Content-Type': 'application/json'},
        body: json.encode(cart.toJson()),
      );

      if (response.statusCode == 200) {
        final jsonData = json.decode(response.body);
        Logger.info('Cart updated successfully');
        return CartModel.fromJson(jsonData as Map<String, dynamic>);
      } else {
        throw Exception('Failed to update cart: ${response.statusCode}');
      }
    } catch (e) {
      Logger.error('Error updating cart', error: e);
      throw Exception('Error updating cart: $e');
    }
  }

  /// Delete a cart
  Future<void> deleteCart(int id) async {
    try {
      final url = Uri.parse(ApiConstants.getCartById(id));
      Logger.info('Deleting cart with ID: $id');

      final response = await _client.delete(url);

      if (response.statusCode == 200) {
        Logger.info('Cart deleted successfully');
      } else {
        throw Exception('Failed to delete cart: ${response.statusCode}');
      }
    } catch (e) {
      Logger.error('Error deleting cart', error: e);
      throw Exception('Error deleting cart: $e');
    }
  }

  /// Enrich cart items with product details
  Future<CartModel> enrichCartWithProducts(CartModel cart) async {
    try {
      final enrichedItems = <CartItem>[];

      for (var item in cart.products) {
        try {
          final product = await _productRepository.fetchProductById(
            item.productId,
          );
          enrichedItems.add(item.copyWith(product: product));
        } catch (e) {
          Logger.warning('Could not fetch product ${item.productId}: $e');
          enrichedItems.add(item);
        }
      }

      return cart.copyWith(products: enrichedItems);
    } catch (e) {
      Logger.error('Error enriching cart with products', error: e);
      return cart;
    }
  }

  /// Dispose the HTTP client
  void dispose() {
    _client.close();
  }
}
