import 'package:flutter_application_1/data/repositories/product_repository_impl.dart';
import 'package:flutter_application_1/domain/repositories/product_repository.dart';
import 'package:flutter_application_1/domain/usecases/get_products.dart';
import 'package:flutter_application_1/presentation/providers/product_provider.dart';
import 'package:flutter_application_1/presentation/providers/theme_provider.dart';
import 'package:get_it/get_it.dart';

/// Global [GetIt] service-locator instance.
///
/// Resolve any registered type anywhere in the app:
/// ```dart
/// final repo = getIt<ProductRepository>();
/// ```
final GetIt getIt = GetIt.instance;

/// Registers all application dependencies.
///
/// Call once in [main] **before** [runApp].
/// Mirrors Hilt's `@InstallIn(SingletonComponent::class)` module.
///
/// Registration types used:
/// - [GetIt.registerLazySingleton] — created on first access, same instance reused.
///   Equivalent to Hilt `@Singleton` or Koin `single { }`.
/// - [GetIt.registerFactory] — new instance on every [getIt] call.
///   Equivalent to Hilt `@ActivityScoped` / Koin `factory { }`.
void setupDependencies() {
  // ── Data layer ────────────────────────────────────────────────────────────
  // Register the concrete class against its abstract interface.
  // Callers depend on ProductRepository (domain), never on the Impl.
  // Equivalent to: @Binds @Singleton abstract ProductRepository bind(ProductRepositoryImpl impl)
  getIt.registerLazySingleton<ProductRepository>(
    () => ProductRepositoryImpl(),
  );

  // ── Domain layer ──────────────────────────────────────────────────────────
  // Use cases receive their dependencies injected by get_it.
  // Equivalent to: @Singleton class GetProducts @Inject constructor(repo: ProductRepository)
  getIt.registerLazySingleton<GetProducts>(
    () => GetProducts(getIt<ProductRepository>()),
  );

  // ── Presentation layer ────────────────────────────────────────────────────
  // Providers (ViewModels) are LazySingletons — they live for the app lifetime.
  // Provider package wraps them to push change notifications into the widget tree.
  // Equivalent to: @Singleton class ThemeViewModel @Inject constructor()
  getIt.registerLazySingleton<ThemeProvider>(
    () => ThemeProvider(),
  );

  // Equivalent to: @Singleton class ProductViewModel @Inject constructor(uc: GetProducts)
  getIt.registerLazySingleton<ProductProvider>(
    () => ProductProvider(getIt<GetProducts>()),
  );
}
