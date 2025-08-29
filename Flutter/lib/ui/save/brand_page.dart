import 'package:btl_flutter/data/enum/brand_status.dart';
import 'package:btl_flutter/data/model/brand.dart';
import 'package:btl_flutter/data/repository/repositoryImplement/brandRepository.dart';
import 'package:btl_flutter/data/services/api_constants.dart';
import 'package:btl_flutter/ui/save/components/brand_title.dart';
import 'package:btl_flutter/ui/save/components/list_brands.dart';
import 'package:btl_flutter/ui/save/components/product_by_id_brand.dart';

import 'package:flutter/material.dart';

class BrandPage extends StatelessWidget {
  const BrandPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        children: [
          const SizedBox(height: 32),
          Text(
            'Chọn một Thương hiệu',
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
              color: Colors.black,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),
          const Expanded(child: BrandsGrid()),
        ],
      ),
    );
  }
}
class BrandsGrid extends StatefulWidget {
  const BrandsGrid({super.key});

  @override
  State<BrandsGrid> createState() => _BrandsGridState();
}


class _BrandsGridState extends State<BrandsGrid> {
  late Future<List<Brand>> futureBrands;

  @override
  void initState() {
    super.initState();
    futureBrands = _loadBrands();
  }

  Future<List<Brand>> _loadBrands() async {
    final repo = BrandRepository();
    final brands = await repo.getAll();

    final limited = brands.take(11).toList();

    // ✅ Thêm "Others" (id = -1)
    limited.add(
      Brand(
        id: -1,
        name: "Others",
        description: "Hiển thị tất cả sản phẩm",
        image: "https://i.imgur.com/m65fusg.png",
        status: BrandStatus.active,
      ),
    );

    return limited;
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<Brand>>(
      future: futureBrands,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        } else if (snapshot.hasError) {
          return Center(child: Text('Lỗi: ${snapshot.error}'));
        } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
          return const Center(child: Text('Không có thương hiệu nào'));
        }

        final brands = snapshot.data!;

        return GridView.count(
          crossAxisCount: 3,
          padding: const EdgeInsets.all(8),
          children: brands.map((brand) {
            return BrandTile(
              imageLink: brand.id == -1
                  ? brand.image! // ảnh trực tiếp từ internet
                  : ApiConstants.sourceImage + (brand.image ?? ''),
              label: brand.name,
              onTap: () {
                if (brand.id == -1) {
                  // 👉 Mở trang hiển thị tất cả sản phẩm
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const AllBrandPage(),
                    ),
                  );
                } else {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => ProductByIdBrand(brand: brand),
                    ),
                  );
                }
              },
            );
          }).toList(),
        );
      },
    );
  }
}
