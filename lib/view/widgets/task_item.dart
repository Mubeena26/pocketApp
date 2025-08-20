// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';

class TaskItem extends StatelessWidget {
  final String title;
  final bool done;
  final VoidCallback onToggle;
  final VoidCallback onDelete;

  const TaskItem({
    super.key,
    required this.title,
    required this.done,
    required this.onToggle,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Dismissible(
      key: ValueKey(title),
      direction: DismissDirection.endToStart,
      onDismissed: (_) => onDelete(),
      background: Container(
        color: Colors.red,
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: const Icon(Icons.delete, color: Colors.white),
      ),
      child: ListTile(
        contentPadding: EdgeInsets.zero,
        leading: GestureDetector(
          onTap: onToggle,
          child: Container(
            width: 26,
            height: 26,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: done
                    ? Colors.greenAccent
                    : Color(0xFF4B2F91), // darker purple
                width: 2,
              ),
              color: done
                  ? Colors.greenAccent.withOpacity(0.15)
                  : Colors.transparent,
            ),
            child: done
                ? const Icon(Icons.check, size: 16, color: Colors.greenAccent)
                : null,
          ),
        ),
        title: Text(
          title,
          style: TextStyle(
            color: Colors.white,
            fontSize: 16,
            decoration: done ? TextDecoration.lineThrough : null,
          ),
        ),
      ),
    );
  }
}
