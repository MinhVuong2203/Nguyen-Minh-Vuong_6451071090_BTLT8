import 'package:flutter/material.dart';
import '../../controller/category_controller.dart';
import '../../controller/note_controller.dart';
import '../../data/models/category.dart';
import '../../data/models/note.dart';
import 'note_form_screen.dart';

class NoteListScreen extends StatefulWidget {
  @override
  State<NoteListScreen> createState() => _NoteListScreenState();
}

class _NoteListScreenState extends State<NoteListScreen> {
  final controller = NoteController();
  final categoryController = CategoryController();

  List<Note> notes = [];
  List<Category> categories = [];
  int? filterCategoryId;

  @override
  void initState() {
    super.initState();
    loadAll();
  }

  Future<void> loadAll() async {
    categories = await categoryController.getCategories();
    notes = await controller.getNotes(categoryId: filterCategoryId);
    setState(() {});
  }

  void goToForm([Note? note]) async {
    await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => NoteFormScreen(note: note)),
    );
    loadAll();
  }

  void delete(int id) async {
    await controller.delete(id);
    loadAll();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Notes')),
      body: Column(
        children: [
          DropdownButton<int>(
            hint: Text("Filter category"),
            value: filterCategoryId,
            items: categories.map((c) {
              return DropdownMenuItem(
                value: c.id,
                child: Text(c.name),
              );
            }).toList(),
            onChanged: (value) {
              setState(() {
                filterCategoryId = value;
              });
              loadAll();
            },
          ),
          Expanded(
            child: ListView.builder(
              itemCount: notes.length,
              itemBuilder: (_, i) {
                final note = notes[i];
                return ListTile(
                  title: Text(note.title),
                  subtitle: Text(
                      '${note.content} (${note.categoryName ?? ''})'),
                  onTap: () => goToForm(note),
                  trailing: IconButton(
                    icon: Icon(Icons.delete),
                    onPressed: () => delete(note.id!),
                  ),
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => goToForm(),
        child: Icon(Icons.add),
      ),
    );
  }
}