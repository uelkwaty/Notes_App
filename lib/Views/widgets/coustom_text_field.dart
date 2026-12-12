import 'package:flutter/material.dart';
import 'package:note_app/Views/widgets/constants.dart';

class CustomTextField extends StatelessWidget {
  const CustomTextField({super.key, this.hint, this.maxLines});
  final String? hint;
  final int? maxLines;
  @override
  Widget build(BuildContext context) {
    return TextField(
      cursorColor: KPrimaryColor,
      maxLines: maxLines ?? 1,
      decoration: InputDecoration(
        hintText: hint ?? 'Title',
        hintStyle: TextStyle(color: Colors.grey),
        border: buildBorder(),
        enabledBorder: buildBorder(),
        focusedBorder: buildBorder(KPrimaryColor),
      ),
    );
  }

  OutlineInputBorder buildBorder([color]) {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(8),
      borderSide: BorderSide(color: color ?? Colors.white),
    );
  }
}
