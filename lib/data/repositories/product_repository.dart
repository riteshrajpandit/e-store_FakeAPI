import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../core/constants/api_constants.dart';
import '../../core/utils/logger.dart';
import '../models/product_model.dart';

/// Repository for handling product-related API calls
class ProductRepository {
  final http.Client _client;

  ProductRepository({http.Client? client}) : _client = client ?? http.Client();

  /// Fetch all products
  Future<List<ProductModel>> fetchProducts() async {
    try {
      final url = Uri.parse(ApiConstants.getFullUrl(ApiConstants.products));
      Logger.info('Fetching products from: $url');

      final response = await _client.get(url);

      if (response.statusCode == 200) {
        final List<dynamic> jsonData = json.decode(response.body);
        final products = jsonData
            .map((json) => ProductModel.fromJson(json as Map<String, dynamic>))
            .toList();

        Logger.info('Successfully fetched ${products.length} products');
        return products;
      } else {
        Logger.error(
          'Failed to fetch products. Status: ${response.statusCode}',
        );
        throw Exception('Failed to load products: ${response.statusCode}');
      }
    } catch (e) {
      Logger.error('Error fetching products', error: e);
      throw Exception('Error fetching products: $e');
    }
  }

  /// Fetch a single product by ID
  Future<ProductModel> fetchProductById(int id) async {
    try {
      final url = Uri.parse(
        '${ApiConstants.getFullUrl(ApiConstants.products)}/$id',
      );
      Logger.info('Fetching product with ID: $id');

      final response = await _client.get(url);

      if (response.statusCode == 200) {
        final jsonData = json.decode(response.body);
        return ProductModel.fromJson(jsonData as Map<String, dynamic>);
      } else {
        throw Exception('Failed to load product: ${response.statusCode}');
      }
    } catch (e) {
      Logger.error('Error fetching product by ID', error: e);
      throw Exception('Error fetching product: $e');
    }
  }

  /// Fetch products by category
  Future<List<ProductModel>> fetchProductsByCategory(String category) async {
    try {
      final url = Uri.parse(
        '${ApiConstants.getFullUrl(ApiConstants.productsByCategory)}/$category',
      );
      Logger.info('Fetching products for category: $category');

      final response = await _client.get(url);

      if (response.statusCode == 200) {
        final List<dynamic> jsonData = json.decode(response.body);
        return jsonData
            .map((json) => ProductModel.fromJson(json as Map<String, dynamic>))
            .toList();
      } else {
        throw Exception(
          'Failed to load products by category: ${response.statusCode}',
        );
      }
    } catch (e) {
      Logger.error('Error fetching products by category', error: e);
      throw Exception('Error fetching products by category: $e');
    }
  }

  /// Dispose the HTTP client
  void dispose() {
    _client.close();
  }
}
