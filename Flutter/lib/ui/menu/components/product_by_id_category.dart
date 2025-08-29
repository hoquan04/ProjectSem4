import 'package:btl_flutter/data/model/product.dart';
import 'package:btl_flutter/data/repository/repositoryImplement/productRepository.dart';
import 'package:flutter/material.dart';

import '../../../core/components/app_back_button.dart';
import '../../../core/components/product_tile_square.dart';
import '../../../core/constants/constants.dart';
import 'package:btl_flutter/data/model/category.dart';

class ProductByIdCategory extends StatefulWidget {
  final Category category;
  const ProductByIdCategory({super.key, required this.category});

  @override
  State<ProductByIdCategory> createState() => _ProductByIdCategoryState();
}

class _ProductByIdCategoryState extends State<ProductByIdCategory> {
  late Future<List<Product>> _futureProducts;

  @override
  void initState() {
    super.initState();
    _futureProducts = ProductRepository().getByCategoryId(widget.category.id!);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.category.title),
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
