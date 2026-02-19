import 'package:flutter_application_1/data/models/product_model.dart';
import 'package:flutter_application_1/domain/entities/product.dart';
import 'package:flutter_application_1/domain/repositories/product_repository.dart';

/// In-memory implementation of [ProductRepository].
///
/// Simulates network latency with [Future.delayed].
/// Swap this for an HTTP or database implementation without touching the domain.
class ProductRepositoryImpl implements ProductRepository {
  static const List<ProductModel> _products = [
    ProductModel(
      id: '1',
      name: 'Wireless Headphones',
      description:
          'Premium wireless headphones with active noise cancellation '
          'and 30-hour battery life. Perfect for travel and focus work.',
      price: 149.99,
      category: 'Electronics',
      imageUrl: 'https://picsum.photos/id/9/400/300',
      rating: 4.5,
    ),
    ProductModel(
      id: '2',
      name: 'Running Shoes',
      description:
          'Lightweight, breathable running shoes with advanced cushioning '
          'technology that adapts to your stride.',
      price: 89.99,
      category: 'Sports',
      imageUrl: 'https://picsum.photos/id/21/400/300',
      rating: 4.2,
    ),
    ProductModel(
      id: '3',
      name: 'Coffee Maker',
      description:
          'Programmable coffee maker with a built-in grinder and thermal carafe '
          'that keeps your brew hot for hours.',
      price: 129.99,
      category: 'Kitchen',
      imageUrl: 'https://picsum.photos/id/30/400/300',
      rating: 4.7,
    ),
    ProductModel(
      id: '4',
      name: 'Yoga Mat',
      description:
          'Non-slip, eco-friendly yoga mat with alignment guide lines '
          'and a carrying strap included.',
      price: 39.99,
      category: 'Sports',
      imageUrl: 'https://picsum.photos/id/42/400/300',
      rating: 4.4,
    ),
    ProductModel(
      id: '5',
      name: 'Smart Watch',
      description:
          'Feature-rich smartwatch with health monitoring, built-in GPS, '
          'and up to 7 days of battery life on a single charge.',
      price: 249.99,
      category: 'Electronics',
      imageUrl: 'https://picsum.photos/id/50/400/300',
      rating: 4.6,
    ),
    ProductModel(
      id: '6',
      name: 'Hiking Backpack',
      description:
          'Durable 30 L backpack with a dedicated laptop compartment, '
          'waterproof exterior, and ergonomic shoulder straps.',
      price: 59.99,
      category: 'Outdoors',
      imageUrl: 'https://picsum.photos/id/60/400/300',
      rating: 4.3,
    ),
    ProductModel(
      id: '7',
      name: 'Desk Lamp',
      description:
          'LED desk lamp with adjustable brightness and colour temperature, '
          'plus a USB-A charging port on the base.',
      price: 45.99,
      category: 'Home',
      imageUrl: 'https://picsum.photos/id/70/400/300',
      rating: 4.1,
    ),
    ProductModel(
      id: '8',
      name: 'Bluetooth Speaker',
      description:
          'Waterproof portable speaker with 360° sound, deep bass, '
          'and 12 hours of playtime on a single charge.',
      price: 79.99,
      category: 'Electronics',
      imageUrl: 'https://picsum.photos/id/80/400/300',
      rating: 4.5,
    ),
    ProductModel(
      id: '9',
      name: 'Mechanical Keyboard',
      description:
          'Compact TKL mechanical keyboard with RGB backlight, '
          'tactile brown switches, and USB-C connectivity.',
      price: 109.99,
      category: 'Electronics',
      imageUrl: 'https://picsum.photos/id/90/400/300',
      rating: 4.8,
    ),
    ProductModel(
      id: '10',
      name: 'Plant Pot Set',
      description:
          'Set of 3 minimalist ceramic plant pots with drainage holes '
          'and matching bamboo saucers.',
      price: 29.99,
      category: 'Home',
      imageUrl: 'https://picsum.photos/id/100/400/300',
      rating: 4.0,
    ),
  ];

  @override
  Future<List<Product>> getProducts() async {
    await Future<void>.delayed(const Duration(milliseconds: 900));
    return _products;
  }

  @override
  Future<Product?> getProductById(String id) async {
    await Future<void>.delayed(const Duration(milliseconds: 300));
    final matches = _products.where((p) => p.id == id).toList();
    return matches.isEmpty ? null : matches.first;
  }
}
