import 'package:flutter/material.dart';

enum ColorSelection {
  babyBlue('Baby Blue', Color(0xFF89CFF0)),  // Baby Blue по умолчанию
  deepPurple('Deep Purple', Colors.deepPurple),
  purple('Purple', Colors.purple),
  indigo('Indigo', Colors.indigo),
  blue('Blue', Colors.blue),
  teal('Teal', Colors.teal),
  green('Green', Colors.green),
  yellow('Yellow', Colors.yellow),
  orange('Orange', Colors.orange),
  deepOrange('Deep Orange', Colors.deepOrange),
  pink('Pink', Colors.pink);

  const ColorSelection(this.label, this.color);
  final String label;
  final Color color;
}

enum YummyTab {
  home(0, 'Explore', Icons.explore_outlined),
  orders(1, 'Orders', Icons.receipt_long_outlined),
  account(2, 'Account', Icons.person_outline);

  const YummyTab(this.value, this.label, this.icon);
  final int value;
  final String label;
  final IconData icon;
}