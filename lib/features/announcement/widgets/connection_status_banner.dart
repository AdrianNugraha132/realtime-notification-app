import 'package:flutter/material.dart';

class ConnectionStatusBanner extends StatelessWidget {
  final bool isConnected;

  const ConnectionStatusBanner({super.key, required this.isConnected});

  @override
  Widget build(BuildContext context) {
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
