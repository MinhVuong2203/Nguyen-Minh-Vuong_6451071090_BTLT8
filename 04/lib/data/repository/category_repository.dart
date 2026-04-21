import 'package:sqflite/sqflite.dart';

import '../models/category.dart';
import '../services/database_service.dart';

class CategoryRepository {
  Future<List<Category>> getAll() async {
    final db = await DatabaseService.database;
    final result = await db.query('categories');

    return result.map((e) => Category.fromMap(e)).toList();
  }
  Future<int> insert(Category category) async {
    final db = await DatabaseService.database;

    return await db.insert(
      'categories',
      category.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<void> delete(int id) async {
    final db = await DatabaseService.database;
    await db.delete('categories', where: 'id = ?', whereArgs: [id]);
  }

  Future<void> update(Category category) async {
    final db = await DatabaseService.database;
    await db.update(
      'categories',
      category.toMap(),
      where: 'id = ?',
      whereArgs: [category.id],
    );
  }
}