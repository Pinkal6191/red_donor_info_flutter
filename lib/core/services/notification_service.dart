import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:red_donor_info_flutter/core/network/api_endpoints.dart';
import 'package:red_donor_info_flutter/core/network/base_service.dart';

class NotificationService with BaseService {
  FirebaseMessaging? _fcm;

  Future<void> initialize() async {
    try {
      _fcm = FirebaseMessaging.instance;
    } catch (e) {
      debugPrint("Firebase Messaging not initialized: $e");
      return;
    }

    // Request permissions for iOS
    NotificationSettings settings = await _fcm!.requestPermission(
      alert: true,
      badge: true,
      sound: true,
    );

    if (settings.authorizationStatus == AuthorizationStatus.authorized) {
      debugPrint('User granted permission');
    }

    // Handle foreground messages
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      debugPrint('Received foreground message: ${message.notification?.title}');
      // You can show a local notification here
    });

    // Handle message open app
    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
      debugPrint('Message clicked!');
    });
  }

  Future<String?> getToken() async {
    if (_fcm == null) return null;
    return await _fcm!.getToken();
  }

  Future<void> uploadToken(String donorId) async {
    if (_fcm == null) return;
    String? token = await getToken();
    if (token != null) {
      await apiRequest(
        url: ApiEndpoints.tokenStoreUrl,
        method: ApiMethod.post,
        onSuccess: (response) {
          debugPrint('Token uploaded successfully');
        },
        onError: (error) {
          debugPrint('Token upload failed: $error');
        },
        queries: {
          "token": token,
          "donor_id": donorId,
        },
      );
    }
  }
}
