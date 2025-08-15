import 'package:flutter/material.dart';

class Product {
  final String id;
  final String name;
  final double price;
  final String image;
  final double rating;
  final String description;
  int quantity = 1; // Default quantity for cart items
  Color? color; // Optional color property for product customization
  String? size; // Optional size property for product customization

  Product({
    required this.id,
    required this.name,
    required this.price,
    required this.image,
    required this.rating,
    required this.description,
    this.quantity = 1, // Default quantity is 1
    this.color, // Optional color for product customization
    this.size, // Optional size for product customization
  });

  /// Converts a Product object to a JSON-compatible Map.
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'price': price,
      'image': image,
      'rating': rating,
      'description': description,
      'quantity': quantity,
      'color': color?.value, // Store color as integer value
      'size': size,
    };
  }

  /// Creates a Product object from a JSON-compatible Map.
  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'],
      name: json['name'],
      price: (json['price'] as num).toDouble(),
      image: json['image'],
      rating: (json['rating'] as num).toDouble(),
      description: json['description'],
      quantity: json['quantity'] ?? 1,
      color: json['color'] != null ? Color(json['color']) : null,
      size: json['size'],
    );
  }
}
