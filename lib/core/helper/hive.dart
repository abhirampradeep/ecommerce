import 'package:hive/hive.dart';

class HiveService {
  static const String boxName = 'myBox';

  Future<void> storeValue(String key, dynamic value) async {
    var box = await Hive.openBox(boxName);
    await box.put(key, value);
  }

  Future<dynamic> retrieveValue(String key) async {
    var box = await Hive.openBox(boxName);
    return box.get(key);
  }
}
