import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import '../models/restaurant.dart';
import '../models/cart_manager.dart';
import '../models/order_manager.dart';
import '../components/restaurant_item.dart';
import '../components/item_details.dart';
import '../constants.dart';
import 'checkout_page.dart';

class RestaurantPage extends StatefulWidget {
  final Restaurant restaurant;
  const RestaurantPage({super.key, required this.restaurant});

  @override
  State<RestaurantPage> createState() => _RestaurantPageState();
}

class _RestaurantPageState extends State<RestaurantPage> {
  static const double desktopThreshold = 700;
  static const double maxWidth = 1000;
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  void _openCartDrawer() => _scaffoldKey.currentState?.openEndDrawer();

  void _showBottomSheet(Item item) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      constraints: const BoxConstraints(maxWidth: 480),
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (context) => ItemDetails(item: item, quantityUpdated: () => setState(() {})),
    );
  }

  @override
  Widget build(BuildContext context) {
    final cartManager = Provider.of<CartManager>(context);
    final ordersManager = Provider.of<OrdersManager>(context);
    final screenWidth = MediaQuery.of(context).size.width;
    final constrainedWidth = screenWidth > desktopThreshold ? (screenWidth * 0.9).clamp(0.0, maxWidth) : screenWidth;

    return Scaffold(
      key: _scaffoldKey,
      body: Center(
        child: SizedBox(
          width: constrainedWidth,
          child: CustomScrollView(slivers: [
            _buildSliverAppBar(),
            _buildInfoSection(),
            _buildGridViewSection(screenWidth),
          ]),
        ),
      ),
      floatingActionButton: cartManager.cartItems.isEmpty
          ? null
          : FloatingActionButton.extended(
        onPressed: _openCartDrawer,
        icon: const Icon(Icons.shopping_cart),
        label: Text('${cartManager.totalItems} items - \$${cartManager.totalCost.toStringAsFixed(2)}'),
        backgroundColor: Theme.of(context).colorScheme.primary,
      ),
      endDrawer: SizedBox(
        width: 450,
        child: CheckoutPage(
          cartManager: cartManager,
          didUpdate: () => setState(() {}),
          onSubmit: (order) {
            ordersManager.addOrder(order);
            cartManager.resetCart();
            context.pop();
            context.go('/${YummyTab.orders.value}');
            ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Order placed! Check Orders tab')));
          },
        ),
      ),
    );
  }

  SliverAppBar _buildSliverAppBar() {
    return SliverAppBar(
      pinned: true,
      expandedHeight: 300.0,
      flexibleSpace: FlexibleSpaceBar(
        background: Stack(fit: StackFit.expand, children: [
          Image.asset(widget.restaurant.imageUrl, fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => Container(color: Colors.grey[300], child: const Icon(Icons.restaurant, size: 80))),
          Container(decoration: BoxDecoration(gradient: LinearGradient(
            begin: Alignment.topCenter, end: Alignment.bottomCenter,
            colors: [Colors.black.withValues(alpha: 0.3), Colors.transparent, Colors.black.withValues(alpha: 0.5)],
          ))),
          const Positioned(bottom: 16, left: 16, child: CircleAvatar(radius: 30, backgroundColor: Colors.white, child: Icon(Icons.store))),
        ]),
      ),
    );
  }

  SliverToBoxAdapter _buildInfoSection() {
    final textTheme = Theme.of(context).textTheme;
    return SliverToBoxAdapter(
      child: Card(
        margin: const EdgeInsets.all(16),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(children: [
                Expanded(child: Text(widget.restaurant.name, style: textTheme.headlineLarge?.copyWith(fontWeight: FontWeight.bold))),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(color: Colors.amber.withValues(alpha: 0.2), borderRadius: BorderRadius.circular(20)),
                  child: Row(children: [const Icon(Icons.star, color: Colors.amber, size: 18), const SizedBox(width: 4), Text('4.5')]),
                ),
              ]),
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(color: Theme.of(context).colorScheme.primary.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(20)),
                child: Text(widget.restaurant.attributes, style: TextStyle(color: Theme.of(context).colorScheme.primary)),
              ),
              const SizedBox(height: 16),
              Row(children: [
                Icon(Icons.location_on, size: 18, color: Colors.grey[500]),
                const SizedBox(width: 8),
                Expanded(child: Text(widget.restaurant.address, style: TextStyle(color: Colors.grey[600]))),
              ]),
            ],
          ),
        ),
      ),
    );
  }

  SliverToBoxAdapter _buildGridViewSection(double screenWidth) {
    final columns = screenWidth > desktopThreshold ? 2 : 1;
    return SliverToBoxAdapter(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8), child: Text('🍽️ MENU', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold))),
          GridView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: columns, mainAxisSpacing: 16, crossAxisSpacing: 16, childAspectRatio: 3.5,
            ),
            itemCount: widget.restaurant.items.length,
            itemBuilder: (context, index) {
              final item = widget.restaurant.items[index];
              return InkWell(onTap: () => _showBottomSheet(item), borderRadius: BorderRadius.circular(16), child: RestaurantItem(item: item));
            },
          ),
        ],
      ),
    );
  }
}