import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/product.dart';

class CartService {
  static const _cartKey = 'cart';

  // Get cart list
  static Future<List<Product>> getCart() async {
    final prefs = await SharedPreferences.getInstance();
    final cartList = prefs.getStringList(_cartKey) ?? [];
    return cartList.map((item) => Product.fromJson(jsonDecode(item))).toList();
  }

  // Add item to cart
  static Future<void> addToCart(Product product) async {
    final cart = await getCart();
    final index = cart.indexWhere((p) => p.id == product.id);

    if (index != -1) {
      // If product exists, increase quantity
      cart[index].quantity += 1;
    } else {
      cart.add(product);
    }
    await _saveCart(cart);
  }

  // Remove item from cart
  static Future<void> removeFromCart(String id) async {
    final cart = await getCart();
    cart.removeWhere((p) => p.id == id);
    await _saveCart(cart);
  }

  // Update quantity
  static Future<void> updateQuantity(String id, int quantity) async {
    final cart = await getCart();
    final index = cart.indexWhere((p) => p.id == id);

    if (index != -1) {
      cart[index].quantity = quantity;
      await _saveCart(cart);
    }
  }

  // Save cart to SharedPreferences
  static Future<void> _saveCart(List<Product> cart) async {
    final prefs = await SharedPreferences.getInstance();
    final cartList = cart.map((p) => jsonEncode(p.toJson())).toList();
    await prefs.setStringList(_cartKey, cartList);
  }
}
