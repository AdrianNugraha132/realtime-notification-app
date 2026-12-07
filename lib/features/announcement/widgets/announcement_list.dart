import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:realtime_local_notif/features/announcement/providers/announcement_provider.dart';

class AnnouncementListSection extends StatelessWidget {
  const AnnouncementListSection({super.key});

  @override
  Widget build(BuildContext context) {
    final announcements = context.watch<AnnouncementProvider>().announcements;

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
