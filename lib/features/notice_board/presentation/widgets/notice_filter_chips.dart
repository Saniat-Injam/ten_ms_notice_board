import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../data/models/notice_model.dart';

class NoticeFilterChips extends StatelessWidget {
  const NoticeFilterChips({
    super.key,
    required this.selectedFilter,
    required this.onSelected,
  });

  final NoticeFilter selectedFilter;
  final ValueChanged<NoticeFilter> onSelected;

  static const Color _teal = Color(0xFF0A879C);
  static const Color _borderColor = Color(0xFFCBD5E1);
  static const Color _unselectedText = Color(0xFF374151);

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: NoticeFilter.values.map((filter) {
        final isSelected = filter == selectedFilter;
        return Material(
          color: isSelected ? _teal : Colors.white,
          shape: StadiumBorder(
            side: isSelected
                ? BorderSide.none
                : const BorderSide(color: _borderColor, width: 1),
          ),
          child: InkWell(
            onTap: () => onSelected(filter),
            borderRadius: BorderRadius.circular(20),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 7),
              child: Text(
                filter.label,
                style: GoogleFonts.inter(
                  fontSize: 13.5,
                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                  color: isSelected ? Colors.white : _unselectedText,
                ),
              ),
            ),
          ),
        );
      }).toList(),
    );
  }
}
