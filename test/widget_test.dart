import 'package:flutter_application_1/app/app.dart';
import 'package:flutter_application_1/data/repositories/product_repository_impl.dart';
import 'package:flutter_application_1/domain/usecases/get_products.dart';
import 'package:flutter_application_1/presentation/providers/product_provider.dart';
import 'package:flutter_application_1/presentation/providers/theme_provider.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';

void main() {
  testWidgets('App renders without errors', (WidgetTester tester) async {
    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider(create: (_) => ThemeProvider()),
          ChangeNotifierProvider(
            create: (_) => ProductProvider(
              GetProducts(ProductRepositoryImpl()),
            ),
          ),
        ],
        child: const FlutterLearningApp(),
      ),
    );

    // The home tab shows the app title in the app bar.
    expect(find.text('Flutter Learning App'), findsOneWidget);
  });
}
