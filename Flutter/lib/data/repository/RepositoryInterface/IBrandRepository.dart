import 'package:btl_flutter/data/model/brand.dart';
import 'package:btl_flutter/data/repository/r_type.dart';

abstract interface class IBrandRepository implements RType<Brand> {
  Future<List<Brand>> search(String name);
}
