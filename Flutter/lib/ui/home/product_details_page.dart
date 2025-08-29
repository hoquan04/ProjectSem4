import 'package:btl_flutter/core/components/buy_now_row_button.dart';
import 'package:btl_flutter/core/components/price_and_quantity.dart';
import 'package:btl_flutter/core/components/product_images_slider.dart';
import 'package:btl_flutter/core/components/review_row_button.dart';
import 'package:btl_flutter/core/constants/app_colors.dart';
import 'package:btl_flutter/core/constants/app_defaults.dart';
import 'package:btl_flutter/core/components/app_back_button.dart';
import 'package:btl_flutter/data/model/cart_storage_helper.dart';
import 'package:btl_flutter/data/model/product.dart';
import 'package:btl_flutter/data/repository/repositoryImplement/productRepository.dart';
import 'package:btl_flutter/data/services/api_constants.dart';
import 'package:btl_flutter/ui/auth/login_page.dart';
import 'package:btl_flutter/ui/cart/cart_page.dart';
import 'package:btl_flutter/ui/cart/checkout_page.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ProductDetailsPage extends StatefulWidget {
  const ProductDetailsPage({super.key});

  @override
  State<ProductDetailsPage> createState() => _ProductDetailsPageState();
}

class _ProductDetailsPageState extends State<ProductDetailsPage> {
  int? _productId;
  late Future<Product?> _productFuture;
  bool _initialized = false;
  int selectedQuantity = 1;
  OverlayEntry? _overlayEntry;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_initialized) return;
    _initialized = true;

    final args = ModalRoute.of(context)?.settings.arguments;
    if (args is int) {
      _productId = args;
      _productFuture = ProductRepository().getById(_productId!);
    }
  }

  void _showAddToCartSuccess() {
    // Đảm bảo xóa overlay cũ nếu có
    _removeOverlay();

    // Tính toán vị trí hiển thị
    final bottomPadding = MediaQuery.of(context).padding.bottom;
    const buyNowRowHeight = 80.0; // Chiều cao ước lượng của BuyNowRow
    final totalBottomSpace = buyNowRowHeight + bottomPadding;

    // Tạo overlay mới
    _overlayEntry = OverlayEntry(
      builder: (context) => Positioned(
        bottom: totalBottomSpace + 16, // Cách bottom navigation 16px
        left: 20,
        right: 20,
        child: Material(
          elevation: 6,
          borderRadius: BorderRadius.circular(10),
          color: AppColors.primary,
          child: InkWell(
            onTap: () {
              _removeOverlay();
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const CartPage()),
              );
            },
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('Đã thêm vào giỏ hàng',
                      style: TextStyle(color: Colors.white)),
                  TextButton(
                    onPressed: () {
                      _removeOverlay();
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const CartPage()),
                      );
                    },
                    child: const Text('Vào giỏ',
                        style: TextStyle(color: Colors.white)),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );

    // Hiển thị overlay
    Overlay.of(context).insert(_overlayEntry!);

    // Tự động ẩn sau 5 giây
    Future.delayed(const Duration(seconds: 5), () {
      _removeOverlay();
    });
  }

  void _removeOverlay() {
    if (_overlayEntry != null) {
      _overlayEntry!.remove();
      _overlayEntry = null;
    }
  }

  @override
  void dispose() {
    _removeOverlay();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_productId == null) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    return FutureBuilder<Product?>(
      future: _productFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(body: Center(child: CircularProgressIndicator()));
        }

        if (snapshot.hasError || snapshot.data == null) {
          return Scaffold(
            body: Center(
              child: Text(snapshot.error?.toString() ?? "Không tìm thấy sản phẩm"),
            ),
          );
        }

        final product = snapshot.data!;
        return Scaffold(
          resizeToAvoidBottomInset: false,
          appBar: AppBar(
            centerTitle: true,
            leading: const AppBackButton(),
            title: const Text(
              'Chi tiết sản phẩm',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          body: SingleChildScrollView(
            child: Column(
              children: [
                ProductImagesSlider(
                  images: [
                    ApiConstants.sourceImage + (product.image ?? 'uploads/products/default.png'),
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.all(AppDefaults.padding),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(product.name,
                          style: Theme.of(context)
                              .textTheme
                              .titleLarge
                              ?.copyWith(fontWeight: FontWeight.bold)),
                      const SizedBox(height: 8),
                      Text('Cân nặng: ${product.weight}gm'),
                      const SizedBox(height: 12),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          if (product.brandName != null)
                            Expanded(
                              child: Row(
                                children: [
                                  const Text('Thương hiệu: ',
                                      style: TextStyle(fontWeight: FontWeight.bold)),
                                  Flexible(
                                    child: Text(product.brandName!, overflow: TextOverflow.ellipsis),
                                  ),
                                ],
                              ),
                            ),
                          if (product.categoryTitle != null)
                            Expanded(
                              child: Row(
                                children: [
                                  const Text('Danh mục: ',
                                      style: TextStyle(fontWeight: FontWeight.bold)),
                                  Flexible(
                                    child: Text(product.categoryTitle!, overflow: TextOverflow.ellipsis),
                                  ),
                                ],
                              ),
                            ),
                        ],
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: AppDefaults.padding),
                  child: PriceAndQuantityRow(
                    currentPrice: product.price,
                    orginalPrice: product.salePrice > 0
                        ? product.price + product.salePrice
                        : product.price,
                    quantity: selectedQuantity,
                    onQuantityChanged: (qty) {
                      selectedQuantity = qty;
                    },
                  ),
                ),
                const SizedBox(height: 8),
                Padding(
                  padding: const EdgeInsets.all(AppDefaults.padding),
                  child: SizedBox(
                    width: double.infinity,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Mô tả',
                          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(product.description ?? 'Không có mô tả'),
                      ],
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: AppDefaults.padding),
                  child: Column(
                    children: [
                      const Divider(thickness: 0.1),
                      ReviewRowButton(totalStars: product.star),
                      const Divider(thickness: 0.1),
                    ],
                  ),
                ),
              ],
            ),
          ),
          bottomNavigationBar: SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppDefaults.padding),
              child: BuyNowRow(
                onBuyButtonTap: () async {
                  final prefs = await SharedPreferences.getInstance();
                  final token = prefs.getString('jwtToken');

                  if (token == null || token.isEmpty) {
                    if (!mounted) return;
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const LoginPage()),
                    );
                  } else {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const CheckoutPage()),
                    );
                  }
                },


                onCartButtonTap: () async {
                  await CartStorageHelper.addToCart(product, selectedQuantity);
                  if (!mounted) return;
                  _showAddToCartSuccess();
                },
              ),
            ),
          ),
        );
      },
    );
  }
}