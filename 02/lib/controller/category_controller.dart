import '../data/models/category.dart';
import '../data/repository/category_repository.dart';

class CategoryController {
  final repo = CategoryRepository();

  Future<List<Category>> getCategories() => repo.getAll();

  Future<void> addCategory(String name) {
    return repo.insert(Category(name: name));
  }
}