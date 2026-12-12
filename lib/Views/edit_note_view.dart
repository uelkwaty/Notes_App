import 'package:flutter/material.dart';
import 'package:note_app/Views/edit_view.body.dart';

class EditNoteView extends StatelessWidget {
  const EditNoteView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(body: EditNoteViewBody());
  }
}
