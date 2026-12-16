import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../services/mock_data.dart';
import '../utils/app_colors.dart';
import '../widgets/app_card.dart';
import '../widgets/asset_image_box.dart';
import '../widgets/base_page.dart';
import '../widgets/common_widgets.dart';

// 21 โปรไฟล์ & การตั้งค่า — bottom tab 4.
class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  Future<void> _confirmLogout(BuildContext context) async {
    final bool? ok = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('ออกจากระบบ'),
        content: const Text('ต้องการออกจากระบบใช่ไหม?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('ยกเลิก'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('ออกจากระบบ', style: TextStyle(color: AppColors.red)),
          ),
        ],
      ),
    );
    if (ok == true && context.mounted) {
      context.go('/login');
    }
  }

  @override
  Widget build(BuildContext context) {
    // icon, text, route ('' = about dialog)
    final List<List<dynamic>> menus = [
      [Icons.edit_outlined, 'แก้ไขข้อมูลส่วนตัว', '/profile/edit'],
      [Icons.lock_outline, 'เปลี่ยนรหัสผ่าน', '/profile/password'],
      [Icons.notifications_outlined, 'ตั้งค่าการแจ้งเตือน', '/settings/notifications'],
      [Icons.category_outlined, 'จัดการหมวดหมู่', '/categories'],
      [Icons.bar_chart_outlined, 'สรุปภาพรวม', '/summary'],
      [Icons.bolt_outlined, 'ทางลัด', '/quick-tools'],
      [Icons.info_outline, 'เกี่ยวกับแอป', ''],
    ];

    final Widget body = ListView(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 14),
      children: [
        const AppCard(
          padding: EdgeInsets.all(14),
          child: Row(
            children: [
              AssetImageBox(
                name: 'cat_avatar.png',
                width: 58,
                height: 58,
                circle: true,
                contain: false,
              ),
              SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'CatChill',
                      style: TextStyle(fontWeight: FontWeight.w700, fontSize: 17),
                    ),
                    Text('catchill@email.com', style: subStyle),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 10),
        AppCard(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 2),
          child: Column(
            children: [
              for (int i = 0; i < menus.length; i++) ...[
                if (i > 0) const LineDivider(),
                _buildMenuRow(
                  context,
                  menus[i][0] as IconData,
                  menus[i][1] as String,
                  menus[i][2] as String,
                ),
              ],
            ],
          ),
        ),
        const SizedBox(height: 10),
        AppCard(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 2),
          onTap: () => _confirmLogout(context),
          child: const Padding(
            padding: EdgeInsets.symmetric(vertical: 9, horizontal: 2),
            child: Row(
              children: [
                Icon(Icons.logout_outlined, color: AppColors.red, size: 20),
                SizedBox(width: 12),
                Text(
                  'ออกจากระบบ',
                  style: TextStyle(color: AppColors.red, fontSize: 14),
                ),
              ],
            ),
          ),
        ),
        if (MockData.currentUser.isAdmin) ...[
          const SizedBox(height: 10),
          Center(
            child: TextButton(
              onPressed: () => context.go('/admin'),
              child: const Text('เข้าสู่หน้าผู้ดูแลระบบ'),
            ),
          ),
        ],
      ],
    );

    return BasePage(index: 4, title: 'โปรไฟล์ & การตั้งค่า', body: body);
  }

  Widget _buildMenuRow(
    BuildContext context,
    IconData icon,
    String text,
    String route,
  ) {
    return InkWell(
      onTap: () {
        if (route.isEmpty) {
          showAboutDialog(
            context: context,
            applicationName: 'ExpiryMate',
            applicationVersion: '0.1.0',
            children: const [
              Text('แอปจัดการวันหมดอายุและวันต่ออายุ\nวิชา 226314 Mobile Software Development'),
            ],
          );
        } else {
          context.push(route);
        }
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 9, horizontal: 2),
        child: Row(
          children: [
            Icon(icon, color: AppColors.text2, size: 20),
            const SizedBox(width: 12),
            Expanded(child: Text(text, style: const TextStyle(fontSize: 14))),
            const Icon(Icons.chevron_right_rounded, color: AppColors.text3),
          ],
        ),
      ),
    );
  }
}
