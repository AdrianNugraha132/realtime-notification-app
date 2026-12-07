import 'package:flutter/material.dart';

class AnnouncementForm extends StatelessWidget {
  final TextEditingController messageController;
  final bool isConnected;
  final VoidCallback onSend;

  const AnnouncementForm({
    super.key,
    required this.messageController,
    required this.isConnected,
    required this.onSend,
  });

  @override
  Widget build(BuildContext context) {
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
