import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import 'constants.dart';
import 'home.dart';
import 'models/auth.dart';
import 'models/cart_manager.dart';
import 'models/order_manager.dart';
import 'models/restaurant.dart';
import 'screens/login_page.dart';
import 'screens/restaurant_page.dart';
import 'api/mock_yummy_service.dart';

void main() {
  runApp(const Yummy());
}

class Yummy extends StatelessWidget {
  const Yummy({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthManager()),
        ChangeNotifierProvider(create: (_) => CartManager()),
        ChangeNotifierProvider(create: (_) => OrdersManager()),
      ],
      child: const YummyApp(),
    );
  }
}

class YummyApp extends StatefulWidget {
  const YummyApp({super.key});

  @override
  State<YummyApp> createState() => _YummyAppState();
}

class _YummyAppState extends State<YummyApp> {
  ThemeMode themeMode = ThemeMode.light;
  ColorSelection colorSelected = ColorSelection.babyBlue;

  List<Restaurant> _restaurants = [];

  @override
  void initState() {
    super.initState();
    _loadRestaurants();
  }

  Future<void> _loadRestaurants() async {
    final service = MockYummyService();
    final data = await service.getExploreData();
    setState(() {
      _restaurants = data.restaurants;
    });
  }

  void changeThemeMode(bool useLightMode) {
    setState(() {
      themeMode = useLightMode ? ThemeMode.light : ThemeMode.dark;
    });
  }

  void changeColor(int value) {
    setState(() {
      colorSelected = ColorSelection.values[value];
    });
  }

  Future<String?> _appRedirect(BuildContext context, GoRouterState state) async {
    final auth = Provider.of<AuthManager>(context, listen: false);
    await Future.delayed(const Duration(milliseconds: 100));

    final bool isLoggedIn = auth.isLoggedIn;
    final String location = state.matchedLocation;

    if (!isLoggedIn) return '/login';
    if (isLoggedIn && location == '/login') return '/0';
    return null;
  }

  late final GoRouter _router = GoRouter(
    initialLocation: '/login',
    redirect: _appRedirect,
    routes: [
      GoRoute(
        path: '/login',
        name: 'login',
        builder: (context, state) => const LoginPage(),
      ),
      GoRoute(
        path: '/:tab',
        name: 'home',
        builder: (context, state) {
          final tab = int.tryParse(state.pathParameters['tab'] ?? '0') ?? 0;
          return Home(
            changeTheme: changeThemeMode,
            changeColor: changeColor,
            colorSelected: colorSelected,
            tab: tab,
          );
        },
        routes: [
          GoRoute(
            path: 'restaurant/:id',
            name: 'restaurant',
            builder: (context, state) {
              final id = state.pathParameters['id'] ?? '0';
              final restaurant = _restaurants.firstWhere(
                    (r) => r.id == id,
                orElse: () => _restaurants.isNotEmpty ? _restaurants[0] : Restaurant(
                  id: '1',
                  name: 'Taco Place',
                  imageUrl: 'assets/images/taco_place.jpg',
                  attributes: 'Mexican • \$\$',
                  address: '123 Main St',
                  deliveryTime: '20 min',
                  items: [],
                ),
              );
              return RestaurantPage(restaurant: restaurant);
            },
          ),
        ],
      ),
    ],
  );

  @override
  Widget build(BuildContext context) {
    const Color babyBlue = Color(0xFF89CFF0);

    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      title: 'Yummy',
      routerConfig: _router,
      themeMode: themeMode,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: babyBlue,
          primary: babyBlue,
          brightness: Brightness.light,
        ),
        useMaterial3: true,
        brightness: Brightness.light,
        scaffoldBackgroundColor: Colors.white,
        appBarTheme: const AppBarTheme(
          centerTitle: false,
          elevation: 0,
          backgroundColor: Colors.white,
          foregroundColor: Color(0xFF89CFF0),
          titleTextStyle: TextStyle(
            color: Color(0xFF89CFF0),
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        floatingActionButtonTheme: const FloatingActionButtonThemeData(
          backgroundColor: Color(0xFF89CFF0),
          foregroundColor: Colors.white,
        ),
        navigationBarTheme: NavigationBarThemeData(
          indicatorColor: babyBlue.withValues(alpha: 0.15),
          labelTextStyle: WidgetStateProperty.resolveWith((states) {
            if (states.contains(WidgetState.selected)) {
              return const TextStyle(color: Color(0xFF89CFF0), fontWeight: FontWeight.bold);
            }
            return const TextStyle(color: Colors.grey);
          }),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: babyBlue,
            foregroundColor: Colors.white,
            elevation: 0,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            minimumSize: const Size(double.infinity, 50),
          ),
        ),
        iconTheme: const IconThemeData(color: Color(0xFF89CFF0)),
      ),
      darkTheme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: babyBlue,
          primary: babyBlue,
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
        brightness: Brightness.dark,
        appBarTheme: const AppBarTheme(
          centerTitle: false,
          elevation: 0,
          backgroundColor: Color(0xFF1A1A2E),
          foregroundColor: Colors.white,
        ),
      ),
    );
  }
}