import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/product_provider.dart';
import '../widgets/app_navbar.dart';
import '../widgets/neumorphic_container.dart';

class ProductDetailScreen extends StatelessWidget {
  final String productId;
  const ProductDetailScreen({required this.productId, super.key});

  @override
  Widget build(BuildContext context) {
    final product = context.read<ProductProvider>().findById(productId);

    return Scaffold(
      appBar: AppNavbar(title: product.title),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Row(
          children: [
            Expanded(
              flex: 6,
              child: NeumorphicContainer(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Image.network(product.thumbnail, height: 320, fit: BoxFit.cover),
                    const SizedBox(height: 12),
                    Text(product.title, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 8),
                    Text('by ${product.author}'),
                    const SizedBox(height: 12),
                    Text(product.description),
                    const SizedBox(height: 20),
                    Wrap(spacing: 12, children: [
                      ElevatedButton(onPressed: () {}, child: Text('Buy \$${product.price.toStringAsFixed(2)}')),
                      OutlinedButton(onPressed: () {}, child: const Text('Request Custom')),
                    ])
                  ],
                ),
              ),
            ),
            const SizedBox(width: 24),
            Expanded(
              flex: 3,
              child: NeumorphicContainer(
                child: Column(
                  children: [
                    ListTile(title: const Text('Designer'), subtitle: Text(product.author)),
                    const Divider(),
                    const ListTile(title: Text('Format'), subtitle: Text('Figma, Sketch')),
                    const ListTile(title: Text('License'), subtitle: Text('Single Use')),
                    const SizedBox(height: 12),
                    ElevatedButton(onPressed: () {}, child: const Text('Add to Cart'))
                  ],
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
