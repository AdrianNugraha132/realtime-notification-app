import 'package:flutter/material.dart';

class ReceiverInfoBanner extends StatelessWidget {
  const ReceiverInfoBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.all(8.0),
      child: Text(
        'Mode Penerima: Anda akan menerima notifikasi ketika ada pengumuman baru.',
        style: TextStyle(fontStyle: FontStyle.italic),
      ),
    );
  }
}
