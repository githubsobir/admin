import 'dart:developer';

import 'package:hive_flutter/hive_flutter.dart';
import 'package:injectable/injectable.dart';

class HiveService {
  static String boxName = 'asso';
  static String boxName2 = 'asso1';

  static Future<void> initializeHive() async {
    await Hive.initFlutter();
    await Hive.openBox(boxName); // Example box
    await Hive.openBox(boxName2); // Example box
  }
}

@lazySingleton
class HiveBoxes {
  static final _box = Hive.box(
    HiveService.boxName,
  ); // private singleton object for hive


  set userToken(String token) {
    try {
      _box.delete("userToken");
      _box.put("userToken", token);
    } catch (e) {
      log(e.toString());
    }
  }

  String get userToken {
    try {
      return _box.get("userToken");
    } catch (e) {
      log(e.toString());
      return "-1";
    }
  }


  set themeMode(String mode) {
    try {
      _box.delete("themeMode");
      _box.put("themeMode", mode);
    } catch (e) {
      log('Theme mode save error: $e');
    }
  }

  String get themeMode {
    try {
      return _box.get("themeMode", defaultValue: "system");
    } catch (e) {
      log('Theme mode get error: $e');
      return "system";
    }
  }

  // Clear theme data
  void clearThemeData() {
    try {
      _box.delete("themeMode");
    } catch (e) {
      log('Clear theme data error: $e');
    }
  }

}
