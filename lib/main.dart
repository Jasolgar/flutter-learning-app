import 'package:flutter/material.dart';
import 'package:flutter_application_1/app/app.dart';
import 'package:flutter_application_1/core/di/injection.dart';
import 'package:flutter_application_1/presentation/providers/product_provider.dart';
import 'package:flutter_application_1/presentation/providers/theme_provider.dart';
import 'package:provider/provider.dart';

void main() {
  // 1. Wire the dependency graph (get_it service locator).
  //    All concrete types are registered here — no other file imports Impl classes.
  setupDependencies();

  // 2. Build the widget tree.
  //    get_it resolves each ChangeNotifier; Provider makes it reactive in the UI.
  //    get_it  = "how to create"   (dependency graph, scopes, swappable)
  //    Provider = "how to consume" (widget-tree propagation, rebuild on notify)
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => getIt<ThemeProvider>()),
        ChangeNotifierProvider(create: (_) => getIt<ProductProvider>()),
      ],
      child: const FlutterLearningApp(),
    ),
  );
}
