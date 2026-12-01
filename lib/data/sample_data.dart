import 'package:flutter/material.dart';

import '../models/product.dart';
import '../models/store.dart';

class SampleData {
  static const List<Store> stores = [
    Store(
      id: 's1',
      name: 'Fresh Market',
      description: 'Fresh fruits and vegetables',
      icon: Icons.eco,
      color: Color(0xFF4CAF50),
    ),
    Store(
      id: 's2',
      name: 'Daily Bakery',
      description: 'Fresh bread and pastries',
      icon: Icons.bakery_dining,
      color: Color(0xFFE59A42),
    ),
    Store(
      id: 's3',
      name: 'Dairy House',
      description: 'Milk, cheese and dairy',
      icon: Icons.local_drink,
      color: Color(0xFF5798D6),
    ),
    Store(
      id: 's4',
      name: 'Snack Corner',
      description: 'Snacks and drinks',
      icon: Icons.fastfood,
      color: Color(0xFFB76AD6),
    ),
  ];

  static const List<String> categories = [
    'All',
    'Fruits',
    'Vegetables',
    'Bakery',
    'Dairy',
    'Snacks',
    'Drinks',
  ];

  static const List<Product> products = [
    Product(
      id: 'p1',
      name: 'Red Apples',
      storeId: 's1',
      category: 'Fruits',
      imagePath: 'assets/images/apples.jpg',
      unit: '1 kg',
      price: 2.50,
    ),
    Product(
      id: 'p2',
      name: 'Bananas',
      storeId: 's1',
      category: 'Fruits',
      imagePath: 'assets/images/bananas.jpg',
      unit: '1 kg',
      price: 1.80,
    ),
    Product(
      id: 'p3',
      name: 'Fresh Oranges',
      storeId: 's1',
      category: 'Fruits',
      imagePath: 'assets/images/oranges.jpg',
      unit: '1 kg',
      price: 2.20,
    ),
    Product(
      id: 'p4',
      name: 'Tomatoes',
      storeId: 's1',
      category: 'Vegetables',
      imagePath: 'assets/images/Tomato.jpg',
      unit: '1 kg',
      price: 1.50,
    ),
    Product(
      id: 'p5',
      name: 'Fresh Carrots',
      storeId: 's1',
      category: 'Vegetables',
      imagePath: 'assets/images/carrot.jpg',
      unit: '1 kg',
      price: 1.40,
    ),
    Product(
      id: 'p6',
      name: 'White Bread',
      storeId: 's2',
      category: 'Bakery',
      imagePath: 'assets/images/bread.jpg',
      unit: '1 loaf',
      price: 1.25,
    ),
    Product(
      id: 'p7',
      name: 'Croissant',
      storeId: 's2',
      category: 'Bakery',
      imagePath: 'assets/images/croissant.jpg',
      unit: '1 piece',
      price: 0.90,
    ),
    Product(
      id: 'p8',
      name: 'Fresh Milk',
      storeId: 's3',
      category: 'Dairy',
      imagePath: 'assets/images/milk.jpg',
      unit: '1 liter',
      price: 1.80,
    ),
    Product(
      id: 'p9',
      name: 'Cheese',
      storeId: 's3',
      category: 'Dairy',
      imagePath: 'assets/images/cheese.jpg',
      unit: '250 g',
      price: 3.50,
    ),
    Product(
      id: 'p10',
      name: 'Potato Chips',
      storeId: 's4',
      category: 'Snacks',
      imagePath: 'assets/images/chips.jpg',
      unit: '1 pack',
      price: 1.20,
    ),
    Product(
      id: 'p11',
      name: 'Chocolate',
      storeId: 's4',
      category: 'Snacks',
      imagePath: 'assets/images/chocolate.jpg',
      unit: '1 bar',
      price: 1.50,
    ),
    Product(
      id: 'p12',
      name: 'Orange Juice',
      storeId: 's4',
      category: 'Drinks',
      imagePath: 'assets/images/orange-juice.jpg',
      unit: '1 liter',
      price: 2.00,
    ),
  ];
}
