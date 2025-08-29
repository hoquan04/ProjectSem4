import 'package:flutter/material.dart';
import '../../../core/components/app_back_button.dart';
import '../../../core/components/product_tile_square.dart';
import '../../../core/constants/constants.dart';
import 'package:btl_flutter/data/model/brand.dart';
import 'package:btl_flutter/data/model/product.dart';
import 'package:btl_flutter/data/repository/repositoryImplement/productRepository.dart';

class ProductByIdBrand extends StatefulWidget {
  final Brand brand;
  const ProductByIdBrand({super.key, required this.brand});

  @override
  State<ProductByIdBrand> createState() => _ProductByIdBrandState();
}

class _ProductByIdBrandState extends State<ProductByIdBrand> {
  late Future<List<Product>> _futureProducts;

  @override
  void initState() {
    super.initState();
    _futureProducts = ProductRepository().getByBrandId(widget.brand.id!);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.brand.name),
        leading: const AppBackButton(),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppDefaults.padding),
          child: FutureBuilder<List<Product>>(
            future: _futureProducts,
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(child: CircularProgressIndicator());
              }

              if (snapshot.hasError) {
                return Center(child: Text('Lỗi: ${snapshot.error}'));
              }

              final products = snapshot.data;

              if (products == null || products.isEmpty) {
                return const Center(child: Text('Không có sản phẩm nào.'));
              }

              return GridView.builder(
                padding: const EdgeInsets.only(top: AppDefaults.padding),
                gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                  maxCrossAxisExtent: 200,
                  childAspectRatio: 0.64,
                  mainAxisSpacing: 16,
                  crossAxisSpacing: 16,
                ),
                itemCount: products.length,
                itemBuilder: (context, index) {
                  return ProductTileSquare(data: products[index]);
                },
              );
            },
          ),
        ),
      ),
    );
  }
}
