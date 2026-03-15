abstract class BaseRepository<T> {
  Future<List<T>> getAll();
  Future<T?> getById(String id);
  Future<void> upsert(T item);
  Future<void> delete(String id);
}
