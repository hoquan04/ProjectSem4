import 'package:btl_flutter/core/constants/constants.dart';
import 'package:btl_flutter/data/model/product.dart';
import 'package:btl_flutter/data/services/api_constants.dart';
import 'package:btl_flutter/ui/home/product_details_page.dart';
import 'package:flutter/material.dart';

class ProductTileSquare extends StatelessWidget {
  const ProductTileSquare({
    super.key,
    required this.data,
  });

  final Product data;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppDefaults.padding / 2),
      child: Material(
        borderRadius: AppDefaults.borderRadius,
        color: AppColors.scaffoldBackground,
        child: InkWell(
          borderRadius: AppDefaults.borderRadius,
          // onTap: () => Navigator.of(context, rootNavigator: true).pushNamed(
          //   AppRoutes.productDetails,
          //   arguments: int.tryParse(data.id.toString()),
          // ),
          onTap: () {
            Navigator.of(context, rootNavigator: true).push(
              MaterialPageRoute(
                builder: (_) => const ProductDetailsPage(),
                settings: RouteSettings(arguments: data.id), // truyền id
              ),
            );
          },


          child: Container(
            width: 176,
            height: 296,
            padding: const EdgeInsets.all(AppDefaults.padding),
            decoration: BoxDecoration(
              border: Border.all(width: 0.1, color: AppColors.placeholder),
              borderRadius: AppDefaults.borderRadius,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.all(AppDefaults.padding / 2),
                  child: AspectRatio(
                    aspectRatio: 1 / 1,
                    child: Image.network(
                      ApiConstants.sourceImage + (data.image ?? 'uploads/products/default.png'),
                      fit: BoxFit.contain,
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  data.name,
                  style: Theme.of(context)
                      .textTheme
                      .titleMedium
                      ?.copyWith(color: Colors.black),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 12),
                Text(
                  data.weight.toString()+' gm',
                ),
                const SizedBox(height: 4),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    /// Giá hiện tại
                    Expanded(
                      flex: 1,
                      child: Text(
                        '${data.price}đ',
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          color: Colors.black,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    const SizedBox(width: 8),

                    /// Giá gạch ngang nếu có sale
                    if (data.salePrice > 0)
                      Expanded(
                        flex: 1,
                        child: Text(
                          '${data.price + data.salePrice}đ',
                          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            decoration: TextDecoration.lineThrough,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                  ],
                )

              ],
            ),
          ),
        ),
      ),
    );
  }
}
