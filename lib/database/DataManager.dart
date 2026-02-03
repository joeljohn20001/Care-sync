import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
import 'package:untitled/utils/AuthService.dart';
import 'package:untitled/utils/extensions.dart';
import 'package:untitled/welcome/AuthEvent.dart';

import '../models/Medicine.dart';

class DataManager {
  static final DataManager _instance = DataManager._internal();
  static Database? _database;

  factory DataManager() => _instance;

  DataManager._internal();

  Future<Database> get database async {
    if (_database != null) return _database!;

    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    final databasesPath = await getDatabasesPath();
    final path = join(databasesPath, 'pillsRemainder.db');

    return await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute(
          'CREATE TABLE pillsTable (id INTEGER PRIMARY KEY AUTOINCREMENT, name TEXT,type TEXT,amount INTEGER,dose INTEGER,from_date TEXT,to_date TEXT,isAlarm INTEGER,time TEXT)',
        );
        await db.execute(
          'CREATE TABLE user (id INTEGER PRIMARY KEY AUTOINCREMENT, name TEXT,password TEXT, email TEXT,isLogin INTEGER)',
        );
        await db.execute(
          'CREATE TABLE healthCondition (id INTEGER PRIMARY KEY AUTOINCREMENT, name TEXT)',
        );
      },
    );
  }

  Future<int> insertPills(Medicine medicine) async {
    final db = await database;
    return await db.insert('pillsTable', {
      'name': medicine.name,
      'type': medicine.type,
      'amount': medicine.amount,
      'dose': medicine.dose,
      'time': medicine.time,
      'from_date': medicine.fromDate,
      'to_date': medicine.toDate,
      'isAlarm': medicine.alarm.toInt()
    });
  }

  Future<List<Map<String, dynamic>>> getPills() async {
    final db = await database;
    return await db.query('pillsTable', orderBy: 'id DESC');
  }

  Future<void> registerUser(
      String userName, String password, String email) async {
    final db = await database;
    await db.insert('user', {
      'name': userName,
      'password': password,
      'email': email,
      'isLogin': false.toInt()
    });
  }

  Future<List<Map<String, dynamic>>> getUser() async {
    final db = await database;
    return await db.query('user');
  }

  Future<int> loginUser(String username, String password) async {
    final db = await database;
    return db.update(
      'user',
      {'isLogin': true.toInt()}, // Set isLogin to true (1)
      where: 'name = ? AND password = ?', // Match username and password
      whereArgs: [username, password],
    );
  }

  // Update isLogin to true for a user
  Future<int> updateLoginStatus(String username, String password) async {
    final db = await database;
    return await db.update(
      'user',
      {'isLogin': 1}, // Set isLogin to true (1)
      where: 'name = ? AND password = ?', // Match username and password
      whereArgs: [username, password],
    );
  }

  // Update isLogin to false for a user
  Future<int> updateLogoutStatus(String username, String password) async {
    final db = await database;
    return await db.update(
      'user',
      {'isLogin': 0}, // Set isLogin to false (0)
      where: 'name = ? AND password = ?', // Match username and password
      whereArgs: [username, password],
    );
  }

  Future<bool> verifyUser(String username, String password) async {
    final db = await database;
    ();
    final List<Map<String, dynamic>> maps = await db.query(
      'user',
      where: 'name = ? AND password = ?',
      whereArgs: [username, password],
    );
    return maps.isNotEmpty;
  }

  Future<AuthStatus> isLoggedIn() async {
    final db = await database;
    final List<Map<String, dynamic>> userMap = await db.query(
      'user',
      limit: 1,
    );
    if (userMap.isNotEmpty) {
      return userMap.first['isLogin'] == 1.toInt()
          ? AuthStatus.loggedIn
          : AuthStatus.registered;
    }
    return AuthStatus.notRegistered;
  }

  // Add a health condition
  Future<int> addHealthCondition(String name) async {
    final db = await database;
    return await db.insert(
      'healthCondition',
      {'name': name},
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  // Get all health conditions
  Future<List<Map<String, dynamic>>> getHealthConditions() async {
    final db = await database;
    return await db.query('healthCondition');
  }
}
