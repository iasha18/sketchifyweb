import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/product_provider.dart';
import '../widgets/app_navbar.dart';
import '../widgets/product_card.dart';
import '../widgets/neumorphic_container.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final featured = context.watch<ProductProvider>().featured();

    return Scaffold(
      appBar: const AppNavbar(),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            NeumorphicContainer(
              padding: const EdgeInsets.all(28),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('From Sketch to Screen', style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold)),
                        const SizedBox(height: 12),
                        const Text('Marketplace templates UI/UX berkualitas untuk developer & designer.'),
                        const SizedBox(height: 16),
                        Row(children: [
                          ElevatedButton(onPressed: () => Navigator.pushNamed(context, '/marketplace'), child: const Text('Explore Templates')),
                          const SizedBox(width: 12),
                          OutlinedButton(onPressed: () => Navigator.pushNamed(context, '/upload'), child: const Text('Upload Template')),
                        ])
                      ],
                    ),
                  ),
                  const SizedBox(width: 20),
                  Expanded(
                    child: Column(
                      children: featured.take(3).map((p) => Padding(
                        padding: const EdgeInsets.symmetric(vertical:8.0),
                        child: ProductCard(product: p),
                      )).toList(),
                    ),
                  )
                ],
              ),
            ),
            const SizedBox(height: 20),
            Align(alignment: Alignment.centerLeft, child: const Text('Featured', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700))),
            const SizedBox(height: 12),
            SizedBox(
              height: 260,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: featured.length,
                separatorBuilder: (_,__) => const SizedBox(width: 12),
                itemBuilder: (context, i) => SizedBox(width: 320, child: ProductCard(product: featured[i])),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
