import 'package:flutter/material.dart';
import 'package:providernotifierapp/product/Product.dart';

class Cartprovider extends ChangeNotifier {
  final Map<String, int> _items = {};
  List<Product> _products = [
    Product(id: '1', name: 'Apple', price: 3.25),
    Product(id: '2', name: 'Banana', price: 4.23),
    Product(id: '3', name: 'Orange', price: 8.36),
  ];
  List<Product> get products => _products;
  Map<String, int> get items => _items;

  double get totalAmount {
    double total = 0.0;
    _items.forEach((id, qty) {
      final product = _products.firstWhere((p) => p.id == id);
      total += product.price * qty;
    });
    return total;
  }

  void addToCart(String productid) {
    if (_items.containsKey(productid)) {
      _items[productid] = _items[productid]! + 1;
    } else {
      _items[productid] = 1;
    }
    notifyListeners();
  }

  void removeFromCart(String productid) {
    if (_items.containsKey(productid)) {
      _items.remove(productid);
      notifyListeners();
    }
  }

  void increaseQunatity(String, productid) {
    _items[productid] = _items[productid]! + 1;
    notifyListeners();
  }

  void decreaseQuantity(String, productid) {
    if (_items[productid]! > 1) {
      _items[productid] = _items[productid]! - 1;
    } else {
      _items.remove(productid);
    }
    notifyListeners();
  }
}
