import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:hello_world_tabs_app/providers/content_provider.dart';
import 'package:hello_world_tabs_app/screens/main_tab_screen.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => ContentProvider(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Hello World Tabs App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.indigo,
          brightness: Brightness.light,
        ),
        appBarTheme: const AppBarTheme(
          centerTitle: true,
          elevation: 2,
        ),
      ),
      home: const MainTabScreen(),
    );
  }
}