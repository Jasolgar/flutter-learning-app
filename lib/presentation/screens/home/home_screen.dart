import 'package:flutter/material.dart';
import 'package:flutter_application_1/presentation/screens/forms/form_screen.dart';
import 'package:flutter_application_1/presentation/screens/home/dashboard_screen.dart';
import 'package:flutter_application_1/presentation/screens/products/product_list_screen.dart';
import 'package:flutter_application_1/presentation/screens/settings/settings_screen.dart';
import 'package:flutter_application_1/presentation/screens/widgets_showcase/widgets_screen.dart';

/// Shell widget that hosts the [NavigationBar] and switches between tabs
/// using an [IndexedStack] (keeps scroll position / state on each tab).
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;

  // Built once in initState so the DashboardScreen callback captures
  // _switchTab by reference and is not recreated on every rebuild.
  late final List<Widget> _screens;

  @override
  void initState() {
    super.initState();
    _screens = [
      DashboardScreen(onSwitchTab: _switchTab),
      const WidgetsScreen(),
      const ProductListScreen(),
      const FormScreen(),
      const SettingsScreen(),
    ];
  }

  void _switchTab(int index) => setState(() => _currentIndex = index);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(index: _currentIndex, children: _screens),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _currentIndex,
        onDestinationSelected: _switchTab,
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.widgets_outlined),
            selectedIcon: Icon(Icons.widgets),
            label: 'Widgets',
          ),
          NavigationDestination(
            icon: Icon(Icons.shopping_bag_outlined),
            selectedIcon: Icon(Icons.shopping_bag),
            label: 'Products',
          ),
          NavigationDestination(
            icon: Icon(Icons.edit_note_outlined),
            selectedIcon: Icon(Icons.edit_note),
            label: 'Form',
          ),
          NavigationDestination(
            icon: Icon(Icons.settings_outlined),
            selectedIcon: Icon(Icons.settings),
            label: 'Settings',
          ),
        ],
      ),
    );
  }
}
