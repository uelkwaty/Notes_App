import 'dart:ui';

import 'package:bloc/bloc.dart';
import 'package:hive/hive.dart';
import 'package:meta/meta.dart';
import 'package:note_app/Model/Note_model.dart';
import 'package:note_app/Views/widgets/constants.dart';

part 'notes_state.dart';

class NotesCubit extends Cubit<NotesState> {
  NotesCubit() : super(NotesInitial());
  Color color = const Color(0xffFF5722);

  List<NoteModel>? notes;

  fatchAllNotes() {
    var notesBox = Hive.box<NoteModel>(KNoteBox);
    notes = notesBox.values.toList();
    emit(NotesSuccess());
  }

  addNote(NoteModel note) async {
    note.color = color!.value;
    var noteBox = Hive.box<NoteModel>(KNoteBox);
    await noteBox.add(note);
    fatchAllNotes();
  }
}
