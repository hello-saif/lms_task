import 'package:flutter/material.dart';
import 'package:get/get_utils/src/extensions/internacionalization.dart';
import 'package:ims_task/assets_helper/app_colors.dart';
import 'package:ims_task/constants/text_font_style.dart';
import 'package:ims_task/features/courses/presentation/courses_screen.dart';
import 'package:ims_task/features/home/presentation/dashboard_screen.dart';
import 'package:ims_task/features/profile/presentation/profile_screen.dart';

class NavigationBar extends StatefulWidget {
  final int? pageNum;

  const NavigationBar({super.key, this.pageNum});

  @override
  State<NavigationBar> createState() => _NavigationBarState();
}

class _NavigationBarState extends State<NavigationBar> {
  late int _currentIndex;

  @override
  void initState() {
    super.initState();
    _currentIndex = (widget.pageNum ?? 0).clamp(0, 3);
  }

  static const List<Widget> _screens = [
    DashboardScreen(),
    CoursesScreen(),
    _TabPlaceholder(title: 'My Courses'),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(index: _currentIndex, children: _screens),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.white,
        selectedItemColor: AppColors.primaryColor,
        unselectedItemColor: Colors.grey,
        items: [
          BottomNavigationBarItem(
            icon: const Icon(Icons.home_outlined),
            activeIcon: const Icon(Icons.home),
            label: 'Home'.tr,
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.menu_book_outlined),
            activeIcon: const Icon(Icons.menu_book),
            label: 'Courses'.tr,
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.play_circle_outline),
            activeIcon: const Icon(Icons.play_circle),
            label: 'My Courses'.tr,
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.person),
            activeIcon: const Icon(Icons.person),
            label: 'Profile'.tr,
          ),
        ],
      ),
    );
  }
}

class _TabPlaceholder extends StatelessWidget {
  final String title;

  const _TabPlaceholder({required this.title});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Center(child: Text(title.tr, style: TextFontStyle.authTitle)),
    );
  }
}
