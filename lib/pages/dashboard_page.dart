import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';
import 'package:remindocs_app/constants/app_colors.dart';
import 'package:remindocs_app/pages/bottom_pages/calendar_page.dart';
import 'package:remindocs_app/pages/bottom_pages/documents_page.dart';
import 'package:remindocs_app/pages/bottom_pages/home_page.dart';
import 'package:remindocs_app/pages/bottom_pages/reminders_page.dart';
import 'package:remindocs_app/pages/bottom_pages/settings_page.dart';

class DashboardPage extends StatefulWidget {
  const new({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  int _selectedIndex = 0;
  
  List <Widget> lstBottomPage = [
    const HomePage(),
    const CalendarPage(),
    const RemindersPage(),
    const DocumentsPage(),
    const SettingsPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: lstBottomPage[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            label: 'Home',
          ),
           BottomNavigationBarItem(
            icon: Icon(Icons.calendar_month),
            label: 'Calendar',
          ),
           BottomNavigationBarItem(
            icon: Icon(Icons.notifications_outlined),
            label: 'Reminders',
          ),
           BottomNavigationBarItem(
            icon: Icon(Icons.folder_outlined),
            label: 'Documents',
          ),
           BottomNavigationBarItem(
            icon: Icon(Icons.settings_outlined),
            label: 'Settings',
          ),
        ],
        backgroundColor: AppColors.background,
        selectedItemColor: AppColors.primaryBlue,
        unselectedItemColor: AppColors.greyText,
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
      ),
    );
  }
}