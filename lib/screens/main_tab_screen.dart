import 'package:flutter/material.dart';
import 'package:hello_world_tabs_app/screens/home_tab.dart';
import 'package:hello_world_tabs_app/screens/cards_tab.dart';

class MainTabScreen extends StatelessWidget {
  const MainTabScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Hello World App'),
          bottom: const TabBar(
            tabs: [
              Tab(
                text: 'Home',
                icon: Icon(Icons.home),
              ),
              Tab(
                text: 'Cards',
                icon: Icon(Icons.style),
              ),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            HomeTab(),
            CardsTab(),
          ],
        ),
      ),
    );
  }
}