import 'package:flutter/material.dart';
import 'package:note_app/Views/widgets/custom_icon_search.dart';

class CustomAppBar extends StatelessWidget {
  const CustomAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: const [
        Text('Notes', style: TextStyle(fontSize: 30)),
        Spacer(),
        CustomSearchIcon(),
      ],
    );
  }
}
