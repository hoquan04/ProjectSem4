import 'package:btl_flutter/data/model/category.dart';
import 'package:btl_flutter/data/repository/repositoryImplement/CategoryRepository.dart';
import 'package:btl_flutter/data/services/api_constants.dart';
import 'package:btl_flutter/ui/menu/components/product_by_id_category.dart';
import 'package:flutter/material.dart';

import '../../core/components/app_back_button.dart';
import '../../core/constants/constants.dart';
import 'components/category_tile.dart';

class CategoryProductPage extends StatelessWidget {
  const CategoryProductPage({super.key});

  Future<List<Category>> fetchAllCategories() async {
    final repo = CategoryRepository();
    final allCategories = await repo.getAll();
    return allCategories;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("All Categories"),
        leading: const AppBackButton(),
      ),
      body: FutureBuilder<List<Category>>(
        future: fetchAllCategories(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text("Lỗi: ${snapshot.error}"));
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text("Không có danh mục nào"));
          }

          final categories = snapshot.data!;

          return GridView.count(
            crossAxisCount: 3,
            padding: const EdgeInsets.all(12),
            childAspectRatio: 0.8,
            children: categories.map((cat) {
              return CategoryTile(
                imageLink: ApiConstants.sourceImage + (cat.image ?? ''),
                label: cat.title,
                onTap: () {
                  // Điều hướng đến trang sản phẩm theo danh mục
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => ProductByIdCategory(category: cat),
                    ),
                  );
                },
              );
            }).toList(),
          );
        },
      ),
    );
  }
}
