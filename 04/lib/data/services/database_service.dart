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
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, 'expense_app.db');

    print('DATABASE PATH: $path');

    // Reset DB mỗi lần chạy khi debug
    if (kDebugMode) {
      await deleteDatabase(path);
    }

    return await openDatabase(
      path,
      version: 1,
      onConfigure: (db) async {
        //  BẮT BUỘC để dùng foreign key trong SQLite
        await db.execute('PRAGMA foreign_keys = ON');
      },
      onCreate: _onCreate,
    );
  }

  static Future<void> _onCreate(Database db, int version) async {
    //  Categories
    await db.execute('''
      CREATE TABLE categories (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT NOT NULL
      )
    ''');

    //  Expenses
    await db.execute('''
      CREATE TABLE expenses (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        amount REAL NOT NULL,
        note TEXT,
        category_id INTEGER NOT NULL,
        FOREIGN KEY(category_id) REFERENCES categories(id)
          ON DELETE CASCADE
          ON UPDATE CASCADE
      )
    ''');

    // Seed Categories
    await db.insert('categories', {'name': 'Ăn uống'});
    await db.insert('categories', {'name': 'Di chuyển'});
    await db.insert('categories', {'name': 'Giải trí'});
    await db.insert('categories', {'name': 'Mua sắm'});

    //  Seed Expenses (optional)
    await db.insert('expenses', {
      'amount': 50000,
      'note': 'Ăn sáng',
      'category_id': 1,
    });

    await db.insert('expenses', {
      'amount': 120000,
      'note': 'Đổ xăng',
      'category_id': 2,
    });
  }
}