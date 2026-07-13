import '../data/database_helper.dart';
import '../models/user.dart';
import 'user_repository.dart';

class SqliteUserRepository implements UserRepository {
  SqliteUserRepository({DatabaseHelper? databaseHelper})
      : _databaseHelper = databaseHelper ?? DatabaseHelper.instance;

  final DatabaseHelper _databaseHelper;

  @override
  Future<List<UserModel>> getUsers() async {
    final db = await _databaseHelper.database;
    final rows = await db.query(
      DatabaseHelper.tableUsers,
      orderBy: '${DatabaseHelper.columnId} ASC',
    );
    return rows.map(UserModel.fromMap).toList();
  }

  @override
  Future<UserModel> addUser(UserModel user) async {
    final db = await _databaseHelper.database;
    final map = user.toMap()..remove(DatabaseHelper.columnId);
    final id = await db.insert(DatabaseHelper.tableUsers, map);
    return user.copyWith(id: id);
  }

  @override
  Future<void> updateUser(UserModel user) async {
    final db = await _databaseHelper.database;
    await db.update(
      DatabaseHelper.tableUsers,
      user.toMap()..remove(DatabaseHelper.columnId),
      where: '${DatabaseHelper.columnId} = ?',
      whereArgs: <Object?>[user.id],
    );
  }

  @override
  Future<void> deleteUser(int id) async {
    final db = await _databaseHelper.database;
    await db.delete(
      DatabaseHelper.tableUsers,
      where: '${DatabaseHelper.columnId} = ?',
      whereArgs: <Object?>[id],
    );
  }
}
