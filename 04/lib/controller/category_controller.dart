import '../data/models/category.dart';
import '../data/repository/category_repository.dart';

class CategoryController {
  final CategoryRepository _repo = CategoryRepository();

  ///  Lấy toàn bộ danh mục
  Future<List<Category>> getCategories() async {
    return await _repo.getAll();
  }

  ///  Thêm danh mục mới
  Future<void> addCategory(String name) async {
    if (name.trim().isEmpty) return;

    final category = Category(name: name.trim());
    await _repo.insert(category);
  }

  /// Xóa danh mục
  Future<void> deleteCategory(int id) async {
    await _repo.delete(id);
  }

  ///  Cập nhật danh mục
  Future<void> updateCategory(Category category) async {
    if (category.id == null) return;

    await _repo.update(category);
  }
}