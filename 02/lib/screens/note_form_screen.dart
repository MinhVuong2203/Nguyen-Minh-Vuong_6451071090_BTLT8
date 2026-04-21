import 'package:flutter/material.dart';
import '../../controller/category_controller.dart';
import '../../controller/note_controller.dart';
import '../../data/models/category.dart';
import '../../data/models/note.dart';

class NoteFormScreen extends StatefulWidget {
  final Note? note;

  NoteFormScreen({this.note});

  @override
  State<NoteFormScreen> createState() => _NoteFormScreenState();
}

class _NoteFormScreenState extends State<NoteFormScreen> {
  final noteController = NoteController();
  final categoryController = CategoryController();

  final titleController = TextEditingController();
  final contentController = TextEditingController();

  List<Category> categories = [];
  int? selectedCategoryId;

  @override
  void initState() {
    super.initState();
    loadCategories();

    if (widget.note != null) {
      titleController.text = widget.note!.title;
      contentController.text = widget.note!.content;
      selectedCategoryId = widget.note!.categoryId;
    }
  }

  Future<void> loadCategories() async {
    categories = await categoryController.getCategories();
    setState(() {});
  }

  void save() async {
    if (selectedCategoryId == null) return;

    final note = Note(
      id: widget.note?.id,
      title: titleController.text,
      content: contentController.text,
      categoryId: selectedCategoryId!,
    );

    if (widget.note == null) {
      await noteController.add(note);
    } else {
      await noteController.update(note);
    }

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Note Form')),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: titleController,
              decoration: InputDecoration(labelText: 'Title'),
            ),
            TextField(
              controller: contentController,
              decoration: InputDecoration(labelText: 'Content'),
            ),
            DropdownButtonFormField<int>(
              value: selectedCategoryId,
              hint: Text("Chọn category"),
              items: categories.map((c) {
                return DropdownMenuItem(
                  value: c.id,
                  child: Text(c.name),
                );
              }).toList(),
              onChanged: (value) {
                setState(() {
                  selectedCategoryId = value;
                });
              },
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: save,
              child: Text('Save'),
            )
          ],
        ),
      ),
    );
  }
}