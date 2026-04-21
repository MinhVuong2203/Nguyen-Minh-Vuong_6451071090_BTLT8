import '../data/models/note.dart';
import '../data/repository/note_repository.dart';

class NoteController {
  final repo = NoteRepository();

  Future<List<Note>> getNotes() => repo.getAll();

  Future<void> add(Note note) => repo.insert(note);

  Future<void> update(Note note) => repo.update(note);

  Future<void> delete(int id) => repo.delete(id);
}