import 'package:shared_preferences/shared_preferences.dart';

class Storage {
  static Future<void> saveNama(String nama) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.setString('nama', nama);
  }

  static Future<String> loadNama() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getString('nama') ?? "";
  }
}

