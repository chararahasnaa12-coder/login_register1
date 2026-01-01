import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class UserDatabase {
  Future<Database> getDatabase() async {
    String dbPath = await getDatabasesPath();
    Database db = await openDatabase(
      join(dbPath, 'users.db'),
      onCreate: (db, version) => db.execute(
        'CREATE TABLE users(id TEXT PRIMARY KEY, email TEXT UNIQUE, phoneNumber TEXT, name TEXT, location TEXT, password TEXT)',
      ),
      version: 1,
    );
    return db;
  }
}