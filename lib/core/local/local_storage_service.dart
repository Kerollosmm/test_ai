import 'package:hive/hive.dart';

abstract class LocalStorageService {
  Future<void> init();
  Future<void> saveData<T>(String boxName, String key, T value);
  Future<T?> getData<T>(String boxName, String key);
  Future<void> deleteData(String boxName, String key);
  Future<List<T>> getAll<T>(String boxName);
}

class HiveLocalStorageService implements LocalStorageService {
  @override
  Future<void> init() async {
    // Hive initialization will happen in main.dart
  }

  @override
  Future<void> saveData<T>(String boxName, String key, T value) async {
    final box = await Hive.openBox<T>(boxName);
    await box.put(key, value);
  }

  @override
  Future<T?> getData<T>(String boxName, String key) async {
    final box = await Hive.openBox<T>(boxName);
    return box.get(key);
  }

  @override
  Future<void> deleteData(String boxName, String key) async {
    final box = await Hive.openBox(boxName);
    await box.delete(key);
  }

  @override
  Future<List<T>> getAll<T>(String boxName) async {
     final box = await Hive.openBox<T>(boxName);
     return box.values.toList();
  }
}
