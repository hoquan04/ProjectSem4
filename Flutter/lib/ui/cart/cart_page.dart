import 'package:btl_flutter/core/components/app_back_button.dart';
import 'package:btl_flutter/core/constants/constants.dart';
import 'package:btl_flutter/data/model/cart_item.dart';
import 'package:btl_flutter/data/model/cart_storage_helper.dart';
import 'package:btl_flutter/ui/cart/checkout_page.dart';
import 'package:btl_flutter/ui/cart/components/single_cart_item_tile.dart';
import 'package:flutter/material.dart';

class CartPage extends StatefulWidget {
  const CartPage({super.key});

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  late Future<List<CartItem>> _cartFuture;
  bool _isFirstLoad = true;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_isFirstLoad) {
      _loadCart();
      _isFirstLoad = false;
    }
  }


  @override
  void initState() {
    super.initState();
    _loadCart();
  }

  void _loadCart() {
    setState(() {
      _cartFuture = CartStorageHelper.getCartItems();
    });
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: const AppBackButton(),
        title: const Text('Giỏ hàng'),
      ),
      body: FutureBuilder<List<CartItem>>(
        future: _cartFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text("Giỏ hàng của bạn đang trống"));
          }

          final cartItems = snapshot.data!;
          final totalPrice = cartItems.fold<double>(
              0, (sum, item) => sum + item.product.price * item.quantity);

          return SafeArea(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  ...cartItems.map(
                        (item) => SingleCartItemTile(
                      item: item,
                      onUpdate: _loadCart,
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(AppDefaults.padding),
                    child: Column(
                      children: [
                        const Divider(thickness: 0.5),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text("Tổng cộng:",
                                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                            Text('${totalPrice.toStringAsFixed(0)}đ',
                                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                          ],
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(AppDefaults.padding),
                    child: SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (_) => const CheckoutPage()),
                          );
                        },
                        child: const Text('Đặt hàng'),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}