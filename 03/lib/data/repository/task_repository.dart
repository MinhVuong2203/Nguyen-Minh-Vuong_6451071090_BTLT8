import '../models/task.dart';
import '../services/database_service.dart';

class TaskRepository {
  Future<List<Task>> getAll() async {
    final db = await DatabaseService.database;
    final result = await db.query('tasks');

    return result.map((e) => Task.fromMap(e)).toList();
  }

  Future<void> insert(Task task) async {
    final db = await DatabaseService.database;
    await db.insert('tasks', task.toMap());
  }

  Future<void> update(Task task) async {
    final db = await DatabaseService.database;
    await db.update(
      'tasks',
      task.toMap(),
      where: 'id = ?',
      whereArgs: [task.id],
    );
  }

  Future<void> delete(int id) async {
    final db = await DatabaseService.database;
    await db.delete('tasks', where: 'id = ?', whereArgs: [id]);
  }

  Future<void> clearAll() async {
    final db = await DatabaseService.database;
    await db.delete('tasks');
  }
}