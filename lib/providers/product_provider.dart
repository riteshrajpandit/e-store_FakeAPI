import 'package:flutter/foundation.dart';
import '../data/models/product_model.dart';
import '../data/repositories/product_repository.dart';
import '../core/utils/logger.dart';

/// Provider for managing product state
class ProductProvider with ChangeNotifier {
  final ProductRepository _repository;

  ProductProvider({ProductRepository? repository})
    : _repository = repository ?? ProductRepository();

  List<ProductModel> _products = [];
  bool _isLoading = false;
  String? _error;
  String _selectedCategory = 'all';

  // Getters
  List<ProductModel> get products => _products;
  bool get isLoading => _isLoading;
  String? get error => _error;
  String get selectedCategory => _selectedCategory;

  /// Filtered products based on selected category
  List<ProductModel> get filteredProducts {
    if (_selectedCategory == 'all') {
      return _products;
    }
    return _products
        .where((product) => product.category == _selectedCategory)
        .toList();
  }

  /// Get unique categories from products
  List<String> get categories {
    final categorySet = <String>{};
    for (var product in _products) {
      categorySet.add(product.category);
    }
    return ['all', ...categorySet.toList()..sort()];
  }

  /// Load all products
  Future<void> loadProducts() async {
    _setLoading(true);
    _error = null;

    try {
      Logger.info('Loading products...');
      _products = await _repository.fetchProducts();
      Logger.info('Products loaded successfully: ${_products.length} items');
    } catch (e) {
      _error = e.toString();
      Logger.error('Failed to load products', error: e);
    } finally {
      _setLoading(false);
    }
  }

  /// Load product by ID
  Future<ProductModel?> loadProductById(int id) async {
    try {
      Logger.info('Loading product with ID: $id');
      return await _repository.fetchProductById(id);
    } catch (e) {
      Logger.error('Failed to load product', error: e);
      return null;
    }
  }

  /// Set selected category filter
  void setCategory(String category) {
    _selectedCategory = category;
    Logger.info('Category filter changed to: $category');
    notifyListeners();
  }

  /// Refresh products
  Future<void> refreshProducts() async {
    Logger.info('Refreshing products...');
    await loadProducts();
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
