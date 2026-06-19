

import 'package:notes_app/app_data/app_models/notes_model.dart';

abstract class NotesState {}

class InitialNotesState extends NotesState{}

class LoadingNotesState extends NotesState{}

class LoadedNotesState extends NotesState{

  List<NotesModel> allNotes;
  LoadedNotesState({required this.allNotes});
}

class ErrorNotesState extends NotesState{

  String errorMsg;
  ErrorNotesState({required this.errorMsg});
}