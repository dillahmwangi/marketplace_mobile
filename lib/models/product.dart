// lib/models/product.dart
import 'package:flutter/material.dart';

class Product {
  final String id;
  final String title;
  final String description;
  final String price;
  final String category;
  final double rating;
  final int reviews;
  final IconData icon; // or String imagePath

  Product({
    required this.id,
    required this.title,
    required this.description,
    required this.price,
    required this.category,
    required this.rating,
    required this.reviews,
    required this.icon,
  });
}
