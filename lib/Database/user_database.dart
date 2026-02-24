import 'package:app_report_city_problems/model/user.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class UserDatabase {
  static final UserDatabase _instance = UserDatabase._internal();
  static Database? _database;

  UserDatabase._internal();

  factory UserDatabase() {
    return _instance;
  }

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    String path = join(await getDatabasesPath(), 'user.db');
    return await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE IF NOT EXISTS User (
            id INTEGER,
            profileId INTEGER,
            cpf TEXT,
            email TEXT,
            fullName TEXT,
            nickname TEXT,
            birthDate TEXT,
            cityId INTEGER,
            neighborhoodId INTEGER,
            cityName TEXT,
            neighborhoodName TEXT,
            roleId INTEGER,
            inviteCode TEXT,
            numberOfPosts INTEGER,
            creationDate TEXT
          );
        ''');
      },
    );
  }

  Future<void> insertUser(User user) async {
    final db = await database;
    await db.insert(
      'User',
      {
        'id': user.id,
        'profileId': user.profileId,
        'cpf': user.cpf,
        'email': user.email,
        'fullName': user.fullName,
        'nickname': user.nickname,
        'birthDate': user.birthDate,
        'cityId': user.cityId,
        'neighborhoodId': user.neighborhoodId,
        'cityName': user.cityName,
        'neighborhoodName': user.neighborhoodName,
        'roleId': user.roleId,
        'inviteCode': user.inviteCode,
        'numberOfPosts': user.numberOfPosts,
        'creationDate': user.creationDate,
      },
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<User?> getUser() async {
    final db = await database;
    List<Map<String, dynamic>> result = await db.query('User');
    if (result.isNotEmpty) {
      return User.fromMap(result.first);
    }
    return null;
  }

  Future<void> deleteUser() async {
    final db = await database;
    await db.delete('User');
  }
}