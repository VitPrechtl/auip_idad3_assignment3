import 'package:flutter/material.dart';
import 'pages/chat_page.dart';
import 'pages/shop_page.dart';
import 'pages/bookings_page.dart';

void main() {
  runApp(const HotelGuestAssistantApp());
}

class HotelGuestAssistantApp extends StatefulWidget {
  const HotelGuestAssistantApp({super.key});

  @override
  State<HotelGuestAssistantApp> createState() => _HotelGuestAssistantAppState();
}

class _HotelGuestAssistantAppState extends State<HotelGuestAssistantApp> {
  ThemeMode _themeMode = ThemeMode.system;

  void _toggleTheme() {
    setState(() {
      if (_themeMode == ThemeMode.dark) _themeMode = ThemeMode.light;
      else if (_themeMode == ThemeMode.light) _themeMode = ThemeMode.dark;
      else _themeMode = ThemeMode.dark;
    });
  }

  @override
  Widget build(BuildContext context) {
    final light = ThemeData(
      colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
      useMaterial3: true,
      scaffoldBackgroundColor: const Color(0xFFF6F7FB),
      appBarTheme: const AppBarTheme(
        elevation: 1,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black87,
      ),
      cardTheme: CardThemeData(
        elevation: 2,
        margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10))),
      ),
    );

    final dark = ThemeData.dark().copyWith(
      useMaterial3: true,
      cardTheme: CardThemeData(
        elevation: 2,
        margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10))),
      ),
    );

    return MaterialApp(
      title: 'Hotel Guest Assistant',
      theme: light,
      darkTheme: dark,
      themeMode: _themeMode,
      home: MainShell(themeMode: _themeMode, onToggleTheme: _toggleTheme),
    );
  }
}

class MainShell extends StatefulWidget {
  final ThemeMode themeMode;
  final VoidCallback onToggleTheme;
  const MainShell({super.key, required this.themeMode, required this.onToggleTheme});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _selectedIndex = 0;

  static const List<Widget> _pages = <Widget>[
    ChatPage(),
    ShopPage(),
    BookingsPage(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Hotel Guest Assistant'),
        actions: [
          IconButton(
            tooltip: 'Toggle theme',
            icon: Icon(widget.themeMode == ThemeMode.dark ? Icons.dark_mode : Icons.light_mode),
            onPressed: widget.onToggleTheme,
          ),
          const SizedBox(width: 50),
        ],
      ),
      body: _pages.elementAt(_selectedIndex),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: _onItemTapped,
        destinations: const [
          NavigationDestination(icon: Icon(Icons.chat_bubble), label: 'Chat'),
          NavigationDestination(icon: Icon(Icons.shopping_bag), label: 'Shop'),
          NavigationDestination(icon: Icon(Icons.event), label: 'Bookings'),
        ],
      ),
    );
  }
}
