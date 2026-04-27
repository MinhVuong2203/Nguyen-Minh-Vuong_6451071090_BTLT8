import 'package:nguyen_minh_vuong_storage/data/services/database_service.dart';

import '../models/user.dart';

class UserRepository {
  final DatabaseService _dbService = DatabaseService();

  Future<User?> login(String email, String password) async {
    final db = await _dbService.db;

    final result = await db.query(
      'users',
      where: 'email = ? AND password = ?',
      whereArgs: [email, password],
    );

    if (result.isNotEmpty) {
      return User.fromMap(result.first);
    }
    return null;
  }
}