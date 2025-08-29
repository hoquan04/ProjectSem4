import 'package:btl_flutter/data/model/brand.dart';
import 'package:btl_flutter/data/services/servicesInterface/i_type.dart';

abstract interface class IBrandService implements IType<Brand> {
  Future<List<Brand>> search(String name);
}
