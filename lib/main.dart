import 'package:flutter/material.dart';

import 'screens/home_page.dart';

void main() {
  runApp(const RenovateApp());
}

class RenovateApp extends StatefulWidget {
  const RenovateApp({super.key});

  @override
  State<RenovateApp> createState() => _RenovateAppState();
}

class _RenovateAppState extends State<RenovateApp> {
  bool isDark = false;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Renovate',
      debugShowCheckedModeBanner: false,
      //remove red DEBUG banner
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFB85042),
        ), //box color
      ),
      darkTheme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFB85042),
          brightness: Brightness.dark,
        ),
      ),
      themeMode: isDark ? ThemeMode.dark : ThemeMode.light,
      home: HomePage(
        isDark: isDark,
        onToggleTheme: () {
          setState(() {
            isDark = !isDark;
          });
        },
      ),
    );
  }
}
