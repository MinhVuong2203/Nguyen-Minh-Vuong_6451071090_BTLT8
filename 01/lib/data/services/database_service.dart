import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'package:flutter/foundation.dart';

class DatabaseService {
  static Database? _database;

  static Future<Database> get database async {
    if (_database != null) return _database!;

    _database = await _initDatabase();
    return _database!;
  }

  static Future<Database> _initDatabase() async {
    String databasePath = await getDatabasesPath();
    String path = join(databasePath, 'product_manage_app.db');

    print('DATABASE PATH: $path');

    //  Reset DB mỗi lần chạy (chỉ khi debug)
    if (kDebugMode) {
      await deleteDatabase(path);
    }

    return await openDatabase(
      path,
      version: 1,
      onCreate: _onCreate,
    );
  }

  static Future<void> _onCreate(Database db, int version) async {


    //  Notes
    await db.execute('''
      CREATE TABLE notes (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        title TEXT,
        content TEXT
      )
    ''');

    //  Seed Notes
    await db.insert('notes', {
      'title': 'Ghi chú 1',
      'content': 'Nội dung ghi chú 1'
    });

    await db.insert('notes', {
      'title': 'Ghi chú 2',
      'content': 'Nội dung ghi chú 2'
    });
  }
}