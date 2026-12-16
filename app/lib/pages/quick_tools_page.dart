import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../utils/app_colors.dart';
import '../widgets/app_card.dart';
import '../widgets/app_scaffold.dart';
import '../widgets/asset_image_box.dart';
import '../widgets/common_widgets.dart';

// 27 ทางลัด — only "ดูประวัติทั้งหมด" works; the rest are "เร็ว ๆ นี้".
class QuickToolsPage extends StatelessWidget {
  const QuickToolsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      title: 'ทางลัด ✨',
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
        children: [
          _buildTool(context, Icons.qr_code_scanner_rounded, 'สแกนบาร์โค้ด', null, false),
          const SizedBox(height: 10),
          _buildTool(context, Icons.photo_camera_outlined, 'ถ่ายรูปฉลาก',
              'อ่านวันหมดอายุด้วย AI', false),
          const SizedBox(height: 10),
          _buildTool(context, Icons.group_outlined, 'แชร์กับครอบครัว', null, false),
          const SizedBox(height: 10),
          _buildTool(context, Icons.history_rounded, 'ดูประวัติทั้งหมด', null, true),
          const SizedBox(height: 40),
          const Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Expanded(
                child: Padding(
                  padding: EdgeInsets.only(bottom: 14),
                  child: Text(
                    'จัดการง่าย ใช้ชีวิตสบายขึ้น\nกับ ExpiryMate 💜',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 12, color: AppColors.text2, height: 1.5),
                  ),
                ),
              ),
              AssetImageBox(name: 'cat_sleeping.png', width: 150, height: 94),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildTool(
    BuildContext context,
    IconData icon,
    String title,
    String? subtitle,
    bool works,
  ) {
    return AppCard(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      onTap: () {
        if (works) {
          context.push('/history');
        } else {
          showMessage(context, '$title — เร็ว ๆ นี้');
        }
      },
      child: Row(
        children: [
          Icon(icon, color: AppColors.primary, size: 24),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14.5),
                ),
                if (subtitle != null) Text(subtitle, style: subStyle),
              ],
            ),
          ),
          if (works)
            const Icon(Icons.chevron_right_rounded, color: AppColors.text3)
          else
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 3),
              decoration: BoxDecoration(
                color: AppColors.primaryLight2,
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Text(
                'เร็ว ๆ นี้',
                style: TextStyle(
                  fontSize: 11,
                  color: AppColors.primaryText,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
        ],
      ),
    );
  }
}
