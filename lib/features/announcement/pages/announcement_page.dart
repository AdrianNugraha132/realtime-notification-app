import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:realtime_local_notif/features/announcement/providers/announcement_provider.dart';
import 'package:realtime_local_notif/features/announcement/widgets/announcement_form.dart';
import 'package:realtime_local_notif/features/announcement/widgets/announcement_list.dart';
import 'package:realtime_local_notif/features/announcement/widgets/connection_status_banner.dart';
import 'package:realtime_local_notif/features/auth/providers/auth_provider.dart';

class AnnouncementPage extends StatefulWidget {
  const AnnouncementPage({super.key});

  @override
  State<AnnouncementPage> createState() => _AnnouncementPageState();
}

class _AnnouncementPageState extends State<AnnouncementPage> {
  final TextEditingController _messageController = TextEditingController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      context.read<AnnouncementProvider>().connectSocket();
    });
  }

  void _sendAnnouncement() {
    final authProvider = context.read<AuthProvider>();
    final announcementProvider = context.read<AnnouncementProvider>();

    final success = announcementProvider.sendAnnouncement(
      senderName: authProvider.userName,
      message: _messageController.text,
    );

    if (!success) {
      final error = announcementProvider.errorMessage;
      if (error != null) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(error)));
      }
      return;
    }

    _messageController.clear();
  }

  @override
  void dispose() {
    _messageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final userName = context.select<AuthProvider, String>(
      (auth) => auth.userName,
    );
    final isSender = context.select<AuthProvider, bool>(
      (auth) => auth.isSender,
    );

    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Pengumuman Realtime'),
            Text(
              'Anda: $userName (${isSender ? 'Pengirim' : 'Penerima'})',
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ],
        ),
      ),
      body: Column(
        children: [
          const ConnectionStatusBanner(),
          AnnouncementFormSection(
            messageController: _messageController,
            onSend: _sendAnnouncement,
          ),
          const Divider(),
          const Padding(
            padding: EdgeInsets.all(8.0),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Riwayat Pengumuman:',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
          ),
          const Expanded(child: AnnouncementListSection()),
        ],
      ),
    );
  }
}
