import 'package:flutter/material.dart';
import 'sleep_calculator_screen.dart';
import 'tips_screen.dart';
import 'profile_screen.dart';

class HomeScreen extends StatefulWidget {
  final String username;
  final VoidCallback onLogout;

  const HomeScreen({
    super.key,
    required this.username,
    required this.onLogout,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  late final List<Widget> _pages;

  @override
  void initState() {
    super.initState();
    _pages = [
      // Page 1: Calculate Bedtime (Input: Wake time -> Output: Bedtime)
      // So mode is 'wake' (I want to wake at...)
      SleepCalculatorScreen(
        username: widget.username,
        initialMode: 'wake',
        showToggle: false,
      ),
      // Page 2: Calculate Wake Time (Input: Sleep time -> Output: Wake time)
      // So mode is 'sleep' (I am sleeping at...)
      SleepCalculatorScreen(
        username: widget.username,
        initialMode: 'sleep',
        showToggle: false,
      ),
      // Page 3: Tips
      const TipsScreen(),
      // Page 4: Profile
      ProfileScreen(
        username: widget.username,
        onLogout: widget.onLogout,
      ),
    ];
  }

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    final primaryColor = Theme.of(context).colorScheme.primary;
    final surfaceColor = Theme.of(context).colorScheme.surface;

    return Scaffold(
      body: IndexedStack(
        index: _selectedIndex,
        children: _pages,
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          border: Border(top: BorderSide(color: Colors.white.withOpacity(0.1))),
          color: surfaceColor.withOpacity(0.9),
        ),
        child: BottomNavigationBar(
          items: const <BottomNavigationBarItem>[
            BottomNavigationBarItem(
              icon: Icon(Icons.nights_stay),
              label: 'Bedtime', // حساب وقت النوم
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.wb_sunny),
              label: 'Wake Up', // حساب وقت الاستيقاظ
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.tips_and_updates),
              label: 'Tips', // نصائح
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person),
              label: 'Profile', // بروفايل
            ),
          ],
          currentIndex: _selectedIndex,
          selectedItemColor: primaryColor,
          unselectedItemColor: Colors.white54,
          backgroundColor: Colors.transparent, // Handled by Container
          type: BottomNavigationBarType.fixed, // Needed for 4+ items
          elevation: 0,
          onTap: _onItemTapped,
          showUnselectedLabels: true,
          selectedLabelStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
          unselectedLabelStyle: const TextStyle(fontSize: 10),
        ),
      ),
    );
  }
}