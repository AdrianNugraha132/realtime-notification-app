import 'package:flutter/foundation.dart';
import 'package:realtime_local_notif/services/notification_service.dart';
import 'package:realtime_local_notif/services/socket_service.dart';

class AnnouncementProvider extends ChangeNotifier {
  final SocketService _socketService = SocketService();
  final NotificationService _notificationService = NotificationService();

  static const String _defaultServerUrl =
      'http://192.168.1.51:3000'; // sesuaikan IP Anda

  final List<Map<String, dynamic>> _announcements = [];
  bool _isConnected = false;
  bool _isLoading = false;
  String? _errorMessage;
  bool _isDisposed = false;

  List<Map<String, dynamic>> get announcements =>
      List.unmodifiable(_announcements);
  bool get isConnected => _isConnected;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  void connectSocket({String serverUrl = _defaultServerUrl}) {
    _isLoading = true;
    _errorMessage = null;
    _isConnected = _socketService.isConnected;
    _safeNotifyListeners();

    _socketService.connect(
      serverUrl: serverUrl,
      onAnnouncementReceived: (data) async {
        _announcements.insert(0, data);
        _safeNotifyListeners();

        final senderName = data['senderName'] ?? 'Unknown';
        final message = data['message'] ?? '';

        await _notificationService.showNotification(
          title: 'Pengumuman dari $senderName',
          body: message,
        );
      },
      onConnected: () {
        _isConnected = true;
        _isLoading = false;
        _errorMessage = null;
        _safeNotifyListeners();
      },
      onDisconnected: () {
        _isConnected = false;
        _isLoading = false;
        _safeNotifyListeners();
      },
    );
  }

  bool sendAnnouncement({
    required String senderName,
    required String message,
  }) {
    final trimmedMessage = message.trim();
    if (trimmedMessage.isEmpty) {
      _errorMessage = 'Pesan pengumuman tidak boleh kosong';
      _safeNotifyListeners();
      return false;
    }

    if (!_socketService.isConnected) {
      _errorMessage = 'Tidak terhubung ke server';
      _safeNotifyListeners();
      return false;
    }

    _socketService.sendAnnouncement(
      senderName: senderName,
      message: trimmedMessage,
    );

    _announcements.insert(0, {
      'senderName': senderName,
      'message': trimmedMessage,
      'timestamp': DateTime.now().toIso8601String(),
    });
    _errorMessage = null;
    _safeNotifyListeners();
    return true;
  }

  void clearAnnouncements() {
    _announcements.clear();
    _safeNotifyListeners();
  }

  void clearError() {
    if (_errorMessage == null) return;
    _errorMessage = null;
    _safeNotifyListeners();
  }

  void disconnect() {
    _socketService.disconnect();
    _isConnected = false;
    _isLoading = false;
    _safeNotifyListeners();
  }

  void _safeNotifyListeners() {
    if (!_isDisposed) {
      notifyListeners();
    }
  }

  @override
  void dispose() {
    _isDisposed = true;
    _socketService.disconnect();
    super.dispose();
  }
}
