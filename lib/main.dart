import 'package:flutter/material.dart';
import 'my_page.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        theme: ThemeData(
            scaffoldBackgroundColor: const Color.fromARGB(255, 249, 245, 255),
            iconTheme:
                const IconThemeData(color: Color.fromARGB(255, 51, 10, 111))),
        home: const MyPage());
  }
}
