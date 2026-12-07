import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:realtime_local_notif/features/announcement/providers/announcement_provider.dart';
import 'package:realtime_local_notif/features/auth/providers/auth_provider.dart';

class AnnouncementFormSection extends StatelessWidget {
  final TextEditingController messageController;
  final VoidCallback onSend;

  const AnnouncementFormSection({
    super.key,
    required this.messageController,
    required this.onSend,
  });

  @override
  Widget build(BuildContext context) {
    final isSender = context.select<AuthProvider, bool>(
      (auth) => auth.isSender,
    );
    final isConnected = context.select<AnnouncementProvider, bool>(
      (provider) => provider.isConnected,
    );

    if (!isSender) {
      return const Padding(
        padding: EdgeInsets.all(8.0),
        child: Text(
          'Mode Penerima: Anda akan menerima notifikasi ketika ada pengumuman baru.',
          style: TextStyle(fontStyle: FontStyle.italic),
        ),
      );
    }

    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        children: [
          const Align(
            alignment: Alignment.centerLeft,
            child: Text(
              'Kirim Pengumuman:',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          const SizedBox(height: 8),
          TextField(
            controller: messageController,
            decoration: const InputDecoration(
              labelText: 'Tulis pengumuman...',
              border: OutlineInputBorder(),
            ),
            minLines: 1,
            maxLines: 3,
          ),
          const SizedBox(height: 8),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: isConnected ? onSend : null,
              icon: const Icon(Icons.send),
              label: const Text('Kirim Pengumuman'),
            ),
          ),
        ],
      ),
    );
  }
}
