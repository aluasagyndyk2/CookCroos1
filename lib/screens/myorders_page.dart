import 'package:flutter/material.dart';
import '../models/order_manager.dart';

class MyOrdersPage extends StatelessWidget {
  final OrdersManager ordersManager;

  const MyOrdersPage({
    super.key,
    required this.ordersManager,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        centerTitle: false,
        title: Text(
          'My Orders',
          style: textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.bold),
        ),
      ),
      body: ordersManager.orders.isEmpty
          ? Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.receipt_long, size: 80, color: Colors.grey[400]),
            const SizedBox(height: 16),
            Text('No orders yet', style: TextStyle(fontSize: 18, color: Colors.grey[600])),
            const SizedBox(height: 8),
            Text('Add items to cart and place an order', style: TextStyle(fontSize: 14, color: Colors.grey[500])),
          ],
        ),
      )
          : ListView.builder(
        itemCount: ordersManager.orders.length,
        itemBuilder: (context, index) {
          final order = ordersManager.orders[index];
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            child: ExpansionTile(
              leading: CircleAvatar(
                backgroundColor: colorScheme.primary.withOpacity(0.1),
                child: Icon(Icons.receipt, color: colorScheme.primary),
              ),
              title: Text('Order #${order.id.substring(order.id.length - 8)}', style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('${order.name} • ${order.type}'),
                  Text('${order.formattedDate} at ${order.formattedTime}'),
                ],
              ),
              trailing: Text(
                '\$${order.total.toStringAsFixed(2)}',
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Colors.green),
              ),
              children: [
                const Divider(),
                Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    children: order.items.map((cartItem) {
                      return ListTile(
                        leading: Text('x${cartItem.quantity}'),
                        title: Text(cartItem.item.name),
                        trailing: Text('\$${cartItem.totalPrice.toStringAsFixed(2)}'),
                      );
                    }).toList(),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}