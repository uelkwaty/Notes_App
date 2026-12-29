import 'package:flutter/material.dart';
import 'package:note_app/Model/Note_model.dart';
import 'package:note_app/Views/widgets/Colors_List_view.dart';
import 'package:note_app/Views/widgets/constants.dart';

class EditNoteColorsList extends StatefulWidget {
  const EditNoteColorsList({super.key, required this.note});
  final NoteModel note;
  @override
  State<EditNoteColorsList> createState() => _EditNoteColorsListState();
}

class _EditNoteColorsListState extends State<EditNoteColorsList> {
  int currentIndx = 0;
  void iniState() {
    currentIndx = KColors.indexOf(Color(widget.note.color));
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 32 * 2,
      child: ListView.builder(
        itemCount: KColors.length,
        scrollDirection: Axis.horizontal,
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 6),
            child: GestureDetector(
              onTap: () {
                currentIndx = index;
                widget.note.color = KColors[index].value;
                setState(() {});
              },
              child: ColorItem(
                color: KColors[index],
                isActive: currentIndx == index,
              ),
            ),
          );
        },
      ),
    );
  }
}
