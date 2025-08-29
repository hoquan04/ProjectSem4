import 'dart:convert';

import 'package:btl_flutter/data/services/api_constants.dart';
import 'package:flutter/material.dart';
import 'package:btl_flutter/data/model/cart_item.dart';
import 'package:btl_flutter/core/constants/constants.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:btl_flutter/data/model/cart_storage_helper.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SingleCartItemTile extends StatefulWidget {
  final CartItem item;
  final VoidCallback onUpdate;

  const SingleCartItemTile({
    super.key,
    required this.item,
    required this.onUpdate,
  });

  @override
  State<SingleCartItemTile> createState() => _SingleCartItemTileState();
}

class _SingleCartItemTileState extends State<SingleCartItemTile> {
  late int _quantity;

  @override
  void initState() {
    super.initState();
    _quantity = widget.item.quantity;
  }

  Future<void> _updateQuantity(int newQty) async {
    if (newQty < 1) return;

    final cart = await CartStorageHelper.getCartItems();
    final index = cart.indexWhere((e) => e.product.id == widget.item.product.id);

    if (index != -1) {
      cart[index].quantity = newQty;
      _quantity = newQty;
    }

    final encoded = cart.map((e) => e.toJson()).toList();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('cart_items', json.encode(encoded));
    widget.onUpdate();
  }

  Future<void> _removeItem() async {
    final cart = await CartStorageHelper.getCartItems();
    cart.removeWhere((e) => e.product.id == widget.item.product.id);

    final encoded = cart.map((e) => e.toJson()).toList();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('cart_items', json.encode(encoded));
    widget.onUpdate();
  }

  @override
  Widget build(BuildContext context) {
    final product = widget.item.product;

    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppDefaults.padding,
        vertical: AppDefaults.padding / 2,
      ),
      child: Column(
        children: [
          Row(
            children: [
              // Ảnh
              SizedBox(
                width: 70,
                child: AspectRatio(
                  aspectRatio: 1 / 1,
                  child: Image.network(
                    ApiConstants.sourceImage + (product.image ?? 'uploads/products/default.png'),
                    fit: BoxFit.contain,
                  ),
                ),
              ),
              const SizedBox(width: 16),

              // Tên, trọng lượng, giá
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(product.name,
                        style: Theme.of(context)
                            .textTheme
                            .bodyLarge
                            ?.copyWith(color: Colors.black)),
                    Text('${product.weight} gm'),
                    Text(
                      '${product.price.toStringAsFixed(0)}đ',
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        color: AppColors.primary,
                      ),
                    ),
                  ],
                ),
              ),

              // Xoá và số lượng
              Column(
                children: [
                  IconButton(
                    onPressed: _removeItem,
                    icon: SvgPicture.asset(AppIcons.delete),
                    constraints: const BoxConstraints(),
                  ),
                  Row(
                    children: [
                      IconButton(
                        onPressed: () => _updateQuantity(_quantity - 1),
                        icon: SvgPicture.asset(AppIcons.removeQuantity),
                        constraints: const BoxConstraints(),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text(
                          '$_quantity',
                          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                          ),
                        ),
                      ),
                      IconButton(
                        onPressed: () => _updateQuantity(_quantity + 1),
                        icon: SvgPicture.asset(AppIcons.addQuantity),
                        constraints: const BoxConstraints(),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
          const Divider(thickness: 0.1),
        ],
      ),
    );
  }
}
