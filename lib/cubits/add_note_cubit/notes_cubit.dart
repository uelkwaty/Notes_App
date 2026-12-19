import 'package:bloc/bloc.dart';
import 'package:hive/hive.dart';
import 'package:meta/meta.dart';
import 'package:note_app/Model/Note_model.dart';
import 'package:note_app/Views/widgets/constants.dart';

part 'notes_state.dart';

class NotesCubit extends Cubit<NotesState> {
  NotesCubit() : super(NotesInitial());

  addNote(NoteModel note) async {
    emit(NotesLoading());
    try {
      var notebox = Hive.box(KNoteBox);
      emit(NotesSuccess());
      await notebox.add(note);
    } catch (e) {
      emit(NotesFailure(e.toString()));
      // TODO
    }
  }
}
