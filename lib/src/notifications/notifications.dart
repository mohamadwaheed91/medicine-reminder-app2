import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/timezone.dart' as tz;
import 'package:timezone/data/latest_all.dart' as tzdata;
import 'package:flutter/material.dart';

typedef NotificationCallback = void Function(String? payload);

class NotificationService {
  static final NotificationService _instance = NotificationService._internal();
  factory NotificationService() => _instance;
  NotificationService._internal();

  final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin = FlutterLocalNotificationsPlugin();
  NotificationCallback? onNotification;

  Future<void> init([NotificationCallback? onNotificationCallback]) async {
    onNotification = onNotificationCallback;
    tzdata.initializeTimeZones();
    const android = AndroidInitializationSettings('@mipmap/ic_launcher');
    const ios = DarwinInitializationSettings();
    const initSettings = InitializationSettings(android: android, iOS: ios);
    await flutterLocalNotificationsPlugin.initialize(initSettings,
      onDidReceiveNotificationResponse: (NotificationResponse response) {
        // called when user taps the notification
        if (onNotification != null) onNotification!(response.payload);
      },
      onDidReceiveBackgroundNotificationResponse: (NotificationResponse response) {
        // background callback - best-effort placeholder
      }
    );
  }

  Future<void> showImmediate(int id, String title, String body, {String? payload, String? sound}) async {
    final androidDetails = AndroidNotificationDetails('med_channel', 'Medicine',
      channelDescription: 'Medicine reminders',
      importance: Importance.max,
      priority: Priority.high,
      fullScreenIntent: true,
      sound: sound != null ? RawResourceAndroidNotificationSound(sound) : null
    );
    final details = NotificationDetails(android: androidDetails);
    await flutterLocalNotificationsPlugin.show(id, title, body, details, payload: payload);
  }

  Future<void> scheduleDaily(int id, String title, tz.TZDateTime scheduledDate, String? sound, {String? payload}) async {
    final androidDetails = AndroidNotificationDetails('med_channel', 'Medicine', channelDescription: 'Medicine reminders',
      importance: Importance.max, priority: Priority.high, sound: sound != null ? RawResourceAndroidNotificationSound(sound) : null);
    final details = NotificationDetails(android: androidDetails);
    await flutterLocalNotificationsPlugin.zonedSchedule(
      id,
      title,
      'حان موعد الدواء',
      scheduledDate,
      details,
      androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
      uiLocalNotificationDateInterpretation: UILocalNotificationDateInterpretation.absoluteTime,
      matchDateTimeComponents: DateTimeComponents.time,
      payload: payload
    );
  }
}