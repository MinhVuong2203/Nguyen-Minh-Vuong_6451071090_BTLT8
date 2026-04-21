import '../services/database_service.dart';
import '../models/expense.dart';

class ExpenseRepository {
  Future<List<Expense>> getAll() async {
    final db = await DatabaseService.database;

    final result = await db.rawQuery('''
      SELECT expenses.*, categories.name as category_name
      FROM expenses
      LEFT JOIN categories ON expenses.category_id = categories.id
      ORDER BY id DESC
    ''');

    return result.map((e) => Expense.fromMap(e)).toList();
  }

  Future<void> insert(Expense e) async {
    final db = await DatabaseService.database;
    await db.insert('expenses', e.toMap());
  }

  Future<void> update(Expense e) async {
    final db = await DatabaseService.database;
    await db.update(
      'expenses',
      e.toMap(),
      where: 'id = ?',
      whereArgs: [e.id],
    );
  }

  Future<void> delete(int id) async {
    final db = await DatabaseService.database;
    await db.delete('expenses', where: 'id = ?', whereArgs: [id]);
  }

  Future<double> getTotal() async {
    final db = await DatabaseService.database;

    final result = await db.rawQuery(
      'SELECT SUM(amount) as total FROM expenses',
    );

    return (result.first['total'] ?? 0) as double;
  }
}