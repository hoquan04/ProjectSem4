import 'package:btl_flutter/data/model/product.dart';
import 'package:btl_flutter/data/repository/r_type.dart';


abstract interface class IProductRepository implements RType<Product> {
  Future<List<Product>> search(String keyword);
  Future<List<Product>> getByCategoryId(int categoryId);
  Future<List<Product>> getByBrandId(int brandId);
}

