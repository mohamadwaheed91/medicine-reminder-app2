import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:easy_localization/easy_localization.dart';
import 'src/app.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();
  runApp(
    EasyLocalization(
      supportedLocales: [Locale('ar'), Locale('en')],
      path: 'assets/langs',
      fallbackLocale: Locale('ar'),
      child: ChangeNotifierProvider(
        create: (_) => AppModel(),
        child: MyApp(),
      ),
    ),
  );
}