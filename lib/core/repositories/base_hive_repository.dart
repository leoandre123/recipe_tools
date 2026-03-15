import 'package:hive_flutter/hive_flutter.dart';
import 'package:recipe_tools/core/models/base_entity.dart';
import 'package:recipe_tools/core/repositories/base_repository.dart';

abstract class BaseHiveRepository<T extends BaseEntity, H extends HiveObject>
    implements BaseRepository<T> {
  String get boxName;

  T fromHive(H hive);
  H toHive(T item);

  Future<Box<H>> _getBox() => Hive.openBox<H>(boxName);

  @override
  Future<void> delete(String id) async {
    final box = await _getBox();
    await box.delete(id);
  }

  @override
  Future<List<T>> getAll() async {
    final box = await Hive.openBox<H>(boxName);
    return box.values.map(fromHive).toList();
  }

  @override
  Future<T?> getById(String id) async {
    final box = await _getBox();
    var h = box.get(id);
    return h == null ? null : fromHive(h);
  }

  @override
  Future<void> upsert(T item) async {
    final box = await _getBox();
    await box.put(item.id, toHive(item));
  }
}
