import 'package:flutter/material.dart';
import 'package:note_app/Views/widgets/custom_icon_search.dart';

class CustomAppBar extends StatelessWidget {
  const CustomAppBar({Key? key, required this.title, required this.icon})
    : super(key: key);
  final String title;
  final IconData icon;
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(title, style: const TextStyle(fontSize: 30)),
        const Spacer(),
        CustomSearchIcon(icon: icon),
      ],
    );
  }
}
