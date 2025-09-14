import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/product.dart';

class LocalStorage {
  static const _keyProducts = 'products';
  static const _keyUser = 'user';

  static Future<void> saveUser(String username, String password) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_keyUser, jsonEncode({'username': username, 'password': password}));
  }

  static Future<Map<String, dynamic>?> getUser() async {
    final prefs = await SharedPreferences.getInstance();
    final userString = prefs.getString(_keyUser);
    return userString != null ? jsonDecode(userString) : null;
  }

  static Future<void> saveProducts(List<Product> products) async {
    final prefs = await SharedPreferences.getInstance();
    final productList = products.map((p) => p.toMap()).toList();
    await prefs.setString(_keyProducts, jsonEncode(productList));
  }

  static Future<List<Product>> getProducts() async {
    final prefs = await SharedPreferences.getInstance();
    final productString = prefs.getString(_keyProducts);
    if (productString != null) {
      final List decoded = jsonDecode(productString);
      return decoded.map((e) => Product.fromMap(e)).toList();
    }
    return [];
  }
}
