import 'dart:async';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DatabaseHelper {
  static final DatabaseHelper _instance = DatabaseHelper._internal();
  static Database? _database;

  // Stream to notify listeners of changes
  final _favoritesController = StreamController<void>.broadcast();
  Stream<void> get favoritesStream => _favoritesController.stream;

  factory DatabaseHelper() => _instance;

  DatabaseHelper._internal();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, 'countries.db');

    return await openDatabase(
      path,
      version: 2,
      onCreate: (db, version) async {
        await _createDb(db);
      },
      onUpgrade: (db, oldVersion, newVersion) async {
        if (oldVersion < 2) {
          await db.execute('DROP TABLE IF EXISTS favorites');
          await _createDb(db);
        }
      },
    );
  }

  Future<void> _createDb(Database db) async {
    await db.execute('''
      CREATE TABLE favorites (
        cca2 TEXT PRIMARY KEY,
        name TEXT,
        flag TEXT,
        population INTEGER,
        capital TEXT,
        region TEXT,
        subregion TEXT,
        area REAL,
        timezones TEXT
      )
    ''');
  }

  Future<int> insertFavorite(Map<String, dynamic> row) async {
    final db = await database;
    final id = await db.insert(
      'favorites',
      row,
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
    _favoritesController.add(null); // Notify change
    return id;
  }

  Future<List<Map<String, dynamic>>> queryAllFavorites() async {
    final db = await database;
    return await db.query('favorites');
  }

  Future<Map<String, dynamic>?> getFavorite(String cca2) async {
    final db = await database;
    final maps = await db.query(
      'favorites',
      where: 'cca2 = ?',
      whereArgs: [cca2],
    );
    if (maps.isNotEmpty) {
      return maps.first;
    }
    return null;
  }

  Future<int> deleteFavorite(String cca2) async {
    final db = await database;
    final count = await db.delete(
      'favorites',
      where: 'cca2 = ?',
      whereArgs: [cca2],
    );
    _favoritesController.add(null); // Notify change
    return count;
  }

  Future<bool> isFavorite(String cca2) async {
    final db = await database;
    final maps = await db.query(
      'favorites',
      where: 'cca2 = ?',
      whereArgs: [cca2],
    );
    return maps.isNotEmpty;
  }
}
