import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import 'constants.dart';
import 'screens/explore_page.dart';
import 'screens/myorders_page.dart';
import 'screens/account_page.dart';
import 'models/cart_manager.dart';
import 'models/order_manager.dart';

class Home extends StatefulWidget {
  final void Function(bool useLightMode) changeTheme;
  final void Function(int value) changeColor;
  final ColorSelection colorSelected;
  final int tab;

  const Home({
    super.key,
    required this.changeTheme,
    required this.changeColor,
    required this.colorSelected,
    required this.tab,
  });

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  late int _selectedIndex;

  @override
  void initState() {
    super.initState();
    _selectedIndex = widget.tab;
  }

  void _onTabSelected(int index) {
    setState(() => _selectedIndex = index);
    context.go('/${YummyTab.values[index].value}');
  }

  @override
  Widget build(BuildContext context) {
    final ordersManager = Provider.of<OrdersManager>(context);
    const Color babyBlue = Color(0xFF89CFF0);

    // УБРАЛИ const перед ExplorePage() и AccountPage()
    final List<Widget> pages = <Widget>[
      ExplorePage(),      // ← убрали const
      MyOrdersPage(ordersManager: ordersManager),
      AccountPage(),      // ← убрали const
    ];

    return Scaffold(
      body: IndexedStack(index: _selectedIndex, children: pages),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: babyBlue.withValues(alpha: 0.1),
              blurRadius: 20,
              offset: const Offset(0, -5),
            ),
          ],
        ),
        child: NavigationBar(
          selectedIndex: _selectedIndex,
          onDestinationSelected: _onTabSelected,
          elevation: 0,
          backgroundColor: Colors.white,
          indicatorColor: babyBlue.withValues(alpha: 0.15),
          labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
          destinations: const <NavigationDestination>[
            NavigationDestination(
              icon: Icon(Icons.explore_outlined),
              selectedIcon: Icon(Icons.explore, color: Color(0xFF89CFF0)),
              label: 'Explore',
            ),
            NavigationDestination(
              icon: Icon(Icons.receipt_long_outlined),
              selectedIcon: Icon(Icons.receipt_long, color: Color(0xFF89CFF0)),
              label: 'Orders',
            ),
            NavigationDestination(
              icon: Icon(Icons.person_outline),
              selectedIcon: Icon(Icons.person, color: Color(0xFF89CFF0)),
              label: 'Account',
            ),
          ],
        ),
      ),
    );
  }
}