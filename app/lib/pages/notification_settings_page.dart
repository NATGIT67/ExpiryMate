import 'package:material_ui/material_ui.dart';

import '../models/notification_setting.dart';
import '../services/mock_data.dart';
import '../utils/app_colors.dart';
import '../utils/date_utils.dart';
import '../widgets/app_card.dart';
import '../widgets/app_scaffold.dart';
import '../widgets/common_widgets.dart';
import '../widgets/input_box.dart';

// 19 ตั้งค่าการแจ้งเตือน
// Work 3: save to SQLite (DBHelper.saveSetting) and reschedule local notifications.
class NotificationSettingsPage extends StatefulWidget {
  const NotificationSettingsPage({super.key});

  @override
  State createState() => _NotificationSettingsPageState();
}

class _NotificationSettingsPageState extends State<NotificationSettingsPage> {
  final List<String> dayOptions = ['1 วัน', '3 วัน', '7 วัน', '14 วัน', '30 วัน'];
  List<NotificationSetting> settings = List.of(MockData.notificationSettings);
  TimeOfDay notifyTime = const TimeOfDay(hour: 8, minute: 0);
  bool pushEnabled = true;

  IconData _iconOf(String key) {
    if (key == 'subscription') return Icons.notifications_rounded;
    if (key == 'food') return Icons.restaurant_rounded;
    if (key == 'warranty') return Icons.verified_user_rounded;
    if (key == 'cosmetic') return Icons.spa_rounded;
    return Icons.category_rounded;
  }

  Color _colorOf(String key) {
    if (key == 'warranty') return AppColors.blue;
    if (key == 'cosmetic') return AppColors.pink;
    if (key == 'other') return AppColors.primary;
    return AppColors.orange;
  }

  Future<void> _pickTime() async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: notifyTime,
    );
    if (picked == null) return;
    setState(() {
      notifyTime = picked;
    });
  }

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      title: 'ตั้งค่าการแจ้งเตือน',
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
        children: [
          for (int i = 0; i < settings.length; i++) ...[
            _buildSettingCard(i),
            const SizedBox(height: 9),
          ],
          AppCard(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            onTap: _pickTime,
            child: Row(
              children: [
                const Icon(Icons.schedule_outlined, color: AppColors.primary, size: 20),
                const SizedBox(width: 8),
                const Expanded(
                  child: Text(
                    'เวลาแจ้งเตือนทุกวัน',
                    style: TextStyle(fontWeight: FontWeight.w700, fontSize: 13.5),
                  ),
                ),
                Text(
                  timeText(notifyTime.hour, notifyTime.minute),
                  style: const TextStyle(
                    color: AppColors.primary,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 9),
          AppCard(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
            child: Row(
              children: [
                const Icon(Icons.cloud_outlined, color: AppColors.primary, size: 20),
                const SizedBox(width: 8),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'แจ้งเตือนจากเซิร์ฟเวอร์',
                        style: TextStyle(fontWeight: FontWeight.w700, fontSize: 13.5),
                      ),
                      Text('Push notification (FCM)', style: subStyle),
                    ],
                  ),
                ),
                Switch(
                  value: pushEnabled,
                  activeTrackColor: AppColors.primary,
                  onChanged: (value) {
                    setState(() {
                      pushEnabled = value;
                    });
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSettingCard(int index) {
    final NotificationSetting s = settings[index];

    return AppCard(
      padding: const EdgeInsets.fromLTRB(12, 6, 12, 10),
      child: Column(
        children: [
          Row(
            children: [
              Icon(_iconOf(s.key), color: _colorOf(s.key), size: 20),
              const SizedBox(width: 8),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      s.title,
                      style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13.5),
                    ),
                    Text(s.subtitle, style: subStyle),
                  ],
                ),
              ),
              Switch(
                value: s.enabled,
                activeTrackColor: AppColors.primary,
                onChanged: (value) {
                  setState(() {
                    settings[index] = s.copyWith(enabled: value);
                  });
                },
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.only(left: 28),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('แจ้งเตือนล่วงหน้า', style: TextStyle(fontSize: 13)),
                SmallDropdown(
                  height: 28,
                  value: '${s.daysBefore} วัน',
                  options: dayOptions,
                  onChanged: s.enabled
                      ? (value) {
                          setState(() {
                            settings[index] = s.copyWith(
                              daysBefore: int.parse(value!.split(' ').first),
                            );
                          });
                        }
                      : null,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
