import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DatabaseHelper {
  static Database? _db;

  // Mở database
  static Future<Database> get database async {
    if (_db != null) return _db!;
    _db = await initDb();
    return _db!;
  }

  static Future<Database> initDb() async {
    String path = join(await getDatabasesPath(), 'user_database.db');
    return await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE users(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            username TEXT,
            password TEXT
          )
        ''');
        // Thêm tài khoản mặc định
        await db.insert('users', {'username': 'user', 'password': '1'});
      },
    );
  }

  // Kiểm tra đăng nhập
  static Future<bool> login(String username, String password) async {
    final db = await database;
    final res = await db.query(
      'users',
      where: 'username = ? AND password = ?',
      whereArgs: [username, password],
    );
    return res.isNotEmpty;
  }

  //ham them tai khoan
  static Future<void> insertUser(String username, String password) async {
    final db = await database;
    await db.insert('users', {
      'username': username,
      'password': password,
    });
  }

  // Kiểm tra trùng username
  static Future<bool> checkUserExists(String username) async {
    final db = await database;
    final res = await db.query(
      'users',
      where: 'username = ?',
      whereArgs: [username],
    );
    return res.isNotEmpty;
  }


}

