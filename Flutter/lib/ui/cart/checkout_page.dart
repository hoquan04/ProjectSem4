import 'package:btl_flutter/data/services/api_constants.dart';
import 'package:btl_flutter/ui/auth/login_page.dart';
import 'package:flutter/material.dart';
import 'package:btl_flutter/data/model/order_model.dart';
import 'package:btl_flutter/data/model/order_detail_model.dart';
import 'package:btl_flutter/data/model/cart_storage_helper.dart';
import 'package:btl_flutter/data/services/servicesImpl/OrderService.dart';
import 'package:btl_flutter/data/model/cart_item.dart';
import 'package:shared_preferences/shared_preferences.dart';

class CheckoutPage extends StatefulWidget {
  const CheckoutPage({super.key});

  @override
  State<CheckoutPage> createState() => _CheckoutPageState();
}

class _CheckoutPageState extends State<CheckoutPage> {
  final _formKey = GlobalKey<FormState>();
  final OrderService _orderService = OrderService();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _userNameController = TextEditingController();
  final TextEditingController _firstNameController = TextEditingController();
  final TextEditingController _lastNameController = TextEditingController();

  List<CartItem> _cartItems = [];
  bool _isLoading = false;

  double get _total => _cartItems.fold(
    0,
        (sum, item) => sum + (item.product.price * item.quantity),
  );

  Future<void> _loadCart() async {
    final items = await CartStorageHelper.getCartItems();
    setState(() => _cartItems = items);
  }

  Future<void> _submitOrder() async {
    if (!_formKey.currentState!.validate()) return;
    if (_cartItems.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Giỏ hàng đang trống!")),
      );
      return;
    }

    final String orderCode = DateTime.now().millisecondsSinceEpoch.toString();

    final List<OrderDetailModel> orderDetails = _cartItems.map((item) {
      return OrderDetailModel(
        productId: item.product.id ?? 0,
        quantity: item.quantity,
        price: item.product.price,
        userName: _userNameController.text,
        orderCode: orderCode,
        productName: item.product.name,
        imageUrl: item.product.image != null
            ? ApiConstants.sourceImage + item.product.image!
            : 'default.png',

      );
    }).toList();


    final newOrder = OrderModel(
      id: 0,
      orderCode: orderCode,
      userName: _userNameController.text,
      firstName: _firstNameController.text,
      lastName: _lastNameController.text,
      email: _emailController.text,
      createdDate: DateTime.now(),
      status: "Pending",
      orderDetails: orderDetails,
    );

    setState(() => _isLoading = true);

    try {
      final result = await _orderService.add(newOrder);
      setState(() => _isLoading = false);

      if (result != null) {
        await CartStorageHelper.clearCart();

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Đặt hàng thành công!")),
        );
        Navigator.pop(context);
      }
    } catch (e) {
      setState(() => _isLoading = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Lỗi khi đặt hàng: ${e.toString()}")),
      );
    }
  }

  Future<void> _checkAuthAndLoadCart() async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('jwtToken');

    if (token == null || token.isEmpty) {
      // Chuyển hướng sang trang đăng nhập
      if (!mounted) return;
      Navigator.of(context).pushAndRemoveUntil(
        MaterialPageRoute(builder: (_) => const LoginPage()),
            (route) => false,
      );
    } else {
      await _loadCart();
    }
  }

  @override
  void initState() {
    super.initState();
    _loadCart();
    _checkAuthAndLoadCart();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Thanh toán"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: _isLoading
            ? const Center(child: CircularProgressIndicator())
            : Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: _emailController,
                decoration: const InputDecoration(labelText: "Email"),
                validator: (value) =>
                value == null || value.isEmpty ? 'Nhập email' : null,
              ),
              TextFormField(
                controller: _userNameController,
                decoration:
                const InputDecoration(labelText: "Tên đăng nhập"),
                validator: (value) => value == null || value.isEmpty
                    ? 'Nhập tên đăng nhập'
                    : null,
              ),
              TextFormField(
                controller: _firstNameController,
                decoration: const InputDecoration(labelText: "Họ"),
              ),
              TextFormField(
                controller: _lastNameController,
                decoration: const InputDecoration(labelText: "Tên"),
              ),
              const SizedBox(height: 20),
              const Text(
                "Sản phẩm đặt hàng",
                style:
                TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              ..._cartItems.map(
                    (item) => ListTile(
                  leading: Image.network(
                    item.product.image ?? '',
                    width: 40,
                    errorBuilder: (_, __, ___) =>
                    const Icon(Icons.image),
                  ),
                  title: Text(item.product.name),
                  subtitle: Text(
                      "SL: ${item.quantity} x ${item.product.price.toStringAsFixed(0)}"),
                  trailing: Text(
                    "${(item.quantity * item.product.price).toStringAsFixed(0)}đ",
                  ),
                ),
              ),
              const Divider(),
              Text(
                "Tổng tiền: ${_total.toStringAsFixed(0)}đ",
                style: const TextStyle(
                    fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: _submitOrder,
                child: const Text("Đặt hàng"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
