import 'package:flutter/services.dart';
import 'package:sqflite/sqflite.dart';
import 'dart:convert';

import '../models/dictionary.dart';
import '../services/database_service.dart';

class DictionaryRepository {

  /// Load JSON lần đầu
  Future<void> loadFromJsonIfEmpty() async {
    final db = await DatabaseService.database;

    final count = Sqflite.firstIntValue(
      await db.rawQuery('SELECT COUNT(*) FROM dictionary'),
    );

    if (count != 0) return;

    final jsonString =
    await rootBundle.loadString('assets/dictionary.json');

    final List data = jsonDecode(jsonString);

    for (var item in data) {
      await db.insert(
        'dictionary',
        Dictionary.fromJson(item).toMap(),
      );
    }
  }

  ///  Search từ
  Future<List<Dictionary>> search(String keyword) async {
    final db = await DatabaseService.database;

    final result = await db.query(
      'dictionary',
      where: 'word LIKE ?',
      whereArgs: ['%$keyword%'],
    );

    return result.map((e) => Dictionary.fromMap(e)).toList();
  }
}