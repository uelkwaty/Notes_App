import 'package:bloc/bloc.dart';
import 'package:hive/hive.dart';
import 'package:meta/meta.dart';
import 'package:note_app/Model/Note_model.dart';
import 'package:note_app/Views/widgets/constants.dart';

part 'notes_state.dart';

class NotesCubit extends Cubit<NotesState> {
  NotesCubit() : super(NotesInitial());

  List<NoteModel>? notes;
  fatchAllNotes() {
    var notesBox = Hive.box<NoteModel>(KNoteBox);
    notes = notesBox.values.toList();
    emit(NotesSuccess());
  }

  addNote(NoteModel note) async {
    var noteBox = Hive.box<NoteModel>(KNoteBox);
    await noteBox.add(note);
  }
}
