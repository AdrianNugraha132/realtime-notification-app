import 'package:flutter/material.dart';

class AnnouncementListSection extends StatelessWidget {
  final List<Map<String, dynamic>> announcements;

  const AnnouncementListSection({super.key, required this.announcements});

  @override
  Widget build(BuildContext context) {
    if (announcements.isEmpty) {
      return const Center(child: Text('Belum ada pengumuman.'));
    }

    return ListView.builder(
      itemCount: announcements.length,
      itemBuilder: (context, index) {
        final item = announcements[index];
        final senderName = item['senderName'] ?? '';
        final message = item['message'] ?? '';
        final timestamp = item['timestamp'] ?? '';

        return ListTile(
          leading: const Icon(Icons.notifications),
          title: Text(message),
          subtitle: Text(
            'Dari: $senderName\n$timestamp',
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        );
      },
    );
  }
}
