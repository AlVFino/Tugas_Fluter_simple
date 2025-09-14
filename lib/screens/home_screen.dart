import 'package:flutter/material.dart';
import '../models/product.dart';
import '../services/local_storage.dart';
import 'add_product_screen.dart';

class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Product> _products = [];

  @override
  void initState() {
    super.initState();
    _loadProducts();
  }

  Future<void> _loadProducts() async {
    final products = await LocalStorage.getProducts();
    setState(() => _products = products);
  }

  Future<void> _deleteProduct(int index) async {
    _products.removeAt(index);
    await LocalStorage.saveProducts(_products);
    _loadProducts();
  }

  Future<void> _navigateToAdd() async {
    final result = await Navigator.push(context, MaterialPageRoute(builder: (_) => AddProductScreen()));
    if (result == true) _loadProducts();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Daftar Produk')),
      body: ListView.builder(
        itemCount: _products.length,
        itemBuilder: (context, index) {
          final p = _products[index];
          return ListTile(
            title: Text(p.name),
            subtitle: Text('Rp ${p.price}'),
            trailing: Row(mainAxisSize: MainAxisSize.min, children: [
              IconButton(icon: Icon(Icons.edit), onPressed: () async {
                final result = await Navigator.push(context,
                  MaterialPageRoute(builder: (_) => AddProductScreen(product: p, index: index)));
                if (result == true) _loadProducts();
              }),
              IconButton(icon: Icon(Icons.delete), onPressed: () => _deleteProduct(index)),
            ]),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(onPressed: _navigateToAdd, child: Icon(Icons.add)),
    );
  }
}
