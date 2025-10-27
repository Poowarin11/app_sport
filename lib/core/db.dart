import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class AppDB {
  static final AppDB _instance = AppDB._internal();
  factory AppDB() => _instance;
  AppDB._internal();

  static Database? _db;

  Future<Database> get database async {
    if (_db != null) return _db!;
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, 'events.db');
    _db = await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE events (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            eventName TEXT NOT NULL,
            sportType TEXT NOT NULL,
            date TEXT NOT NULL,
            location TEXT NOT NULL,
            participants INTEGER,
            note TEXT
          );
        ''');
      },
    );
    return _db!;
  }
}
