import 'package:flutter/material.dart';
import 'package:note_app/Model/Note_model.dart';
import 'package:note_app/Views/edit_view.body.dart';

class EditNoteView extends StatelessWidget {
  const EditNoteView({super.key, required this.note});
  final NoteModel note;
  @override
  Widget build(BuildContext context) {
    return Scaffold(body: EditNoteViewBody(note: note));
  }
}
