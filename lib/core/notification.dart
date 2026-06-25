// ignore_for_file: unused_import, avoid_print

import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/timezone.dart' as tz;
import 'package:timezone/data/latest.dart' as tz;

class NotificationService {
  static final NotificationService _instance = NotificationService._internal();
  factory NotificationService() => _instance;
  NotificationService._internal();

  final FlutterLocalNotificationsPlugin _plugin =
    FlutterLocalNotificationsPlugin();

  Future<void> init() async {
    const android = AndroidInitializationSettings('@mipmap/ic_launcher');
    const settings = InitializationSettings(android: android);
    await _plugin.initialize(settings);

    tz.initializeTimeZones(); 
    tz.setLocalLocation(tz.getLocation('Asia/Tashkent'));

    await _plugin
    .resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>()
    ?.requestNotificationsPermission();
  }

  Future<void> scheduleNotification({
    required int id,
    required String title,
    required DateTime scheduledTime,
  }) async {
    print('Notification scheduled for: $scheduledTime');
    print('Current time: ${DateTime.now()}');

    if (scheduledTime.isBefore(DateTime.now())) { 
      print('Skipped — time already passed!');
      return;
    }
    await _plugin.zonedSchedule(
      id,
      title,
        'Deadline Is Coming!', 
      tz.TZDateTime.from(scheduledTime, tz.local),
    const NotificationDetails(
      android: AndroidNotificationDetails(
        'todo_channel',
        'Todo Notifications',
        importance: Importance.high,
        priority: Priority.high,
      ),
    ),
    androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
    uiLocalNotificationDateInterpretation:
        UILocalNotificationDateInterpretation.absoluteTime,
  );
}
  Future<void> cancelNotification(int id) async {
    await _plugin.cancel(id);
  }
}