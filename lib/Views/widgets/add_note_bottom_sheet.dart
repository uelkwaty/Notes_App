import 'package:flutter/material.dart';
import 'package:note_app/Views/widgets/constants.dart';
import 'package:note_app/Views/widgets/coustom_text_field.dart';
import 'package:note_app/Views/widgets/custom_buttom.dart';

class AddNoteBottomSheet extends StatelessWidget {
  const AddNoteBottomSheet({super.key});
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: 32),
            CustomTextField(hint: 'Title'),
            SizedBox(height: 16),
            CustomTextField(hint: 'Content', maxLines: 5),
            SizedBox(height: 16),
            CustomBottom(),
          ],
        ),
      ),
    );
  }
}
