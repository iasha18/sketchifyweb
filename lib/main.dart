import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'app_theme.dart';
import 'providers/product_provider.dart';
import 'screens/home_screen.dart';
import 'screens/marketplace_screen.dart';
import 'screens/product_detail_screen.dart';
import 'screens/upload_screen.dart';

void main() {
  runApp(const SketchifywebApp());
}

class SketchifywebApp extends StatelessWidget {
  const SketchifywebApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ProductProvider()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Sketchifyweb',
        theme: AppTheme.lightTheme(),
        initialRoute: '/',
        routes: {
          '/': (_) => const HomeScreen(),
          '/marketplace': (_) => const MarketplaceScreen(),
          '/upload': (_) => const UploadScreen(),
        },
        onGenerateRoute: (settings) {
          if (settings.name != null && settings.name!.startsWith('/product/')) {
            final id = settings.name!.split('/').last;
            return MaterialPageRoute(builder: (_) => ProductDetailScreen(productId: id));
          }
          return null;
        },
      ),
    );
  }
}
