import 'package:btl_flutter/data/model/product.dart';
import 'package:btl_flutter/data/services/servicesInterface/i_type.dart';

abstract interface class IProductService implements IType<Product> {
  Future<List<Product>> search(String keyword);
  Future<List<Product>> getByCategoryId(int categoryId);
  Future<List<Product>> getByBrandId(int brandId);
}

