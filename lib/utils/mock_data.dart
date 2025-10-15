import '../models/product.dart';

final List<Product> mockProducts = List.generate(
  12,
  (i) => Product(
    id: 'p$i',
    title: 'Modern UI Kit #$i',
    author: 'Designer $i',
    price: 9.99 + i,
    thumbnail: 'https://picsum.photos/seed/p$i/800/600',
    description:
        'UI kit modern untuk aplikasi web & mobile, berisi komponen, layout, dan dokumentasi. Cocok untuk prototyping dan produksi.',
    isFeatured: i % 4 == 0,
  ),
);
