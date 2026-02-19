import 'package:flutter/material.dart';
import 'package:flutter_application_1/app/routes.dart';
import 'package:flutter_application_1/presentation/providers/product_provider.dart';
import 'package:flutter_application_1/presentation/widgets/product/product_tile.dart';
import 'package:provider/provider.dart';

/// Displays the product catalogue with a live search bar.
///
/// Demonstrates:
/// - Consumer / `context.watch<T>` for reactive UI
/// - Enum-driven state (initial → loading → loaded / error)
/// - Lazy loading via [didChangeDependencies]
class ProductListScreen extends StatefulWidget {
  const ProductListScreen({super.key});

  @override
  State<ProductListScreen> createState() => _ProductListScreenState();
}

class _ProductListScreenState extends State<ProductListScreen> {
  bool _loadScheduled = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Defer load() to avoid calling notifyListeners() while the widget
    // tree is still being built (setState-during-build assertion).
    if (!_loadScheduled) {
      _loadScheduled = true;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) context.read<ProductProvider>().load();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Products')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
            child: SearchBar(
              hintText: 'Search by name or category…',
              leading: const Icon(Icons.search),
              onChanged: context.read<ProductProvider>().search,
            ),
          ),
          const Expanded(child: _ProductBody()),
        ],
      ),
    );
  }
}

class _ProductBody extends StatelessWidget {
  const _ProductBody();

  @override
  Widget build(BuildContext context) {
    final state = context.watch<ProductProvider>();

    return switch (state.status) {
      ProductStatus.initial ||
      ProductStatus.loading =>
        const Center(child: CircularProgressIndicator()),
      ProductStatus.error => Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.error_outline, size: 48, color: Colors.red),
              const SizedBox(height: 12),
              Text(state.error ?? 'Unknown error'),
              const SizedBox(height: 16),
              FilledButton.icon(
                onPressed: context.read<ProductProvider>().load,
                icon: const Icon(Icons.refresh),
                label: const Text('Retry'),
              ),
            ],
          ),
        ),
      ProductStatus.loaded => state.products.isEmpty
          ? const Center(child: Text('No products found'))
          : ListView.separated(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
              itemCount: state.products.length,
              separatorBuilder: (_, _) => const SizedBox(height: 8),
              itemBuilder: (ctx, i) => ProductTile(
                product: state.products[i],
                onTap: () => Navigator.pushNamed(
                  ctx,
                  productDetailRoute,
                  arguments: state.products[i],
                ),
              ),
            ),
    };
  }
}
