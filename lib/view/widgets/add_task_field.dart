// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:pocket_task_project/utils/colors.dart';
import 'package:pocket_task_project/view_model/task_view_model.dart';
import 'package:provider/provider.dart';

class AddTaskField extends StatelessWidget {
  final TextEditingController controller;
  final VoidCallback onAdd;

  const AddTaskField({
    super.key,
    required this.controller,
    required this.onAdd,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        // TextField
        Expanded(
          child: Consumer<TaskViewModel>(
            builder: (context, taskVM, _) {
              return TextField(
                controller: controller,
                onChanged: (value) {
                  taskVM.validateTask(value); // live validation
                },
                decoration: InputDecoration(
                  hintText: "Add Task",
                  hintStyle: TextStyle(
                    color: PColors.colorFFFFFF.withOpacity(0.4),
                    fontFamily: "Inter",
                  ),
                  filled: true,
                  fillColor: Colors.white.withOpacity(0.05),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(
                      color: Colors.white.withOpacity(0.15),
                      width: 1.2,
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(
                      color: Colors.white.withOpacity(0.25),
                      width: 1.5,
                    ),
                  ),
                  errorText: taskVM.errorMessage, // 👈 inline error
                ),
                style: TextStyle(color: PColors.colorFFFFFF),
              );
            },
          ),
        ),

        const SizedBox(width: 8),

        // Add Button
        Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            gradient: const LinearGradient(
              colors: [
                Color(0xFF6A4FC3), // medium purple
                Color(0xFF4B2F91), // darker purple
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: ElevatedButton(
            onPressed: onAdd,
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.transparent, // use gradient instead
              shadowColor: Colors.transparent,
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: Text(
              "Add",
              style: TextStyle(
                color: PColors.colorFFFFFF,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
