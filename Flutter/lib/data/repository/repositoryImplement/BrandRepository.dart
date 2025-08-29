import 'package:btl_flutter/data/model/brand.dart';
import 'package:btl_flutter/data/repository/RepositoryInterface/IBrandRepository.dart';
import 'package:btl_flutter/data/services/servicesImpl/BrandService.dart';
import 'package:btl_flutter/data/services/servicesInterface/i_brand_service.dart';


class BrandRepository implements IBrandRepository {
  final IBrandService _brandService;

  BrandRepository({IBrandService? brandService})
      : _brandService = brandService ?? BrandService();

  @override
  Future<List<Brand>> getAll() async {
    try {
      return await _brandService.getAll();
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<List<Brand>> search(String name) async {
    try {
      return await _brandService.search(name);
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<Brand?> getById(int id) {
    throw UnimplementedError();
  }

  @override
  Future<Brand?> add(Brand entity) {
    throw UnimplementedError();
  }

  @override
  Future<Brand?> update(int id, Brand entity) {
    throw UnimplementedError();
  }

  @override
  Future<bool> delete(int id) {
    throw UnimplementedError();
  }
}
