import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:pamana_quezon_app/pages/assign_page.dart';
import 'package:pamana_quezon_app/pages/history_page.dart';
import 'package:pamana_quezon_app/pages/reports_page.dart';
import 'package:pamana_quezon_app/pages/settings_page.dart';
import 'package:pamana_quezon_app/widgets/drawer_widget.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark.copyWith(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
        statusBarBrightness: Brightness.light,
        systemNavigationBarColor: Colors.white,
        systemNavigationBarIconBrightness: Brightness.dark,
        systemNavigationBarDividerColor: Colors.white,
      ),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        color: Colors.white,
        title: 'File Manager UI',
        theme: ThemeData(
          primarySwatch: Colors.brown,
          scaffoldBackgroundColor: Colors.white,
        ),
        home: const MainScreen(),
      ),
    );
  }
}

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0;
  bool _fabPressed = false;
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  final List<Widget> _pages = const [
    AssignPage(), // Updated to handle drawer trigger
    ReportsPage(),
    SizedBox.shrink(), // dummy for FAB
    HistoryPage(),
    SettingsPage(),
  ];

  void _onItemTapped(int index) {
    if (index == 2) return; // skip FAB dummy
    setState(() {
      _selectedIndex = index;
    });
  }

  void _onFabTap() async {
    setState(() => _fabPressed = true);
    await Future.delayed(const Duration(milliseconds: 150));
    setState(() => _fabPressed = false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      backgroundColor: Colors.white,
      drawer: const DrawerWidget(), // Drawer at top level
      body: Stack(
        children: [
          _pages[_selectedIndex], // Main content
          // Ensure drawer can overlay everything
        ],
      ),
      floatingActionButton: AnimatedScale(
        scale: _fabPressed ? 0.85 : 1.0,
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeInOut,
        child: SizedBox(
          width: 74,
          height: 74,
          child: FloatingActionButton(
            onPressed: _onFabTap,
            backgroundColor: const Color.fromARGB(255, 106, 58, 58),
            elevation: 6.0,
            shape: const CircleBorder(),
            child: const Icon(
              Icons.qr_code_scanner_rounded,
              color: Colors.white,
              size: 32,
            ),
          ),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.white,
        selectedLabelStyle: const TextStyle(
          fontSize: 10,
          fontWeight: FontWeight.w500,
          color: Colors.grey,
        ),
        unselectedLabelStyle: const TextStyle(
          fontSize: 10,
          fontWeight: FontWeight.w500,
          color: Colors.grey,
        ),
        selectedItemColor: Colors.grey,
        unselectedItemColor: Colors.grey,
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        items: [
          _buildNavItem("assets/icons/assignment.png", "Assign", 0),
          _buildNavItem("assets/icons/bar-chart.png", "Reports", 1),
          const BottomNavigationBarItem(icon: SizedBox.shrink(), label: ""),
          _buildNavItem("assets/icons/folder-outline.png", "History", 3),
          _buildNavItem("assets/icons/profile.png", "Settings", 4),
        ],
      ),
    );
  }

  BottomNavigationBarItem _buildNavItem(
    String assetPath,
    String label,
    int index,
  ) {
    final bool isSelected = _selectedIndex == index;

    return BottomNavigationBarItem(
      icon: AnimatedScale(
        scale: isSelected ? 1.2 : 1.0,
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeOutBack,
        child: Image.asset(
          assetPath,
          height: isSelected ? 28 : 24,
          width: isSelected ? 28 : 24,
          color: isSelected
              ? const Color.fromARGB(255, 106, 58, 58)
              : Colors.grey,
        ),
      ),
      label: label,
    );
  }
}
