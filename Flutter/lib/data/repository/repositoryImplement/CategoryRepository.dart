// category_repository.dart
import 'package:btl_flutter/data/model/category.dart';
import 'package:btl_flutter/data/repository/RepositoryInterface/ICategoryRepository.dart';
import 'package:btl_flutter/data/services/servicesImpl/CategoryService.dart';
import 'package:btl_flutter/data/services/servicesInterface/ICategoryService.dart';


class CategoryRepository implements ICategoryRepository {
  final ICategoryService _categoryService;

  CategoryRepository({ICategoryService? categoryService})
      : _categoryService = categoryService ?? CategoryService();

  @override
  Future<List<Category>> getAll() async {
    try {
      return await _categoryService.getAll();
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<Category?> getById(int id) {
    throw UnimplementedError();
  }

  @override
  Future<Category?> add(Category entity) {
    throw UnimplementedError();
  }

  @override
  Future<Category?> update(int id, Category entity) {
    throw UnimplementedError();
  }

  @override
  Future<bool> delete(int id) {
    throw UnimplementedError();
  }
}
