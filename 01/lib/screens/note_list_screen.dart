import 'package:flutter/material.dart';
import '../../controller/note_controller.dart';
import '../../data/models/note.dart';
import 'note_form_screen.dart';

class NoteListScreen extends StatefulWidget {
  @override
  State<NoteListScreen> createState() => _NoteListScreenState();
}

class _NoteListScreenState extends State<NoteListScreen> {
  final controller = NoteController();
  List<Note> notes = [];

  @override
  void initState() {
    super.initState();
    loadNotes();
  }

  Future<void> loadNotes() async {
    notes = await controller.getNotes();
    setState(() {});
  }

  void goToForm([Note? note]) async {
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => NoteFormScreen(note: note),
      ),
    );
    loadNotes();
  }

  void delete(int id) async {
    await controller.delete(id);
    loadNotes();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Notes')),
      body: ListView.builder(
        itemCount: notes.length,
        itemBuilder: (_, i) {
          final note = notes[i];
          return ListTile(
            title: Text(note.title),
            subtitle: Text(note.content),
            onTap: () => goToForm(note),
            trailing: IconButton(
              icon: Icon(Icons.delete),
              onPressed: () => delete(note.id!),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => goToForm(),
        child: Icon(Icons.add),
      ),
    );
  }
}