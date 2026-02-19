import 'package:flutter_application_1/domain/entities/product.dart';
import 'package:flutter_application_1/domain/repositories/product_repository.dart';

/// Use case: fetch the full product catalogue.
///
/// Wrapping repository calls in use-case objects keeps business
/// logic out of both the UI and the data layer.
class GetProducts {
  const GetProducts(this._repository);

  final ProductRepository _repository;

  Future<List<Product>> call() => _repository.getProducts();
}
