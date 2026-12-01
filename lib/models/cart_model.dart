import 'package:flutter/foundation.dart';

import 'product.dart';

class CartModel extends ChangeNotifier {
  final Map<String, int> _quantities = {};

  int quantityFor(String productId) {
    return _quantities[productId] ?? 0;
  }

  int get totalItems {
    int total = 0;

    for (final quantity in _quantities.values) {
      total += quantity;
    }

    return total;
  }

  void add(Product product) {
    _quantities[product.id] = quantityFor(product.id) + 1;

    notifyListeners();
  }

  void remove(Product product) {
    final quantity = quantityFor(product.id);

    if (quantity <= 1) {
      _quantities.remove(product.id);
    } else {
      _quantities[product.id] = quantity - 1;
    }

    notifyListeners();
  }

  double subtotalFor(List<Product> products) {
    double total = 0;

    for (final product in products) {
      total += product.price * quantityFor(product.id);
    }

    return total;
  }

  void clear() {
    _quantities.clear();
    notifyListeners();
  }
}
