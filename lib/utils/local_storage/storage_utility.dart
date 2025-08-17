import 'package:get_storage/get_storage.dart';

class ExLocaStorage {
  static final ExLocaStorage _instance = ExLocaStorage();

  factory ExLocaStorage() {
    return _instance;
  }
  ExLocaStorage._internal();

  final _storage = GetStorage();

  //   Generic method to save data

  Future<void> saveData<T>(String key, T value) async {
    await _storage.write(key, value);
  }

  // Generic method to read data
  T? readData<T>(String key) {
    return _storage.read<T>(key);
  }

  // Generic method to remove date
  Future<void> removeData(String key) async {
    await _storage.remove(key);
  }

  //   clear all Data in Storage

  Future<void> clearAll() async {
    await _storage.erase();
  }
}
