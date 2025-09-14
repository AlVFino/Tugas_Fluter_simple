import 'package:flutter/material.dart';
import '../models/product.dart';
import '../services/local_storage.dart';

class AddProductScreen extends StatefulWidget {
  final Product? product;
  final int? index;

  AddProductScreen({this.product, this.index});

  @override
  _AddProductScreenState createState() => _AddProductScreenState();
}

class _AddProductScreenState extends State<AddProductScreen> {
  final _nameController = TextEditingController();
  final _priceController = TextEditingController();

  @override
  void initState() {
    super.initState();
    if (widget.product != null) {
      _nameController.text = widget.product!.name;
      _priceController.text = widget.product!.price.toString();
    }
  }

  Future<void> _saveProduct() async {
    final products = await LocalStorage.getProducts();
    final name = _nameController.text;
    final price = double.tryParse(_priceController.text) ?? 0;

    if (widget.product == null) {
      products.add(Product(name: name, price: price));
    } else {
      products[widget.index!] = Product(name: name, price: price);
    }

    await LocalStorage.saveProducts(products);
    Navigator.pop(context, true);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.product == null ? 'Tambah Produk' : 'Edit Produk')),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(controller: _nameController, decoration: InputDecoration(labelText: 'Nama Produk')),
            TextField(controller: _priceController, decoration: InputDecoration(labelText: 'Harga Produk'), keyboardType: TextInputType.number),
            SizedBox(height: 20),
            ElevatedButton(onPressed: _saveProduct, child: Text('Simpan')),
          ],
        ),
      ),
    );
  }
}
