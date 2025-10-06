import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'dart:async';
import 'medicine.dart';

class DBProvider {
  DBProvider._();
  static final DBProvider db = DBProvider._();
  Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await initDB();
    return _database!;
  }

  Future<Database> initDB() async {
    final path = join(await getDatabasesPath(), 'meds.db');
    return await openDatabase(path, version: 1, onCreate: (db, version) async {
      await db.execute('''
        CREATE TABLE medicines (
          id INTEGER PRIMARY KEY AUTOINCREMENT,
          name TEXT,
          times TEXT,
          days TEXT,
          ringtone TEXT
        )
      ''');
    });
  }

  Future<int> insertMedicine(Medicine m) async {
    final db = await database;
    return await db.insert('medicines', m.toMap());
  }

  Future<List<Medicine>> getAll() async {
    final db = await database;
    final res = await db.query('medicines');
    return res.map((e) => Medicine.fromMap(e)).toList();
  }

  Future<int> delete(int id) async {
    final db = await database;
    return await db.delete('medicines', where: 'id=?', whereArgs: [id]);
  }
}