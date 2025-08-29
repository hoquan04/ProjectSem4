abstract class IType<T> {
  Future<List<T>> getAll();
  Future<T?> getById(int id);
  Future<T?> add(T entity);
  Future<T?> update(int id, T entity);
  Future<bool> delete(int id);

}
