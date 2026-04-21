import '../data/models/dictionary.dart';
import '../data/repository/dictionary_repository.dart';

class DictionaryController {
  final repo = DictionaryRepository();

  Future<void> init() => repo.loadFromJsonIfEmpty();

  Future<List<Dictionary>> search(String keyword) {
    return repo.search(keyword);
  }
}