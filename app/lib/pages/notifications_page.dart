import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../models/app_notification.dart';
import '../services/mock_data.dart';
import '../utils/date_utils.dart';
import '../widgets/app_buttons.dart';
import '../widgets/app_card.dart';
import '../widgets/asset_image_box.dart';
import '../widgets/base_page.dart';
import '../widgets/common_widgets.dart';
import '../widgets/filter_chips.dart';

// 18 การแจ้งเตือน — bottom tab 3.
class NotificationsPage extends StatefulWidget {
  const NotificationsPage({super.key});

  @override
  State createState() => _NotificationsPageState();
}

class _NotificationsPageState extends State<NotificationsPage> {
  final List<String> tabs = ['ทั้งหมด', 'Subscription', 'อาหาร', 'อื่น ๆ'];
  final List<String> tabTypes = ['', 'subscription', 'food', 'other'];
  int selectedTab = 0;
  List<AppNotification> notifications = List.of(MockData.notifications);

  String _timeAgo(DateTime date) {
    final int days = daysBetween(date, MockData.today);
    if (days <= 0) return 'วันนี้';
    if (days == 1) return 'เมื่อวาน';
    return '$days วันก่อน';
  }

  Future<void> _clearAll() async {
    final bool? ok = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('ล้างการแจ้งเตือน'),
        content: const Text('ต้องการล้างการแจ้งเตือนทั้งหมดใช่ไหม?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('ยกเลิก'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('ล้าง'),
          ),
        ],
      ),
    );
    if (ok == true) {
      setState(() {
        notifications = [];
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final List<AppNotification> shown = selectedTab == 0
        ? notifications
        : notifications.where((n) => n.type == tabTypes[selectedTab]).toList();

    final Widget body = ListView(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 14),
      children: [
        UnderlineTabs(
          labels: tabs,
          selected: selectedTab,
          onSelected: (index) {
            setState(() {
              selectedTab = index;
            });
          },
        ),
        if (shown.isEmpty)
          const Padding(
            padding: EdgeInsets.all(40),
            child: Center(child: Text('ไม่มีการแจ้งเตือน', style: subStyle)),
          ),
        for (final AppNotification n in shown) ...[
          const SizedBox(height: 10),
          AppCard(
            padding: const EdgeInsets.all(10),
            onTap: n.itemId == null
                ? null
                : () => context.push('/item/${n.itemId}'),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AssetImageBox(name: n.imageName, width: 36, height: 36),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        n.title,
                        style: const TextStyle(
                          fontWeight: FontWeight.w700,
                          fontSize: 13.5,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                      Text(n.body, style: subStyle),
                    ],
                  ),
                ),
                Text(_timeAgo(n.createdAt), style: subStyle.copyWith(fontSize: 11)),
              ],
            ),
          ),
        ],
        const SizedBox(height: 24),
        OutlinePurpleButton(
          text: 'ล้างการแจ้งเตือนทั้งหมด',
          onPressed: notifications.isEmpty ? null : _clearAll,
        ),
      ],
    );

    return BasePage(index: 3, title: 'การแจ้งเตือน', body: body);
  }
}
