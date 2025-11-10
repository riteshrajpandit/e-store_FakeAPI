import 'package:flutter/foundation.dart';
import '../data/models/cart_model.dart';
import '../data/models/product_model.dart';
import '../data/repositories/cart_repository.dart';
import '../core/utils/logger.dart';

/// Provider for managing shopping cart state
class CartProvider with ChangeNotifier {
  final CartRepository _repository;

  CartProvider({CartRepository? repository})
    : _repository = repository ?? CartRepository();

  CartModel? _cart;
  bool _isLoading = false;
  String? _error;

  // For local cart management before user logs in
  final List<CartItem> _localCartItems = [];

  // Getters
  CartModel? get cart => _cart;
  bool get isLoading => _isLoading;
  String? get error => _error;
  List<CartItem> get cartItems => _cart?.products ?? _localCartItems;
  int get itemCount => cartItems.fold(0, (sum, item) => sum + item.quantity);
  double get totalPrice =>
      cartItems.fold(0.0, (sum, item) => sum + item.totalPrice);
  bool get isEmpty => cartItems.isEmpty;

  /// Load cart for a specific user
  Future<void> loadCart(int userId) async {
    _setLoading(true);
    _error = null;

    try {
      Logger.info('Loading cart for user: $userId');

      final carts = await _repository.fetchUserCarts(userId);

      if (carts.isNotEmpty) {
        // Get the most recent cart
        _cart = carts.first;

        // Enrich with product details
        _cart = await _repository.enrichCartWithProducts(_cart!);

        Logger.info(
          'Cart loaded successfully: ${_cart!.products.length} items',
        );
      } else {
        // Create a new cart if none exists
        _cart = CartModel(id: 0, userId: userId, products: []);
        Logger.info('No cart found, created empty cart');
      }
    } catch (e) {
      _error = 'Failed to load cart';
      Logger.error('Failed to load cart', error: e);
    } finally {
      _setLoading(false);
    }
  }

  /// Add product to cart
  Future<void> addToCart(ProductModel product, {int quantity = 1}) async {
    try {
      Logger.info('Adding product to cart: ${product.title} (x$quantity)');

      // Check if product already exists in cart
      final existingIndex = cartItems.indexWhere(
        (item) => item.productId == product.id,
      );

      if (existingIndex != -1) {
        // Update quantity if product exists
        final updatedItems = List<CartItem>.from(cartItems);
        updatedItems[existingIndex] = updatedItems[existingIndex].copyWith(
          quantity: updatedItems[existingIndex].quantity + quantity,
        );

        if (_cart != null) {
          _cart = _cart!.copyWith(products: updatedItems);
        } else {
          _localCartItems.clear();
          _localCartItems.addAll(updatedItems);
        }
      } else {
        // Add new item
        final newItem = CartItem(
          productId: product.id,
          quantity: quantity,
          product: product,
        );

        if (_cart != null) {
          _cart = _cart!.copyWith(products: [..._cart!.products, newItem]);
        } else {
          _localCartItems.add(newItem);
        }
      }

      // In a real app, sync with backend here
      Logger.info('Product added to cart successfully');
      notifyListeners();
    } catch (e) {
      _error = 'Failed to add item to cart';
      Logger.error('Failed to add to cart', error: e);
      notifyListeners();
    }
  }

  /// Remove product from cart
  Future<void> removeFromCart(int productId) async {
    try {
      Logger.info('Removing product from cart: $productId');

      if (_cart != null) {
        final updatedProducts = _cart!.products
            .where((item) => item.productId != productId)
            .toList();
        _cart = _cart!.copyWith(products: updatedProducts);
      } else {
        _localCartItems.removeWhere((item) => item.productId == productId);
      }

      Logger.info('Product removed from cart successfully');
      notifyListeners();
    } catch (e) {
      _error = 'Failed to remove item from cart';
      Logger.error('Failed to remove from cart', error: e);
      notifyListeners();
    }
  }

  /// Update item quantity
  Future<void> updateQuantity(int productId, int quantity) async {
    try {
      Logger.info('Updating quantity for product $productId to $quantity');

      if (quantity <= 0) {
        await removeFromCart(productId);
        return;
      }

      if (_cart != null) {
        final updatedProducts = _cart!.products.map((item) {
          if (item.productId == productId) {
            return item.copyWith(quantity: quantity);
          }
          return item;
        }).toList();

        _cart = _cart!.copyWith(products: updatedProducts);
      } else {
        final index = _localCartItems.indexWhere(
          (item) => item.productId == productId,
        );
        if (index != -1) {
          _localCartItems[index] = _localCartItems[index].copyWith(
            quantity: quantity,
          );
        }
      }

      Logger.info('Quantity updated successfully');
      notifyListeners();
    } catch (e) {
      _error = 'Failed to update quantity';
      Logger.error('Failed to update quantity', error: e);
      notifyListeners();
    }
  }

  /// Clear cart
  Future<void> clearCart() async {
    try {
      Logger.info('Clearing cart');

      if (_cart != null) {
        _cart = _cart!.copyWith(products: []);
      } else {
        _localCartItems.clear();
      }

      Logger.info('Cart cleared successfully');
      notifyListeners();
    } catch (e) {
      _error = 'Failed to clear cart';
      Logger.error('Failed to clear cart', error: e);
      notifyListeners();
    }
  }

  /// Sync local cart with server
  Future<void> syncCart(int userId) async {
    if (_localCartItems.isEmpty) return;

    _setLoading(true);
    try {
      Logger.info('Syncing local cart with server');

      final newCart = CartModel(
        id: 0,
        userId: userId,
        products: _localCartItems,
      );

      _cart = await _repository.createCart(newCart);
      _localCartItems.clear();

      Logger.info('Cart synced successfully');
    } catch (e) {
      _error = 'Failed to sync cart';
      Logger.error('Failed to sync cart', error: e);
    } finally {
      _setLoading(false);
    }
  }

  /// Clear error
  void clearError() {
    _error = null;
    notifyListeners();
  }

  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  @override
  void dispose() {
    _repository.dispose();
    super.dispose();
  }
}
