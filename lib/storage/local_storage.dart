import 'dart:convert';
import 'dart:io';
import 'package:path_provider/path_provider.dart';

class LocalStorage {
  static Future<File> _getFile() async {
    final dir = await getApplicationDocumentsDirectory();
    return File('${dir.path}/mixue_data.json');
  }

  static Future<Map<String, dynamic>> readData() async {
    final file = await _getFile();

    if (!(await file.exists())) {
      await file.writeAsString(jsonEncode({
        "users": [
          {
            "username": "admin",
            "password": "admin123",
            "role": "admin"
          }
        ],
        "queue": []
      }));
    }

    String data = await file.readAsString();
    return jsonDecode(data);
  }

  static Future<void> writeData(Map<String, dynamic> data) async {
    final file = await _getFile();
    await file.writeAsString(jsonEncode(data));
  }

  static Future<void> addUser(String username, String password) async {
    final data = await readData();
    data["users"].add({
      "username": username,
      "password": password,
      "role": "pelanggan"
    });
    await writeData(data);
  }

  static Future<void> addQueue(Map newQueue) async {
    final data = await readData();
    data["queue"].add(newQueue);
    await writeData(data);
  }

  static Future<void> updateQueueStatus(String number, String status) async {
    final data = await readData();
    final queueList = data["queue"];

    for (var item in queueList) {
      if (item["number"] == number) {
        item["status"] = status;
        break;
      }
    }

    await writeData(data);
  }

  static Future<List<dynamic>> getUsers() async {
    final data = await readData();
    return data["users"];
  }

  static Future<List<dynamic>> getQueue() async {
    final data = await readData();
    return data["queue"];
  }
}
