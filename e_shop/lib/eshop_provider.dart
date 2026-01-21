import 'package:flutter/material.dart';

class CartProvider extends ChangeNotifier {
  final List<Map<String, dynamic>> _items = [];
  List<Map<String, dynamic>> get items => _items;

  
  void addToCart(Map<String, dynamic> item) {
    _items.add(item);
    notifyListeners();
  }

  
  void removeFromCart(int index) {
    _items.removeAt(index);
    notifyListeners();
  }

  double get total => _items.fold(0, (sum, item) => sum + item['price']);

  void clear() {
    _items.clear();
    notifyListeners();
  }
}