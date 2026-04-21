import 'package:flutter/material.dart';
import '../../controller/task_controller.dart';
import '../../data/models/task.dart';
import '../../data/services/json_service.dart';

class TaskScreen extends StatefulWidget {
  @override
  State<TaskScreen> createState() => _TaskScreenState();
}

class _TaskScreenState extends State<TaskScreen> {
  final controller = TaskController();
  final jsonService = JsonService();

  List<Task> tasks = [];
  final inputController = TextEditingController();

  @override
  void initState() {
    super.initState();
    load();
  }

  Future<void> load() async {
    tasks = await controller.getTasks();
    setState(() {});
  }

  void add() async {
    if (inputController.text.isEmpty) return;
    await controller.add(inputController.text);
    inputController.clear();
    load();
  }

  void toggle(Task t) async {
    await controller.toggle(t);
    load();
  }

  void delete(int id) async {
    await controller.delete(id);
    load();
  }

  void exportJson() async {
    final path = await jsonService.export(tasks);
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text('Saved: $path')));
  }

  void importJson() async {
    final data = await jsonService.import();

    await controller.clear();

    for (var t in data) {
      await controller.add(t.title);
    }

    load();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('To-do List')),
      body: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: inputController,
                  decoration: InputDecoration(hintText: 'Nhập task'),
                ),
              ),
              IconButton(
                icon: Icon(Icons.add),
                onPressed: add,
              )
            ],
          ),
          Row(
            children: [
              ElevatedButton(onPressed: exportJson, child: Text('Export')),
              SizedBox(width: 10),
              ElevatedButton(onPressed: importJson, child: Text('Import')),
            ],
          ),
          Expanded(
            child: ListView.builder(
              itemCount: tasks.length,
              itemBuilder: (_, i) {
                final t = tasks[i];
                return CheckboxListTile(
                  value: t.isDone,
                  title: Text(t.title),
                  onChanged: (_) => toggle(t),
                  secondary: IconButton(
                    icon: Icon(Icons.delete),
                    onPressed: () => delete(t.id!),
                  ),
                );
              },
            ),
          )
        ],
      ),
    );
  }
}