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

  String _formatTimestamp(String rawTimestamp) {
    final parsed = DateTime.tryParse(rawTimestamp)?.toLocal();
    if (parsed == null) return rawTimestamp;

    final day = parsed.day.toString().padLeft(2, '0');
    final month = parsed.month.toString().padLeft(2, '0');
    final year = parsed.year;
    final hour = parsed.hour.toString().padLeft(2, '0');
    final minute = parsed.minute.toString().padLeft(2, '0');

    return '$day/$month/$year $hour:$minute';
  }

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: const Icon(Icons.notifications),
      title: Text(message),
      subtitle: Text(
        'Dari: $senderName\n${_formatTimestamp(timestamp)}',
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
      ),
    );
  }
}