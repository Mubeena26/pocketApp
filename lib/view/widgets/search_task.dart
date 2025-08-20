// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:pocket_task_project/utils/colors.dart';

class SearchBox extends StatelessWidget {
  final ValueChanged<String> onChanged;

  const SearchBox({super.key, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return TextField(
      onChanged: onChanged,
      decoration: InputDecoration(
        prefixIcon: Icon(
          Icons.search,
          color: PColors.colorFFFFFF.withOpacity(0.4),
        ),
        hintText: "Search",
        hintStyle: TextStyle(
          color: PColors.colorFFFFFF.withOpacity(0.4),
          fontFamily: "Inter",
          fontSize: 16,
        ),
        filled: true,
        fillColor: Colors.white.withOpacity(0.05), // subtle background
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(
            color: Colors.white.withOpacity(0.15), // faint border
            width: 1.2,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(
            color: Colors.white.withOpacity(0.25), // brighter on focus
            width: 1.5,
          ),
        ),
      ),
      style: const TextStyle(color: Colors.white),
    );
  }
}
