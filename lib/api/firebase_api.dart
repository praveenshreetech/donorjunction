import 'dart:convert';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

final localNotification = FlutterLocalNotificationsPlugin();

const androidChannel = AndroidNotificationChannel(
  'high_importance_channel',
  'High Importance Notifications',
  description: 'This channel is used for important notifications',
  importance: Importance.defaultImportance,
);

Future<void> handleBackgroundMessage(RemoteMessage message) async {}

void handleMessage(RemoteMessage? message) {
  if (message == null) return;
}

Future initPushNotifications() async {
  await FirebaseMessaging.instance.setForegroundNotificationPresentationOptions(
      alert: true, badge: true, sound: true);

  FirebaseMessaging.instance.getInitialMessage().then(handleMessage);

  FirebaseMessaging.onMessageOpenedApp.listen(handleMessage);

  FirebaseMessaging.onBackgroundMessage(handleBackgroundMessage);

  FirebaseMessaging.onMessage.listen((message) {
    final notification = message.notification;
    if (notification == null) return;
    debugPrint("Title: ${message.notification!.title}");
    debugPrint("Body: ${message.notification!.body}");
    debugPrint(": ${message.data['p_id']}");
    // if (Get.isRegistered<PostViewConroller>()) {
    //   print("MyController is already registered.");
    // } else {
    //   print("MyController is not registered.");
    // }

    localNotification.show(
      notification.hashCode,
      notification.title,
      notification.body,
      NotificationDetails(
        android: AndroidNotificationDetails(
            androidChannel.id, androidChannel.name,
            channelDescription: androidChannel.description, playSound: true),
      ),
      payload: jsonEncode(message.toMap()),
    );
  });
}

Future initLocalNotifications() async {
  const settings = InitializationSettings(
      android: AndroidInitializationSettings('app_icon'),
      iOS: DarwinInitializationSettings());
  await localNotification.initialize(
    settings,
  );
  final platform = localNotification.resolvePlatformSpecificImplementation<
      AndroidFlutterLocalNotificationsPlugin>();
  await platform?.createNotificationChannel(androidChannel);
}

class FirebaseApi {
  final firebasemessaging = FirebaseMessaging.instance;
  Future<String> initNotifications() async {
    await firebasemessaging.requestPermission();
    final fcmToken = await firebasemessaging.getToken();
    initPushNotifications();
    initLocalNotifications();
    return fcmToken ?? "";
  }
}
