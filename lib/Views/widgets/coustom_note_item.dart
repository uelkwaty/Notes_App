import 'package:flutter/material.dart';
import 'package:note_app/Views/edit_note_view.dart';

class NoteItem extends StatelessWidget {
  const NoteItem({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) {
              return const EditNoteView();
            },
          ),
        );
        // Handle note item press
      },
      child: Container(
        padding: const EdgeInsets.all(22),
        decoration: BoxDecoration(
          color: const Color.fromARGB(255, 233, 169, 73),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            ListTile(
              title: const Text(
                'Flutter Tips',
                style: TextStyle(
                  fontSize: 26,
                  color: Color.fromARGB(255, 15, 14, 14),
                ),
              ),
              subtitle: Padding(
                padding: const EdgeInsets.only(top: 16),
                child: const Text(
                  'Build your career with Jon',
                  style: TextStyle(color: Colors.brown, fontSize: 15),
                ),
              ),
              trailing: IconButton(
                icon: const Icon(
                  size: 30,
                  Icons.delete,
                  color: Color.fromARGB(255, 15, 14, 14),
                ),
                onPressed: () {
                  // Handle delete button press
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(right: 24),
              child: Text(
                'May 20, 2026',
                style: TextStyle(
                  color: Colors.black.withValues(alpha: 0.5),
                  fontSize: 16,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
