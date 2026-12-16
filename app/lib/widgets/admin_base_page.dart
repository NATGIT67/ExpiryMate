import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../utils/app_colors.dart';
import 'app_scaffold.dart';

// Bottom navigation for the admin role: ภาพรวม / ผู้ใช้ / สูตรอาหาร / ออก
class AdminBasePage extends StatefulWidget {
  final Widget body;
  final int index;
  final String title;
  final List<Widget>? actions;
  final Widget? floatingActionButton;

  const AdminBasePage({
    super.key,
    required this.body,
    required this.index,
    required this.title,
    this.actions,
    this.floatingActionButton,
  });

  @override
  State createState() {
    return AdminBasePageState();
  }
}

class AdminBasePageState extends State<AdminBasePage> {
  final List<String> routes = ['/admin', '/admin/users', '/admin/recipes'];
  late int selectedIndex;

  @override
  void initState() {
    super.initState();
    selectedIndex = widget.index;
  }

  Future<void> _confirmLogout() async {
    final bool? ok = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('ออกจากระบบ'),
        content: const Text('ต้องการออกจากระบบผู้ดูแลใช่ไหม?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('ยกเลิก'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('ออก', style: TextStyle(color: AppColors.red)),
          ),
        ],
      ),
    );
    if (ok == true && mounted) {
      context.go('/login');
    }
  }

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      title: widget.title,
      showBack: false,
      actions: widget.actions,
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
          items: const <BottomNavigationBarItem>[
            BottomNavigationBarItem(
              icon: Icon(Icons.dashboard_outlined),
              activeIcon: Icon(Icons.dashboard_rounded),
              label: 'ภาพรวม',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.group_outlined),
              activeIcon: Icon(Icons.group_rounded),
              label: 'ผู้ใช้',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.menu_book_outlined),
              activeIcon: Icon(Icons.menu_book_rounded),
              label: 'สูตรอาหาร',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.logout_outlined),
              label: 'ออก',
            ),
          ],
          onTap: (index) {
            if (index == 3) {
              _confirmLogout();
              return;
            }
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
