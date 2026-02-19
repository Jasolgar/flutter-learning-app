import 'package:flutter_application_1/domain/entities/product.dart';

/// Abstract contract for product data access (dependency inversion).
abstract interface class ProductRepository {
  Future<List<Product>> getProducts();
  Future<Product?> getProductById(String id);
}
