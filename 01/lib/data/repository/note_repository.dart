import '../services/database_service.dart';
import '../models/note.dart';

class NoteRepository {
  Future<int> insert(Note note) async {
    final db = await DatabaseService.database;
    return await db.insert('notes', note.toMap());
  }

  Future<List<Note>> getAll() async {
    final db = await DatabaseService.database;
    final result = await db.query('notes', orderBy: 'id DESC');

    return result.map((e) => Note.fromMap(e)).toList();
  }

  Future<int> update(Note note) async {
    final db = await DatabaseService.database;
    return await db.update(
      'notes',
      note.toMap(),
      where: 'id = ?',
      whereArgs: [note.id],
    );
  }

  Future<int> delete(int id) async {
    final db = await DatabaseService.database;
    return await db.delete(
      'notes',
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}