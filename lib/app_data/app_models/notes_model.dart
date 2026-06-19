import 'package:notes_app/app_data/database/notes_database.dart';

class NotesModel {
  int? id;
  String title;
  String description;
  int createdAt;
  int updatedAt;

  NotesModel({
    this.id,
    required this.title,
    required this.description,
    required this.createdAt,
    required this.updatedAt,
  });

  factory NotesModel.fromMap(Map<String, dynamic> myMap){
    return NotesModel(
        id: myMap[NotesDatabase.column_id],
        title: myMap[NotesDatabase.column_title],
        description: myMap[NotesDatabase.column_description],
        createdAt: myMap[NotesDatabase.column_created_at],
        updatedAt: myMap[NotesDatabase.column_updated_at]);
  }

  Map<String, dynamic> toMap(){
    return {
      NotesDatabase.column_title : title,
      NotesDatabase.column_description : description,
      NotesDatabase.column_created_at : createdAt,
      NotesDatabase.column_updated_at : updatedAt,
    };
  }
}
