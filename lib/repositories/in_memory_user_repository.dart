import '../models/user.dart';
import 'user_repository.dart';

class InMemoryUserRepository implements UserRepository {
  final List<UserModel> _users = <UserModel>[];

  @override
  Future<List<UserModel>> getUsers() async {
    return List<UserModel>.from(_users);
  }

  @override
  Future<UserModel> addUser(UserModel user) async {
    final nextId = _users.isEmpty
        ? 1
        : _users.map((u) => u.id).reduce((a, b) => a > b ? a : b) + 1;
    final saved = user.copyWith(id: nextId);
    _users.add(saved);
    return saved;
  }

  @override
  Future<void> updateUser(UserModel user) async {
    final index = _users.indexWhere((u) => u.id == user.id);
    if (index != -1) {
      _users[index] = user;
    }
  }

  @override
  Future<void> deleteUser(int id) async {
    _users.removeWhere((u) => u.id == id);
  }
}
