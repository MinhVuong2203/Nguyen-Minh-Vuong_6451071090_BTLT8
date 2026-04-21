import '../data/models/task.dart';
import '../data/repository/task_repository.dart';

class TaskController {
  final repo = TaskRepository();

  Future<List<Task>> getTasks() => repo.getAll();

  Future<void> add(String title) {
    return repo.insert(Task(title: title, isDone: false));
  }

  Future<void> toggle(Task task) {
    return repo.update(
      Task(
        id: task.id,
        title: task.title,
        isDone: !task.isDone,
      ),
    );
  }

  Future<void> delete(int id) => repo.delete(id);

  Future<void> clear() => repo.clearAll();
}