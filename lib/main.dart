import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'features/announcement/providers/announcement_provider.dart';
import 'features/auth/providers/auth_provider.dart';
import 'services/notification_service.dart';
import 'my_app.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await NotificationService().init();
  await NotificationService().requestNotificationPermission();
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => AnnouncementProvider()),
      ],
      child: const MyApp(),
    ),
  );
}
