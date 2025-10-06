import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import 'models/medicine.dart';
import 'models/db.dart';
import 'screens/home.dart';
import 'notifications/notifications.dart';

class MyApp extends StatefulWidget {
  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  final NotificationService _notif = NotificationService();
  @override
  void initState() {
    super.initState();
    _notif.init(onNotificationCallback);
    DBProvider.db.initDB();
  }

  void onNotificationCallback(String? payload) {
    // This callback is called when notification is tapped or when app in foreground
    // You can handle navigation or show dialog by broadcasting to app via provider or navigatorKey.
    print('Notification callback: $payload');
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'منبه الدواء',
      localizationsDelegates: context.localizationDelegates,
      supportedLocales: context.supportedLocales,
      locale: context.locale,
      theme: ThemeData(primarySwatch: Colors.teal),
      home: HomeScreen(),
    );
  }
}

class AppModel extends ChangeNotifier {
  // simple model: reloads when needed
  void refresh() => notifyListeners();
}