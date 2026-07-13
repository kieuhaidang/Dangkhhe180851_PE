import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../models/user.dart';
import '../repositories/sqlite_user_repository.dart';
import '../repositories/user_repository.dart';

part 'user_view_model.g.dart';

class UserState {
  final List<UserModel> items;
  final bool isLoading;

  const UserState({
    this.items = const <UserModel>[],
    this.isLoading = false,
  });

  UserState copyWith({
    List<UserModel>? items,
    bool? isLoading,
  }) {
    return UserState(
      items: items ?? this.items,
      isLoading: isLoading ?? this.isLoading,
    );
  }
}

@riverpod
UserRepository userRepository(UserRepositoryRef ref) {
  return SqliteUserRepository();
}

@riverpod
class UserViewModel extends _$UserViewModel {
  @override
  UserState build() {
    _loadUsers();
    return const UserState(isLoading: true);
  }

  UserRepository get _repository => ref.read(userRepositoryProvider);

  Future<void> loadUsers() async {
    state = state.copyWith(isLoading: true);
    await _loadUsers();
  }

  Future<void> _loadUsers() async {
    // Không được ghi `state` trước lệnh `await` đầu tiên khi hàm này chạy
    // ngay trong build() — provider chưa được khởi tạo xong tại thời điểm đó.
    final items = await _repository.getUsers();
    state = state.copyWith(items: items, isLoading: false);
  }

  Future<void> addUser({
    required String fullName,
    required String email,
    required String avatar,
  }) async {
    final saved = await _repository.addUser(
      UserModel(id: 0, fullName: fullName, email: email, avatar: avatar),
    );
    state = state.copyWith(items: <UserModel>[...state.items, saved]);
  }

  Future<void> updateUser(UserModel user) async {
    await _repository.updateUser(user);
    state = state.copyWith(
      items: <UserModel>[
        for (final u in state.items) u.id == user.id ? user : u,
      ],
    );
  }

  Future<void> deleteUser(int id) async {
    await _repository.deleteUser(id);
    state = state.copyWith(
      items: <UserModel>[
        for (final u in state.items)
          if (u.id != id) u,
      ],
    );
  }
}
