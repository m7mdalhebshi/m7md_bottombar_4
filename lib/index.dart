import 'Account.dart';
import 'Home.dart';
import 'Settings.dart';
import 'Search.dart';
import 'package:flutter/material.dart';

class Index extends StatefulWidget {
  const Index({super.key});

  @override
  State<Index> createState() => _IndexState();
}

class _IndexState extends State<Index> {
  int _bottomNavbar = 0;

  final List<Widget> _pages = [
    const Home(),
    Search(),
    const Settings(),
    const Account(),
  ];

  String _gettitle(int index) {
    switch (index) {
      case 0:
        return 'الرئيسية';
      case 1:
        return 'البحث';
      case 2:
        return 'الإعدادات';
      case 3:
        return 'الحساب';
      default:
        return 'التطبيق';
    }
  }

  static const Color _darkBrown = Color(0xFF5C4033);
  static const Color _lightBeige = Color(0xFFF5E6D3);
  static const Color _mutedBeige = Color(0xFFBFA58A);
  static const Color _cream = Color(0xFFF8F1E4);

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: _lightBeige,
        appBar: AppBar(
          elevation: 0,
          backgroundColor: _darkBrown,
          centerTitle: true,
          title: Text(
            _gettitle(_bottomNavbar),
            style: const TextStyle(
              color: _cream,
              fontWeight: FontWeight.w600,
              letterSpacing: 1,
            ),
          ),
          iconTheme: const IconThemeData(color: _cream),
        ),
        body: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Color(0xFFF8F1E4), Color(0xFFF1E0C5)],
            ),
          ),
          child: IndexedStack(index: _bottomNavbar, children: _pages),
        ),
        bottomNavigationBar: Theme(
          data: Theme.of(context).copyWith(
            splashColor: Colors.transparent,
            highlightColor: Colors.transparent,
          ),
          child: BottomNavigationBar(
            type: BottomNavigationBarType.fixed,
            backgroundColor: _darkBrown,
            currentIndex: _bottomNavbar,
            onTap: (index) {
              setState(() {
                _bottomNavbar = index;
              });
            },
            selectedItemColor: _cream,
            unselectedItemColor: _mutedBeige,
            selectedIconTheme: const IconThemeData(size: 28),
            unselectedIconTheme: const IconThemeData(size: 24),
            selectedLabelStyle: const TextStyle(fontWeight: FontWeight.w600),
            unselectedLabelStyle: const TextStyle(fontWeight: FontWeight.w500),
            items: const [
              BottomNavigationBarItem(
                label: 'الرئيسية',
                icon: Icon(Icons.home_rounded),
              ),
              BottomNavigationBarItem(
                label: 'البحث',
                icon: Icon(Icons.search_sharp),
              ),
              BottomNavigationBarItem(
                label: 'الإعدادات',
                icon: Icon(Icons.settings_applications),
              ),
              BottomNavigationBarItem(
                label: 'الحساب',
                icon: Icon(Icons.account_circle),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
