
import 'package:btl_flutter/data/model/product.dart';
import 'package:btl_flutter/data/repository/RepositoryInterface/iproductRepository.dart';
import 'package:btl_flutter/data/services/servicesImpl/ProductImpl.dart';
import 'package:btl_flutter/data/services/servicesInterface/productInterface.dart';

class ProductRepository implements IProductRepository {
  final IProductService _productService;

  ProductRepository({IProductService? productService})
      : _productService = productService ?? ProductService();

  @override
  Future<List<Product>> getAll() async {
    try {
      return await _productService.getAll();
    } catch (e) {
      // Add any repository-level handling here (e.g., caching, logging)
      rethrow;
    }
  }

  @override
  Future<Product?> getById(int id) async {
    try {
      return await _productService.getById(id);
    } catch (e) {
      // Add any repository-level handling here
      rethrow;
    }
  }

  @override
  Future<Product?> add(Product entity) async {
    try {
      return await _productService.add(entity);
    } catch (e) {
      // Add any repository-level handling here
      rethrow;
    }
  }

  @override
  Future<Product?> update(int id, Product entity) async {
    try {
      return await _productService.update(id, entity);
    } catch (e) {
      // Add any repository-level handling here
      rethrow;
    }
  }

  @override
  Future<bool> delete(int id) async {
    try {
      return await _productService.delete(id);
    } catch (e) {
      // Add any repository-level handling here
      rethrow;
    }
  }


  @override
  Future<List<Product>> search(String keyword) async {
    try {
      return await _productService.search(keyword);
    } catch (e) {
      rethrow;
    }
  }


  @override
  Future<List<Product>> getByCategoryId(int categoryId) async {
    try {
      return await _productService.getByCategoryId(categoryId);
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<List<Product>> getByBrandId(int brandId) async {
    try {
      return await _productService.getByBrandId(brandId);
    } catch (e) {
      rethrow;
    }
  }

}