import 'dart:io';

import 'package:notes_app/app_data/app_models/notes_model.dart';
import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart';

class NotesDatabase {
  NotesDatabase._();

  NotesDatabase onlyInstance() {
    return NotesDatabase._();
  }

  Database? myDatabase;

  String notes_database = "notes.Db";

  static String table_name = "notes";

  static String column_id = "id";
  static String column_title = "title";
  static String column_description = "description";
  static String column_created_at = "created_at";
  static String column_updated_at = "updated_at";

  Future<Database> initDb() async {
    myDatabase = myDatabase ?? await openDb(); // myDatabase ??= openDb();
    return myDatabase!;
  }

  Future<Database> openDb() async {
    Directory appDir = await getApplicationDocumentsDirectory();
    String path = join(appDir.path, notes_database);

    return openDatabase(
      path,
      version: 1,
      onCreate: (database, version) {
        database.execute(
          "create table $table_name ("
          "$column_id integer primary key autoincrement,"
          "$column_title text,"
          "$column_description text,"
          "$column_created_at text,"
          "$column_created_at text,"
          "$column_updated_at text)",
        );
      },
    );
  }

  Future<bool> addNote({required NotesModel newNotes}) async {
    Database dbReference = await initDb();

    int rowsEff = await dbReference.insert(table_name, newNotes.toMap());

    return rowsEff > 0;
  }

  Future<List<NotesModel>> fetchNote() async {
    Database dbReference = await initDb();

    List<Map<String, dynamic>> allData = await dbReference.query(table_name);
    List<NotesModel> allNotes = [];

    for (Map<String, dynamic> note in allData) {
      allNotes.add(NotesModel.fromMap(note));
    }

    return allNotes;
  }

  void updateNote() {}

  Future<bool> deleteNote({required int id}) async {
    Database dbReference = await initDb();
    int rowsEff = await dbReference.delete(
      table_name,
      where: "$column_id = ?",
      whereArgs: [id],
    );

    return rowsEff > 0;
  }
}
