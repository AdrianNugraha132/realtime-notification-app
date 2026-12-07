import 'package:flutter/material.dart';
import 'announcement_item.dart';

class AnnouncementList extends StatelessWidget {
  final List> announcements;

  const AnnouncementList({
    super.key,
    required this.announcements,
  });

  @override
  Widget build(BuildContext context) {
    if (announcements.isEmpty) {
      return const Center(child: Text('Belum ada pengumuman.'));
    }

    return ListView.builder(
      itemCount: announcements.length,
      itemBuilder: (context, index) {
        final item = announcements[index];
        return AnnouncementItem(
          senderName: item['senderName']?.toString() ?? '',
          message: item['message']?.toString() ?? '',
          timestamp: item['timestamp']?.toString() ?? '',
        );
      },
    );
  }
}