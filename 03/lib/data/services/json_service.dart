import 'dart:convert';
import 'dart:io';
import 'package:path_provider/path_provider.dart';

import '../models/task.dart';

class JsonService {
  Future<String> export(List<Task> tasks) async {
    final dir = await getApplicationDocumentsDirectory();
    final file = File('${dir.path}/tasks.json');

    final jsonData = tasks.map((e) => e.toJson()).toList();

    await file.writeAsString(jsonEncode(jsonData));

    return file.path;
  }

  Future<List<Task>> import() async {
    final dir = await getApplicationDocumentsDirectory();
    final file = File('${dir.path}/tasks.json');

    if (!file.existsSync()) return [];

    final content = await file.readAsString();
    final List data = jsonDecode(content);

    return data.map((e) => Task.fromJson(e)).toList();
  }
}