import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/product.dart';
import '../providers/product_provider.dart';
import '../widgets/app_navbar.dart';
import '../widgets/neumorphic_container.dart';

class UploadScreen extends StatefulWidget {
  const UploadScreen({super.key});

  @override
  State<UploadScreen> createState() => _UploadScreenState();
}

class _UploadScreenState extends State<UploadScreen> {
  final _formKey = GlobalKey<FormState>();
  String title = '';
  String author = 'You';
  String desc = '';
  String image = '';
  double price = 9.99;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const AppNavbar(title: 'Upload Template'),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: NeumorphicContainer(
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Upload Your Template',
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 20),
                TextFormField(
                  decoration: const InputDecoration(labelText: 'Title'),
                  onSaved: (v) => title = v ?? '',
                ),
                const SizedBox(height: 10),
                TextFormField(
                  decoration: const InputDecoration(labelText: 'Description'),
                  onSaved: (v) => desc = v ?? '',
                ),
                const SizedBox(height: 10),
                TextFormField(
                  decoration: const InputDecoration(labelText: 'Price'),
                  keyboardType: TextInputType.number,
                  onSaved: (v) => price = double.tryParse(v ?? '') ?? 9.99,
                ),
                const SizedBox(height: 20),
                ElevatedButton(
                  onPressed: () {
                    _formKey.currentState?.save();
                    context.read<ProductProvider>().addProduct(Product(
                      id: DateTime.now().toString(),
                      title: title,
                      author: author,
                      price: price,
                      thumbnail: 'https://picsum.photos/200',
                      description: desc,
                    ));
                    Navigator.pop(context);
                  },
                  child: const Text('Upload'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
