import 'package:nguyen_minh_vuong_storage/data/models/image.dart';
import 'package:nguyen_minh_vuong_storage/data/services/database_service.dart';

class ImageRepository {
  final DatabaseService _dbService = DatabaseService();

  Future<void> insertImage(String path) async {
    final db = await _dbService.db;

    await db.insert('image', {
      'path': path
    });
  }

  Future<List<ImageModel>> getImages() async {
    final db = await _dbService.db;
    final rs = await db.query('image');

    return rs.map((e) => ImageModel.fromMap(e))
        .toList();
  }

}
