import 'package:flutter/material.dart';
import 'package:flutter_application_1/domain/entities/product.dart';
import 'package:flutter_application_1/domain/usecases/get_products.dart';

/// Possible states for the product list screen.
enum ProductStatus { initial, loading, loaded, error }

/// Manages the product catalogue state using the [GetProducts] use case.
class ProductProvider extends ChangeNotifier {
  ProductProvider(this._getProducts);

  final GetProducts _getProducts;

  ProductStatus _status = ProductStatus.initial;
  List<Product> _allProducts = [];
  List<Product> _filtered = [];
  String _searchQuery = '';
  String? _error;

  ProductStatus get status => _status;
  List<Product> get products => _filtered;
  String? get error => _error;
  String get searchQuery => _searchQuery;

  /// Fetches products from the repository. Skips if already loading/loaded.
  Future<void> load() async {
    if (_status == ProductStatus.loading || _status == ProductStatus.loaded) {
      return;
    }
    _status = ProductStatus.loading;
    notifyListeners();

    try {
      _allProducts = await _getProducts();
      _applyFilter();
      _status = ProductStatus.loaded;
    } catch (e) {
      _error = e.toString();
      _status = ProductStatus.error;
    }
    notifyListeners();
  }

  /// Filters the displayed product list by [query].
  void search(String query) {
    _searchQuery = query;
    _applyFilter();
    notifyListeners();
  }

  void _applyFilter() {
    if (_searchQuery.isEmpty) {
      _filtered = List<Product>.from(_allProducts);
    } else {
      final q = _searchQuery.toLowerCase();
      _filtered = _allProducts
          .where(
            (p) =>
                p.name.toLowerCase().contains(q) ||
                p.category.toLowerCase().contains(q),
          )
          .toList();
    }
  }
}
