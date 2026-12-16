import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../data/models/notice_model.dart';

class NoticeCard extends StatelessWidget {
  const NoticeCard({
    super.key,
    required this.notice,
    required this.isExpanded,
    required this.onTap,
  });

  final NoticeModel notice;
  final bool isExpanded;
  final VoidCallback onTap;

  static const Color _teal = Color(0xFF0A879C);
  static const Color _unreadTitle = Color(0xFF111827);
  static const Color _readTitle = Color(0xFF9CA3AF);
  static const Color _unreadSubtitle = Color(0xFF6B7280);
  static const Color _readSubtitle = Color(0xFFC0C7D1);
  static const Color _unreadBorder = Color(0xFFE2E8F0);
  static const Color _readBorder = Color(0xFFECEFF3);
  static const Color _unreadIconBg = Color(0xFFF1F5F9);
  static const Color _readIconBg = Color(0xFFF8FAFC);

  IconData _iconForCategory(NoticeCategory category) {
    return switch (category) {
      NoticeCategory.exams => Icons.campaign_rounded,
      NoticeCategory.classes => Icons.videocam_rounded,
      NoticeCategory.general => Icons.description_rounded,
    };
  }

  @override
  Widget build(BuildContext context) {
    final isRead = notice.isRead;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Material(
          color: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
            side: BorderSide(
              color: isRead ? _readBorder : _unreadBorder,
              width: 1,
            ),
          ),
          child: InkWell(
            onTap: onTap,
            borderRadius: BorderRadius.circular(12),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: isRead ? _readIconBg : _unreadIconBg,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Icon(
                      _iconForCategory(notice.category),
                      size: 22,
                      color: isRead
                          ? const Color(0xFFD1D5DB)
                          : const Color(0xFF334155),
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          notice.title,
                          style: GoogleFonts.inter(
                            fontSize: 15,
                            fontWeight:
                                isRead ? FontWeight.w500 : FontWeight.w600,
                            color: isRead ? _readTitle : _unreadTitle,
                            height: 1.25,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '${notice.timeLabel} · ${notice.category.label}',
                          style: GoogleFonts.inter(
                            fontSize: 13,
                            fontWeight: FontWeight.w400,
                            color: isRead ? _readSubtitle : _unreadSubtitle,
                            height: 1.3,
                          ),
                        ),
                      ],
                    ),
                  ),
                  if (!isRead) ...[
                    const SizedBox(width: 12),
                    Text(
                      'New',
                      style: GoogleFonts.inter(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: _teal,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
        AnimatedSize(
          duration: const Duration(milliseconds: 220),
          curve: Curves.easeInOut,
          alignment: Alignment.topCenter,
          child: isExpanded
              ? Padding(
                  padding: const EdgeInsets.fromLTRB(4, 10, 4, 2),
                  child: Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF8FAFC),
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: const Color(0xFFE2E8F0)),
                    ),
                    child: Text(
                      notice.body,
                      style: GoogleFonts.inter(
                        fontSize: 13.5,
                        fontWeight: FontWeight.w400,
                        color: const Color(0xFF334155),
                        height: 1.5,
                      ),
                    ),
                  ),
                )
              : const SizedBox.shrink(),
        ),
      ],
    );
  }
}
