import '../data/repository/user_repository.dart';

class UserController {
  final UserRepository _repo = UserRepository();

  Future<bool> login(String email, String password) async {
    final user = await _repo.login(email, password);
    return user != null;
  }
}