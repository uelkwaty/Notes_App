import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive/hive.dart';
import 'package:note_app/Model/Note_model.dart';
import 'package:note_app/Views/widgets/constants.dart';
import 'package:note_app/cubits/add_note_cubit/notes_cubit.dart';

part 'read_notes_cubit_state.dart';

class ReadNotesCubit extends Cubit<NotesState> {
  ReadNotesCubit() : super(NotesInitial());
  fetchAllNotes() async {
    try {
      var noteBox = Hive.box<NoteModel>(KNoteBox);
      List<NoteModel> notes = noteBox.values.toList();
      emit(NotesSuccess(notes));
    } catch (e) {
      emit(NotesFailure(e.toString()));
    }
  }
}
