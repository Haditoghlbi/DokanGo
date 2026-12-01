import 'package:flutter/material.dart';

class Store {
  final String id;
  final String name;
  final String description;
  final IconData icon;
  final Color color;

  const Store({
    required this.id,
    required this.name,
    required this.description,
    required this.icon,
    required this.color,
  });
}
