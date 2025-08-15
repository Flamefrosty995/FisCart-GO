import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_application_1/models/product.dart';

class FavoritesService {
  static const _favKey = 'favorites';

  /// Get all favorites
  static Future<List<Product>> getFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    final favList = prefs.getStringList(_favKey) ?? [];
    return favList.map((item) => Product.fromJson(jsonDecode(item))).toList();
  }

  /// Add to favorites
  static Future<void> addFavorite(Product product) async {
    final prefs = await SharedPreferences.getInstance();
    final favList = prefs.getStringList(_favKey) ?? [];

    // prevent duplicates using id
    if (!favList.any(
      (item) => Product.fromJson(jsonDecode(item)).id == product.id,
    )) {
      favList.add(jsonEncode(product.toJson()));
      await prefs.setStringList(_favKey, favList);
    }
  }

  /// Remove from favorites
  static Future<void> removeFavorite(String id) async {
    final prefs = await SharedPreferences.getInstance();
    final favList = prefs.getStringList(_favKey) ?? [];
    favList.removeWhere((item) => Product.fromJson(jsonDecode(item)).id == id);
    await prefs.setStringList(_favKey, favList);
  }

  /// Check if a product is in favorites
  static Future<bool> isFavorite(String id) async {
    final prefs = await SharedPreferences.getInstance();
    final favList = prefs.getStringList(_favKey) ?? [];
    return favList.any((item) => Product.fromJson(jsonDecode(item)).id == id);
  }
}
