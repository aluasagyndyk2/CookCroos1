import 'package:flutter/material.dart';
import 'cart_manager.dart';

class Order {
  final String id;
  final String name;
  final DateTime date;
  final TimeOfDay time;
  final String type;
  final List<CartItem> items;
  final double total;

  Order({
    required this.id,
    required this.name,
    required this.date,
    required this.time,
    required this.type,
    required this.items,
    required this.total,
  });

  String get formattedDate => '${date.day}/${date.month}/${date.year}';

  String get formattedTime {
    final hour = time.hour.toString().padLeft(2, '0');
    final minute = time.minute.toString().padLeft(2, '0');
    return '$hour:$minute';
  }
}

class OrdersManager extends ChangeNotifier {
  final List<Order> _orders = [];

  List<Order> get orders => _orders;
  int get totalOrders => _orders.length;

  void addOrder(Order order) {
    _orders.add(order);
    notifyListeners();
  }
}