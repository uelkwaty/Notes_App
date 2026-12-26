import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:note_app/Model/Note_model.dart';
import 'package:note_app/Views/edit_note_view.dart';
import 'package:note_app/cubits/add_note_cubit/cubit/read_notes_cubit_cubit.dart';

class NoteItem extends StatelessWidget {
  const NoteItem({super.key, required this.note});
  final NoteModel note;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) {
              return EditNoteView(note: note);
            },
          ),
        );
        // Handle note item press
      },
      child: Container(
        padding: const EdgeInsets.all(22),
        decoration: BoxDecoration(
          color: Color(note.color),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            ListTile(
              title: Text(
                note.title,
                style: const TextStyle(
                  fontSize: 26,
                  color: Color.fromARGB(255, 15, 14, 14),
                ),
              ),
              subtitle: Padding(
                padding: const EdgeInsets.only(top: 16),
                child: Text(
                  note.subTitle,
                  style: const TextStyle(color: Colors.brown, fontSize: 15),
                ),
              ),
              trailing: IconButton(
                onPressed: () {
                  note.delete();
                  BlocProvider.of<ReadNotesCubit>(context).fetchAllNotes();
                },
                icon: Padding(
                  padding: const EdgeInsets.only(right: 0.1),
                  child: const Icon(
                    size: 30,
                    Icons.delete,
                    color: Color.fromARGB(255, 15, 14, 14),
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(right: 1),
              child: Text(
                note.date,
                style: TextStyle(
                  color: Colors.black.withValues(alpha: 0.5),
                  fontSize: 10,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
