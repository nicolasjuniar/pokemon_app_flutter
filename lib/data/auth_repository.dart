import 'local/auth_database.dart';
import 'models/user.dart';

class AuthRepository {
  final AuthDatabase _db = AuthDatabase();

  Future<void> register(String username, String password) async {
    await _db.register(User(username: username, password: password));
  }

  Future<User?> login(String username, String password) async {
    return _db.login(username, password);
  }
}
