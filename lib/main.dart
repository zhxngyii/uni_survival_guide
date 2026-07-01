import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'screens/home_screen.dart';
import 'screens/saved_screen.dart';
import 'screens/premium_screen.dart';

void main() {
  runApp(const UniSurvivalApp());
}

class UniSurvivalApp extends StatelessWidget {
  const UniSurvivalApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Uni Survival Guide',
      theme: ThemeData(
        useMaterial3: true,

        scaffoldBackgroundColor: const Color(0xFFF7F3E8),

        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF2E7D5B),
        ),

        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF2E7D5B),
          foregroundColor: Colors.white,
          elevation: 0,
          centerTitle: true,
        ),
      ),
      home: const MainNavigation(),
    );
  }
}

class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key});

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int _currentIndex = 0;

  bool _isPremium = false;

  final List<Widget> _pages = [
    const HomeScreen(),
    const SavedScreen(),
    const PremiumScreen(),
  ];

  @override
  void initState() {
    super.initState();
    _loadPremiumStatus();
  }

  Future<void> _loadPremiumStatus() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _isPremium = prefs.getBool('is_premium') ?? false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_currentIndex],

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,

        selectedItemColor: const Color(0xFF2E7D5B),
        unselectedItemColor: Colors.grey,

        backgroundColor: const Color(0xFFFFFBF2),
        type: BottomNavigationBarType.fixed,
        elevation: 8,

        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_rounded),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.bookmark_rounded),
            label: 'Saved',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.workspace_premium_rounded),
            label: 'Premium',
          ),
        ],
      ),
    );
  }
}