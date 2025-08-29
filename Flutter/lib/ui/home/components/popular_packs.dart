import 'package:btl_flutter/core/components/bundle_tile_square.dart';
import 'package:btl_flutter/core/components/title_and_action_button.dart';
import 'package:btl_flutter/core/constants/app_defaults.dart';
import 'package:btl_flutter/data/model/product.dart';
import 'package:btl_flutter/data/repository/repositoryImplement/productRepository.dart';
import 'package:btl_flutter/ui/home/new_item_page.dart';
import 'package:flutter/material.dart';

class PopularPacks extends StatefulWidget {
  const PopularPacks({super.key});

  @override
  State<PopularPacks> createState() => _PopularPacksState();
}

class _PopularPacksState extends State<PopularPacks> {
  late Future<List<Product>> _futurePopularProducts;

  @override
  void initState() {
    super.initState();
    _futurePopularProducts = ProductRepository().getAll();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TitleAndActionButton(
          title: 'Sản phẩm 5 sao',
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const NewItemsPage()),
          )
        ),
        FutureBuilder<List<Product>>(
          future: _futurePopularProducts,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const SizedBox(
                height: 150,
                child: Center(child: CircularProgressIndicator()),
              );
            }

            if (snapshot.hasError) {
              return const Padding(
                padding: EdgeInsets.all(16),
                child: Text('Không thể tải sản phẩm 5 sao.'),
              );
            }

            final popularProducts = (snapshot.data ?? [])
                .where((product) => product.star > 4)
                .toList();

            if (popularProducts.isEmpty) {
              return const Padding(
                padding: EdgeInsets.all(16),
                child: Text('Không có sản phẩm 5 sao.'),
              );
            }

            return SizedBox(
              height: 250,
              child: ListView.builder(
                padding: const EdgeInsets.only(left: AppDefaults.padding),
                scrollDirection: Axis.horizontal,
                itemCount: popularProducts.length,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.only(right: AppDefaults.padding),
                    child: BundleTileSquare(data: popularProducts[index]),
                  );
                },
              ),
            );
          },
        ),
      ],
    );
  }
}


