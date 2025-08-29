import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:btl_flutter/data/model/product.dart';
import 'package:btl_flutter/data/model/cart_item.dart';

class CartStorageHelper {
  static const _cartKey = 'cart_items';

  // Lấy danh sách CartItem
  static Future<List<CartItem>> getCartItems() async {
    final prefs = await SharedPreferences.getInstance();
    final cartJson = prefs.getString(_cartKey);
    if (cartJson == null) return [];
    final List decoded = json.decode(cartJson);
    return decoded.map((item) => CartItem.fromJson(item)).toList();
  }

  // Thêm sản phẩm vào giỏ, tăng quantity nếu đã tồn tại
  static Future<void> addToCart(Product product, int quantity) async {
    final prefs = await SharedPreferences.getInstance();
    final cart = await getCartItems();

    final index = cart.indexWhere((item) => item.product.id == product.id);
    if (index != -1) {
      cart[index].quantity += quantity;
    } else {
      cart.add(CartItem(product: product, quantity: quantity));
    }

    final encoded = json.encode(cart.map((e) => e.toJson()).toList());
    await prefs.setString(_cartKey, encoded);
  }

  // Xoá giỏ
  static Future<void> clearCart() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_cartKey);
  }
}
