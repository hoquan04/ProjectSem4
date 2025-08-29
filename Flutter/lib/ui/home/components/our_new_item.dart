import 'package:btl_flutter/core/components/product_tile_square.dart';
import 'package:btl_flutter/core/components/title_and_action_button.dart';
import 'package:btl_flutter/core/constants/constants.dart';
import 'package:btl_flutter/data/model/product.dart';
import 'package:btl_flutter/data/repository/repositoryImplement/productRepository.dart';
import 'package:btl_flutter/ui/home/new_item_page.dart';
import 'package:flutter/material.dart';

class OurNewItem extends StatefulWidget {
  const OurNewItem({super.key});

  @override
  State<OurNewItem> createState() => _OurNewItemState();
}

class _OurNewItemState extends State<OurNewItem> {
  late Future<List<Product>> _futureProducts;

  @override
  void initState() {
    super.initState();
    _futureProducts = ProductRepository().getAll(); // Gọi API lấy dữ liệu
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TitleAndActionButton(
          title: 'Sản phẩm của chúng tôi',
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const NewItemsPage()),
          )
        ),
        FutureBuilder<List<Product>>(
          future: _futureProducts,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            } else if (snapshot.hasError) {
              return const Padding(
                padding: EdgeInsets.all(AppDefaults.padding),
                child: Text("Không thể tải sản phẩm"),
              );
            } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
              return const Padding(
                padding: EdgeInsets.all(AppDefaults.padding),
                child: Text("Không có sản phẩm nào"),
              );
            }

            final products = snapshot.data!;
            return SingleChildScrollView(
              padding: const EdgeInsets.only(left: AppDefaults.padding),
              scrollDirection: Axis.horizontal,
              child: Row(
                children: List.generate(
                  products.length,
                      (index) => ProductTileSquare(data: products[index]),
                ),
              ),
            );
          },
        ),
      ],
    );
  }
}
