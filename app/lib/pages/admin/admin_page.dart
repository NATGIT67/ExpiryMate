import 'package:material_ui/material_ui.dart';

import '../../models/user_profile.dart';
import '../../services/mock_data.dart';
import '../../utils/app_colors.dart';
import '../../utils/date_utils.dart';
import '../../utils/status_utils.dart';
import '../../widgets/admin_base_page.dart';
import '../../widgets/app_card.dart';
import '../../widgets/asset_image_box.dart';
import '../../widgets/common_widgets.dart';
import '../../widgets/input_box.dart';
import '../../widgets/status_tag.dart';

// 28 Admin: ภาพรวม + ผู้ใช้ (tab index 0 = ภาพรวม, 1 = ผู้ใช้).
// Work 4: read profiles with Supabase RLS role = admin.
class AdminPage extends StatefulWidget {
  final int tabIndex;

  const AdminPage({super.key, this.tabIndex = 0});

  @override
  State createState() => _AdminPageState();
}

class _AdminPageState extends State<AdminPage> {
  List<UserProfile> users = List.of(MockData.users);
  String keyword = '';

  StatusInfo _statusOf(UserProfile u) {
    if (u.isAdmin) {
      return const StatusInfo('Admin', AppColors.primaryText, AppColors.primaryLight2);
    }
    if (u.isActive) {
      return const StatusInfo('ใช้งาน', AppColors.green, AppColors.greenLight);
    }
    return const StatusInfo('ระงับ', AppColors.red, AppColors.redLight);
  }

  void _setActive(UserProfile u, bool active) {
    setState(() {
      final int i = users.indexOf(u);
      users[i] = UserProfile(
        id: u.id,
        displayName: u.displayName,
        email: u.email,
        phone: u.phone,
        avatarName: u.avatarName,
        role: u.role,
        isActive: active,
      );
    });
    showMessage(context, active ? 'เปิดใช้ ${u.displayName} แล้ว' : 'ระงับ ${u.displayName} แล้ว');
  }

  @override
  Widget build(BuildContext context) {
    final List<UserProfile> shown = users.where((u) {
      final String k = keyword.toLowerCase();
      return u.displayName.toLowerCase().contains(k) ||
          u.email.toLowerCase().contains(k);
    }).toList();

    final Widget body = ListView(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 14),
      children: [
        IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _buildStat(Icons.group_outlined, moneyText(MockData.adminUserCount.toDouble()), 'ผู้ใช้', true),
              const SizedBox(width: 8),
              _buildStat(Icons.inventory_2_outlined, moneyText(MockData.adminItemCount.toDouble()), 'รายการ', false),
              const SizedBox(width: 8),
              _buildStat(Icons.menu_book_outlined, '${MockData.adminRecipeCount}', 'สูตรอาหาร', false),
            ],
          ),
        ),
        const SizedBox(height: 10),
        TextField(
          onChanged: (value) {
            setState(() {
              keyword = value;
            });
          },
          decoration: boxDecoration(
            icon: Icons.search_rounded,
            hint: 'ค้นหาผู้ใช้',
          ).copyWith(
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(22),
              borderSide: const BorderSide(color: AppColors.field),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(22),
              borderSide: const BorderSide(color: AppColors.primary, width: 1.5),
            ),
          ),
        ),
        const SizedBox(height: 10),
        AppCard(
          padding: const EdgeInsets.only(left: 12),
          child: Column(
            children: [
              for (int i = 0; i < shown.length; i++) ...[
                if (i > 0) const LineDivider(),
                _buildUserRow(shown[i]),
              ],
            ],
          ),
        ),
      ],
    );

    return AdminBasePage(index: widget.tabIndex, title: 'ผู้ดูแลระบบ', body: body);
  }

  Widget _buildStat(IconData icon, String value, String label, bool highlight) {
    return Expanded(
      child: AppCard(
        gradient: highlight ? AppColors.cardGradient : null,
        padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 10),
        child: Column(
          children: [
            Icon(icon, color: highlight ? Colors.white : AppColors.primary),
            Text(
              value,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: highlight ? Colors.white : AppColors.text,
              ),
            ),
            Text(
              label,
              style: TextStyle(
                fontSize: 11,
                color: highlight ? Colors.white : AppColors.text2,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildUserRow(UserProfile u) {
    Widget avatar;
    if (u.avatarName != null) {
      avatar = AssetImageBox(
        name: u.avatarName!,
        width: 38,
        height: 38,
        circle: true,
        contain: false,
      );
    } else {
      avatar = Container(
        width: 38,
        height: 38,
        alignment: Alignment.center,
        decoration: const BoxDecoration(
          color: AppColors.primaryLight2,
          shape: BoxShape.circle,
        ),
        child: Text(
          u.displayName[0],
          style: const TextStyle(color: AppColors.primary, fontWeight: FontWeight.w700),
        ),
      );
    }

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          avatar,
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  u.displayName,
                  style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14),
                ),
                Text(u.email, style: subStyle),
              ],
            ),
          ),
          StatusTag(info: _statusOf(u)),
          PopupMenuButton<String>(
            icon: const Icon(Icons.more_vert_rounded, color: AppColors.text3, size: 20),
            enabled: !u.isAdmin,
            onSelected: (value) => _setActive(u, value == 'enable'),
            itemBuilder: (context) => [
              if (u.isActive)
                const PopupMenuItem(value: 'disable', child: Text('ระงับผู้ใช้'))
              else
                const PopupMenuItem(value: 'enable', child: Text('เปิดใช้งาน')),
            ],
          ),
        ],
      ),
    );
  }
}
