import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../utils/app_colors.dart';
import 'app_scaffold.dart';

// Layout shared by the 5 main tabs (same idea as BasePage in ch4.4).
class BasePage extends StatefulWidget {
  final Widget body;
  final int index;
  final String? title;
  final String? subtitle;
  final bool showBack;
  final List<Widget>? actions;
  final PreferredSizeWidget? appBar;
  final Widget? floatingActionButton;

  const BasePage({
    super.key,
    required this.body,
    required this.index,
    this.title,
    this.subtitle,
    this.showBack = false,
    this.actions,
    this.appBar,
    this.floatingActionButton,
  });

  @override
  State createState() {
    return BasePageState();
  }
}

class BasePageState extends State<BasePage> {
  final List<String> routes = [
    '/home',
    '/calendar',
    '/add',
    '/notifications',
    '/profile',
  ];
  late int selectedIndex;

  @override
  void initState() {
    super.initState();
    selectedIndex = widget.index;
  }

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      title: widget.title,
      subtitle: widget.subtitle,
      showBack: widget.showBack,
      actions: widget.actions,
      appBar: widget.appBar,
      floatingActionButton: widget.floatingActionButton,
      body: widget.body,
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          border: Border(top: BorderSide(color: AppColors.line)),
        ),
        child: BottomNavigationBar(
          type: BottomNavigationBarType.fixed,
          currentIndex: selectedIndex,
          backgroundColor: Colors.white,
          elevation: 0,
          selectedItemColor: AppColors.primary,
          unselectedItemColor: AppColors.text3,
          selectedFontSize: 10,
          unselectedFontSize: 10,
          selectedLabelStyle: const TextStyle(fontWeight: FontWeight.w600),
          showSelectedLabels: true,
          showUnselectedLabels: true,
          items: const <BottomNavigationBarItem>[
            BottomNavigationBarItem(
              icon: Icon(Icons.home_outlined),
              activeIcon: Icon(Icons.home_rounded),
              label: 'หน้าหลัก',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.calendar_month_outlined),
              activeIcon: Icon(Icons.calendar_month_rounded),
              label: 'ปฏิทิน',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.add_box_outlined),
              activeIcon: Icon(Icons.add_box_rounded),
              label: 'เพิ่ม',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.notifications_outlined),
              activeIcon: Icon(Icons.notifications_rounded),
              label: 'แจ้งเตือน',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.account_circle_outlined),
              activeIcon: Icon(Icons.account_circle_rounded),
              label: 'โปรไฟล์',
            ),
          ],
          onTap: (index) {
            if (index == selectedIndex) {
              return;
            }

            setState(() {
              selectedIndex = index;
            });

            context.go(routes[index]);
          },
        ),
      ),
    );
  }
}
