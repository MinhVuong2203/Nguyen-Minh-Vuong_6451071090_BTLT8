import '../data/models/image.dart';
import '../data/repository/image_repository.dart';

class ImageController {
  final ImageRepository _repo = ImageRepository();

  Future<void> addImage(String path) async {
    await _repo.insertImage(path);
  }

  Future<List<ImageModel>> loadImages() async {
    return await _repo.getImages();
  }
}