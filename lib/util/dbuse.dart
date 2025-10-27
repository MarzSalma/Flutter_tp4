// lib/util/dbuse.dart
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

import '../models/models/ListEtudiants.dart';
import '../models/models/ScoList.dart';


class dbuse {
  final int version = 1;
  Database? db;

  static final dbuse _dbHelper = dbuse._internal();
  dbuse._internal();
  factory dbuse() => _dbHelper;

  Future<Database> openDb() async {
    if (db == null) {
      db = await openDatabase(
        join(await getDatabasesPath(), 'scol.db'),
        onCreate: (database, version) {
          database.execute(
            'CREATE TABLE classes(codClass INTEGER PRIMARY KEY, nomClass TEXT, nbreEtud INTEGER)',
          );
          database.execute(
            'CREATE TABLE etudiants(id INTEGER PRIMARY KEY, codClass INTEGER, nom TEXT, prenom TEXT, datNais TEXT, '
                'FOREIGN KEY(codClass) REFERENCES classes(codClass))',
          );
        },
        version: version,
      );
    }
    return db!;
  }

  // INSERT
  Future<int> insertClass(ScolList list) async {
    int codClass = await db!.insert(
      'classes',
      list.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
    return codClass;
  }

  Future<int> insertEtudiants(ListEtudiants etud) async {
    int id = await db!.insert(
      'etudiants',
      etud.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
    return id;
  }

  // READ
  Future<List<ScolList>> getClasses() async {
    await openDb();
    final List<Map<String, dynamic>> maps = await db!.query('classes');
    return List.generate(maps.length, (i) {
      return ScolList(
        maps[i]['codClass'],
        maps[i]['nomClass'],
        maps[i]['nbreEtud'],
      );
    });
  }

  Future<List<ListEtudiants>> getEtudiants(int code) async {
    await openDb();
    final List<Map<String, dynamic>> maps = await db!.query(
      'etudiants',
      where: 'codClass = ?',
      whereArgs: [code],
    );
    return List.generate(maps.length, (i) {
      return ListEtudiants(
        maps[i]['id'],
        maps[i]['codClass'],
        maps[i]['nom'],
        maps[i]['prenom'],
        maps[i]['datNais'],
      );
    });
  }

  // DELETE
  Future<int> deleteList(ScolList list) async {
    await openDb();
    return await db!.delete('classes', where: 'codClass = ?', whereArgs: [list.codClass]);
  }

  Future<int> deleteStudent(ListEtudiants student) async {
    await openDb();
    return await db!.delete('etudiants', where: 'id = ?', whereArgs: [student.id]);
  }

  // TEST (à commenter après)
  Future testDb() async {
    db = await openDb();
    await db?.execute('INSERT INTO classes VALUES (101, "DSI31", 28)');
    await db?.execute('INSERT INTO etudiants VALUES (1, 101, "Ben Foulen", "Foulen", "05/10/2023")');
    List lists = await db!.rawQuery('select * from classes');
    List items = await db!.rawQuery('select * from etudiants');
    print(lists[0].toString());
    print(items[0].toString());
  }
}