
// import 'package:hive_ce/hive.dart';
import 'package:hive/hive.dart';
class HiveService {
  static late Box _box;

  static Future<void> init() async {
    _box = await Hive.openBox('authBox');
  }

  static Future<void> saveToken(String token) async {
    await _box.put('token', token);
  }

  static String? getToken() {
    return _box.get('token');
  }

  static Future<void> clearToken() async {
    await _box.delete('token');
  }
}
