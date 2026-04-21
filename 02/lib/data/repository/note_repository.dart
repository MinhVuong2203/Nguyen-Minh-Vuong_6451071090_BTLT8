import '../models/note.dart';
import '../services/database_service.dart';

class NoteRepository {
  Future<List<Note>> getAll({int? categoryId}) async {
    final db = await DatabaseService.database;

    String query = '''
      SELECT notes.*, categories.name as category_name
      FROM notes
      LEFT JOIN categories ON notes.category_id = categories.id
    ''';

    if (categoryId != null) {
      query += ' WHERE category_id = $categoryId';
    }

    final result = await db.rawQuery(query);

    return result.map((e) => Note.fromMap(e)).toList();
  }

  Future<void> insert(Note note) async {
    final db = await DatabaseService.database;
    await db.insert('notes', note.toMap());
  }

  Future<void> update(Note note) async {
    final db = await DatabaseService.database;
    await db.update(
      'notes',
      note.toMap(),
      where: 'id = ?',
      whereArgs: [note.id],
    );
  }

  Future<void> delete(int id) async {
    final db = await DatabaseService.database;
    await db.delete('notes', where: 'id = ?', whereArgs: [id]);
  }
}