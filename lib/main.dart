import 'package:flutter/material.dart';
import 'services/logger_service.dart';
import 'pages/home_page.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await LoggerService().init();
  runApp(const WordApp());
}

class WordApp extends StatelessWidget {
  const WordApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: '日文單字複習',
      theme: ThemeData(useMaterial3: true),
      home: const HomePage(),
    );
  }
}