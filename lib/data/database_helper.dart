import 'package:flutter/foundation.dart';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class DatabaseHelper {
  DatabaseHelper._internal();

  static final DatabaseHelper instance = DatabaseHelper._internal();

  static const String tableUsers = 'users';
  static const String columnId = 'id';
  static const String columnFullName = 'fullName';
  static const String columnEmail = 'email';
  static const String columnAvatar = 'avatar';

  Database? _database;

  Future<Database> get database async {
    final existing = _database;
    if (existing != null) return existing;
    final db = await _initDatabase();
    _database = db;
    return db;
  }

  Future<Database> _initDatabase() async {
    // Trên web không có filesystem thật (SQLite chạy trên IndexedDB qua
    // sqflite_common_ffi_web) nên getDatabasesPath() không được hỗ trợ —
    // chỉ dùng tên database, không ghép đường dẫn thư mục.
    final path = kIsWeb
        ? 'user_manager.db'
        : join(await getDatabasesPath(), 'user_manager.db');
    return openDatabase(
      path,
      version: 1,
      onCreate: (db, version) {
        return db.execute('''
          CREATE TABLE $tableUsers (
            $columnId INTEGER PRIMARY KEY AUTOINCREMENT,
            $columnFullName TEXT NOT NULL,
            $columnEmail TEXT NOT NULL,
            $columnAvatar TEXT NOT NULL
          )
        ''');
      },
    );
  }
}
