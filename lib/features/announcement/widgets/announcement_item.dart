import 'package:flutter/material.dart';

class AnnouncementItem extends StatelessWidget {
  final String senderName;
  final String message;
  final String timestamp;

  const AnnouncementItem({
    super.key,
    required this.senderName,
    required this.message,
    required this.timestamp,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: const Icon(Icons.notifications),
      title: Text(message),
      subtitle: Text(
        'Dari: $senderName\n$timestamp',
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
      ),
    );
  }
}
