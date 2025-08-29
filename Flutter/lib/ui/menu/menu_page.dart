
import 'package:btl_flutter/data/enum/CategoryStatus.dart';
import 'package:btl_flutter/data/model/category.dart';
import 'package:btl_flutter/data/repository/repositoryImplement/CategoryRepository.dart';
import 'package:btl_flutter/data/services/api_constants.dart';
import 'package:btl_flutter/ui/menu/category_page.dart';
import 'package:btl_flutter/ui/menu/components/category_tile.dart';
import 'package:btl_flutter/ui/menu/components/product_by_id_category.dart';
import 'package:flutter/material.dart';

class MenuPage extends StatelessWidget {
  const MenuPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        children: [
          const SizedBox(height: 32),
          Text(
            'Chọn một danh mục',
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
              color: Colors.black,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),
          const Expanded(child: CateogoriesGrid()),
        ],
      ),
    );
  }
}

class CateogoriesGrid extends StatefulWidget {
  const CateogoriesGrid({super.key});

  @override
  State<CateogoriesGrid> createState() => _CateogoriesGridState();
}

class _CateogoriesGridState extends State<CateogoriesGrid> {
  late Future<List<Category>> futureCategories;

  @override
  void initState() {
    super.initState();
    futureCategories = _loadCategories();
  }

  Future<List<Category>> _loadCategories() async {
    final repo = CategoryRepository();
    final categories = await repo.getAll();

    // Lấy tối đa 11 danh mục đầu
    final limited = categories.take(11).toList();

    // Thêm danh mục Others cuối cùng (id = -1)
    limited.add(
      Category(
        id: -1,
        title: "Others",
        image: "https://i.imgur.com/m65fusg.png",
        status: CategoryStatus.active,
      ),
    );

    return limited;
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<Category>>(
      future: futureCategories,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        } else if (snapshot.hasError) {
          return Center(child: Text('Lỗi: ${snapshot.error}'));
        } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
          return const Center(child: Text('Không có danh mục nào'));
        }

        final categories = snapshot.data!;

        return GridView.count(
          crossAxisCount: 3,
          padding: const EdgeInsets.all(8),
          children: categories.map((cat) {
            return CategoryTile(
              imageLink: cat.id == -1
                  ? cat.image! // dùng nguyên ảnh từ internet
                  : ApiConstants.sourceImage + (cat.image ?? ''),

              label: cat.title,
              onTap: () {
                if (cat.id == -1) {
                  // Mở trang hiển thị tất cả sản phẩm
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const CategoryProductPage(), // Gọi không có category
                    ),
                  );
                } else {
                  Navigator.push(
                    context,
                    MaterialPageRoute(

                      builder: (_) => ProductByIdCategory(category: cat), // ✅ truyền đúng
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
