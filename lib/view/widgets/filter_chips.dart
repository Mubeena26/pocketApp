// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';

class FilterChips extends StatelessWidget {
  final String selected;
  final Function(String) onSelected;

  const FilterChips({
    super.key,
    required this.selected,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 12,
      children: [_buildChip("All"), _buildChip("Active"), _buildChip("Done")],
    );
  }

  Widget _buildChip(String label) {
    final isSelected = selected == label;

    return InkWell(
      onTap: () => onSelected(label),
      borderRadius: BorderRadius.circular(20),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
        decoration: BoxDecoration(
          gradient: isSelected
              ? const LinearGradient(
                  colors: [
                    Color(0xFF6A4FC3), // medium purple
                    Color(0xFF4B2F91), // darker purple
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                )
              : null,
          color: isSelected ? null : const Color(0xFF4B2F91).withOpacity(0.6),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isSelected
                ? Colors.white.withOpacity(0.3)
                : Colors.transparent,
            width: 1.2,
          ),
        ),
        child: Text(
          label,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 15,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }
}
