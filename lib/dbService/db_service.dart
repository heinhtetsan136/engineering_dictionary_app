import 'dart:io';
import 'dart:typed_data';
import 'package:engineering_dictionary/dbService/databaseModel/databaseModel.dart';
import 'package:flutter/services.dart';
import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart';

class DbService {
  static late Database db;
  final String _tableName = "engineers";
  static Future<void> init() async {
    final Directory directory =
        await getApplicationDocumentsDirectory();
    final File file = File(
      "${directory.path}/engineering.db",
    );
    if (!file.existsSync()) {
      ByteData byteData = await rootBundle.load(
        "assets/engineering .db",
      );
      ByteBuffer buffer = byteData.buffer;
      await file.writeAsBytes(
        buffer.asUint8List(
          byteData.offsetInBytes,
          byteData.lengthInBytes,
        ),
      );
    }
    db = await openDatabase(file.path);
  }

  Future<List<DatabaseModel>> search(
    String keyword, [
    int limit = 20,
  ]) async {
    final listOfMap = await db.rawQuery(
      'select * from $_tableName where eng Like ? limit ?',
      ["$keyword%", limit],
    );
    return listOfMap.map((e) {
      return DatabaseModel.fromJson(e);
    }).toList();
  }

  Future<int?> getFav(int id) async {
    final listOfMap = await db.rawQuery(
      "select favourite from $_tableName where id=?",
      [id],
    );
    if (listOfMap.isNotEmpty) {
      return listOfMap[0]["favourite"] as int?;
    }
    return null;
  }

  Future<int> updateFav(int id, int fav) async {
    final result = await db.rawUpdate(
      "update $_tableName set favourite=? where id=?",
      [fav, id],
    );
    return result;
  }

  Future<void> clearFav() async {
    final result = await db.rawQuery(
      'update $_tableName set favourite =0 where favourite=1',
    );
  }

  Future<List<DatabaseModel>> getAllFav() async {
    final listOfMap = await db.rawQuery(
      'select * from $_tableName where favourite=1',
    );
    return listOfMap.map((e) {
      return DatabaseModel.fromJson(e);
    }).toList();
  }
}
