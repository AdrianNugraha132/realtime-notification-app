import 'package:flutter/material.dart';
import 'package:realtime_local_notif/core/enums/user_role.dart';
import 'package:realtime_local_notif/services/notification_service.dart';
import 'package:realtime_local_notif/services/socket_service.dart';
import '../widgets/announcement_form.dart';
import '../widgets/announcement_list.dart';
import '../widgets/connection_status_banner.dart';
import '../widgets/receiver_info_banner.dart';

class AnnouncementPage extends StatefulWidget {
  final String userName;
  final UserRole role;

  const AnnouncementPage({
    super.key,
    required this.userName,
    required this.role,
  });

  @override
  State<AnnouncementPage> createState() => _AnnouncementPageState();
}

class _AnnouncementPageState extends State<AnnouncementPage> {
  final SocketService _socketService = SocketService();
  final TextEditingController _messageController = TextEditingController();
  final List> _announcements = [];

  bool _isConnected = false;
  static const String _serverUrl =
      'http://192.168.1.51:3000'; // sesuaikan IP Anda

  @override
  void initState() {
    super.initState();
    _isConnected = _socketService.isConnected;
    _connectSocket();
  }

  void _connectSocket() {
    _socketService.connect(
      serverUrl: _serverUrl,
      onAnnouncementReceived: (data) async {
        if (!mounted) return;
        setState(() {
          _announcements.insert(0, data);
        });

        final senderName = data['senderName']?.toString() ?? 'Unknown';
        final message = data['message']?.toString() ?? '';

        await NotificationService().showNotification(
          title: 'Pengumuman dari $senderName',
          body: message,
        );
      },
      onConnected: () {
        if (!mounted) return;
        setState(() => _isConnected = true);
      },
      onDisconnected: () {
        if (!mounted) return;
        setState(() => _isConnected = false);
      },
    );
  }

  void _sendAnnouncement() {
    if (!_isConnected) return;

    final message = _messageController.text.trim();
    if (message.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Pesan pengumuman tidak boleh kosong')),
      );
      return;
    }

    _socketService.sendAnnouncement(
      senderName: widget.userName,
      message: message,
    );

    // Catatan: Hapus blok setState di bawah jika server memakai io.emit()
    // (broadcast ke semua client termasuk pengirim) agar pesan tidak dobel.
    setState(() {
      _announcements.insert(0, {
        'senderName': widget.userName,
        'message': message,
        'timestamp': DateTime.now().toIso8601String(),
      });
    });

    _messageController.clear();
  }

  @override
  void dispose() {
    _socketService.disconnect();
    _messageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isSender = widget.role == UserRole.sender;

    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Pengumuman Realtime'),
            Text(
              'Anda: ${widget.userName} (${isSender ? 'Pengirim' : 'Penerima'})',
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ],
        ),
      ),
      body: Column(
        children: [
          ConnectionStatusBanner(isConnected: _isConnected),
          if (isSender)
            AnnouncementForm(
              messageController: _messageController,
              isConnected: _isConnected,
              onSend: _sendAnnouncement,
            )
          else
            const ReceiverInfoBanner(),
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
          Expanded(
            child: AnnouncementList(announcements: _announcements),
          ),
        ],
      ),
    );
  }
}