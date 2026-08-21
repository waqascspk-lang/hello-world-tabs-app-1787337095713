import 'package:flutter/material.dart';
import 'package:hello_world_tabs_app/models/card_item.dart';

class ContentProvider with ChangeNotifier {
  final List<CardItem> _cards = [
    CardItem(
      title: 'Welcome to Flutter',
      description: 'Flutter is Google\'s UI toolkit for building beautiful, natively compiled applications for mobile, web, and desktop from a single codebase.',
      icon: Icons.rocket_launch,
    ),
    CardItem(
      title: 'State Management',
      description: 'The Provider package provides a wrapper around InheritedWidget to make state management easier and more scalable.',
      icon: Icons.sync,
    ),
    CardItem(
      title: 'Material 3',
      description: 'This app utilizes Material 3 design principles for a modern, adaptive, and accessible user interface.',
      icon: Icons.palette,
    ),
    CardItem(
      title: 'Fast Development',
      description: 'Experience the power of Hot Reload, allowing you to see changes in your code instantly without restarting the app.',
      icon: Icons.bolt,
    ),
  ];

  List<CardItem> get cards => [..._cards];

  void addCard(CardItem card) {
    _cards.add(card);
    notifyListeners();
  }

  void removeCard(int index) {
    _cards.removeAt(index);
    notifyListeners();
  }
}