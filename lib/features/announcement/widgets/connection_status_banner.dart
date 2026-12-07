import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:realtime_local_notif/features/announcement/providers/announcement_provider.dart';

class ConnectionStatusBanner extends StatelessWidget {
  const ConnectionStatusBanner({super.key});

  @override
  Widget build(BuildContext context) {
    final isConnected = context.select<AnnouncementProvider, bool>(
      (provider) => provider.isConnected,
    );

    return Container(
      color: isConnected ? Colors.green.shade100 : Colors.red.shade100,
      padding: const EdgeInsets.all(8.0),
      width: double.infinity,
      child: Row(
        children: [
          Icon(
            isConnected ? Icons.check_circle : Icons.error,
            color: isConnected ? Colors.green : Colors.red,
          ),
          const SizedBox(width: 8),
          Text(
            isConnected ? 'Terhubung ke server' : 'Tidak terhubung ke server',
          ),
        ],
      ),
    );
  }
}
