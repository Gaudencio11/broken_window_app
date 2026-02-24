import 'package:app_report_city_problems/model/user_session.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
//import 'package:path_provider/path_provider.dart';


//Implement latter UserRole
class UserTokenDatabase {
  static final UserTokenDatabase _instance = UserTokenDatabase._internal();
  static Database? _database;

  UserTokenDatabase._internal();

  factory UserTokenDatabase() {
    return _instance;
  }

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    String path = join(await getDatabasesPath(), 'user_token.db');
    return await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE IF NOT EXISTS UserToken (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            userId INTEGER NOT NULL,
            token TEXT NOT NULL
          );
        ''');
      },
    );
  }

  Future<void> insertToken(UserSession userSession) async {
    final db = await database;
    await db.insert(
      'UserToken',
      {'userId': userSession.userId, 'token': userSession.token},
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<UserSession?> getSession() async {
    final db = await database;
    List<Map<String, dynamic>> result = await db.query('UserToken');
    if (result.isNotEmpty) {
      UserSession.fromMap(result.first);
      return UserSession.fromMap(result.first);
    }
    return null;
  }

  Future<void> deleteToken() async {
    final db = await database;
    await db.delete('UserToken');
  }
}