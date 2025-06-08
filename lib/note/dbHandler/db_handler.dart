import 'dart:io';
import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

import '../model/note_model.dart';

class DBHelper {
  Database? _database;

  Future <Database?> get database async {
    if (_database != null) {
      return _database!;
    }
    _database = await initDB();
    return _database;
  }

    Future <Database> initDB() async {
      Directory directory = await getApplicationDocumentsDirectory();
      String path = join(directory.path, 'notes.db');
      return await openDatabase(path,version: 1,onCreate: (db , version) {
        db.execute(
            '''
            CREATE TABLE notesTable(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            content TEXT
            )
            '''
        );
      });
    }
  Future <int> insertNote (NoteModel note) async {
    final db = await database;
    return await db!.insert('notesTable', note.toMap());
  }

  Future<List <NoteModel>> getNotes() async {
    final db = await database;
    final List<Map<String , dynamic>> maps =await db!.query('notesTable');
    return List.generate(maps.length, (i) => NoteModel.fromMap(maps[i]));
  }

}