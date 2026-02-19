import 'package:flutter/material.dart';
import 'package:flutter_application_1/domain/entities/product.dart';
import 'package:flutter_application_1/presentation/screens/home/home_screen.dart';
import 'package:flutter_application_1/presentation/screens/products/product_detail_screen.dart';

// Named route constants
const String homeRoute = '/';
const String productDetailRoute = '/product-detail';

/// Central route factory consumed by [MaterialApp.onGenerateRoute].
Route<dynamic> generateRoute(RouteSettings settings) {
  switch (settings.name) {
    case homeRoute:
      return MaterialPageRoute<void>(builder: (_) => const HomeScreen());

    case productDetailRoute:
      final args = settings.arguments;
      if (args is! Product) {
        return MaterialPageRoute<void>(builder: (_) => const HomeScreen());
      }
      return MaterialPageRoute<void>(
        builder: (_) => ProductDetailScreen(product: args),
      );

    default:
      return MaterialPageRoute<void>(
        builder: (_) => Scaffold(
          body: Center(
            child: Text('Route "${settings.name}" not found'),
          ),
        ),
      );
  }
}
