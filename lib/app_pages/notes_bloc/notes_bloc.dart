

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:notes_app/app_data/database/notes_database.dart';
import 'package:notes_app/app_pages/notes_bloc/notes_event.dart';
import 'package:notes_app/app_pages/notes_bloc/notes_state.dart';

class NotesBloc extends Bloc<NotesEvent, NotesState>{

  NotesDatabase notesDb;

  NotesBloc({required this.notesDb}) : super(InitialNotesState()){

    on<AddNotesEvent>((event, emit) async{
      emit(LoadingNotesState());

      bool notesAdded = await notesDb.addNote(newNotes: event.addNotes);
      if(notesAdded){
        emit(LoadedNotesState(allNotes: await notesDb.fetchNote()));
      }
    });

    on<FetchNotesEvent>((event, emit) async{
      emit(LoadingNotesState());

      emit(LoadedNotesState(allNotes: await notesDb.fetchNote()));
    });

    on<UpdateNotesEvent>((emit, event){

    });

    on<DeleteNotesEvent>((event, emit) async{
      emit(LoadingNotesState());

      bool isDeleted = await notesDb.deleteNote(id: event.id);
      if(isDeleted){
        emit(LoadedNotesState(allNotes: await notesDb.fetchNote()));
      }
    });
  }
}