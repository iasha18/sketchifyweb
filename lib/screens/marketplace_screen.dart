import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import '../providers/product_provider.dart';
import '../widgets/product_card.dart';
import '../widgets/app_navbar.dart';

class MarketplaceScreen extends StatelessWidget {
  const MarketplaceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final products = context.watch<ProductProvider>().products;
    final width = MediaQuery.of(context).size.width;
    int crossAxis = 1;
    if (width > 1200) crossAxis = 4;
    else if (width > 900) crossAxis = 3;
    else if (width > 600) crossAxis = 2;

    return Scaffold(
      appBar: const AppNavbar(title: 'Marketplace'),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: MasonryGridView.count(
          crossAxisCount: crossAxis,
          mainAxisSpacing: 20,
          crossAxisSpacing: 20,
          itemCount: products.length,
          itemBuilder: (context, index) {
            return ProductCard(product: products[index]);
          },
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => Navigator.pushNamed(context, '/upload'),
        label: const Text('Upload'),
        icon: const Icon(Icons.upload_file),
      ),
    );
  }
}
