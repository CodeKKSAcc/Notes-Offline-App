

import 'package:notes_app/app_data/app_models/notes_model.dart';

abstract class NotesEvent {}

class AddNotesEvent extends NotesEvent{

  NotesModel addNotes;
  AddNotesEvent({required this.addNotes});
}

class FetchNotesEvent extends NotesEvent{}

class DeleteNotesEvent extends NotesEvent{

  int id;
  DeleteNotesEvent({required this.id});
}

class UpdateNotesEvent extends NotesEvent{

  int id;
  NotesModel updateNotes;
  UpdateNotesEvent({required this.id, required this.updateNotes});
}