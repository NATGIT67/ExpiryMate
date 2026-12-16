import 'package:material_ui/material_ui.dart';

import '../models/history_record.dart';
import '../services/mock_data.dart';
import '../utils/app_colors.dart';
import '../utils/date_utils.dart';
import '../utils/status_utils.dart';
import '../widgets/app_card.dart';
import '../widgets/app_scaffold.dart';
import '../widgets/asset_image_box.dart';
import '../widgets/common_widgets.dart';
import '../widgets/filter_chips.dart';
import '../widgets/status_tag.dart';

// 26 ประวัติทั้งหมด — grouped by month.
class HistoryPage extends StatefulWidget {
  const HistoryPage({super.key});

  @override
  State createState() => _HistoryPageState();
}

class _HistoryPageState extends State<HistoryPage> {
  final List<String> filters = ['ทั้งหมด', 'ใช้หมด', 'ทิ้ง', 'ยกเลิก'];
  final List<String> actions = ['', 'used', 'discarded', 'cancelled'];
  int selectedFilter = 0;

  @override
  Widget build(BuildContext context) {
    final List<HistoryRecord> shown = selectedFilter == 0
        ? MockData.history
        : MockData.history
              .where((h) => h.action == actions[selectedFilter])
              .toList();

    // Group by "month year" keeping the list order (newest month first).
    final Map<String, List<HistoryRecord>> groups = {};
    for (final HistoryRecord h in shown) {
      final String key = thaiMonthYear(h.date);
      groups.putIfAbsent(key, () => []);
      groups[key]!.add(h);
    }

    return AppScaffold(
      title: 'ประวัติทั้งหมด',
      actions: [
        IconButton(
          icon: const Icon(Icons.filter_list_rounded),
          onPressed: () => showMessage(context, 'ตัวกรองเพิ่มเติม (เร็ว ๆ นี้)'),
        ),
      ],
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
        children: [
          FilterChipsRow(
            labels: filters,
            selected: selectedFilter,
            onSelected: (index) {
              setState(() {
                selectedFilter = index;
              });
            },
          ),
          for (final String month in groups.keys) ...[
            const SizedBox(height: 8),
            Text(
              month,
              style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 8),
            AppCard(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Column(
                children: [
                  for (int i = 0; i < groups[month]!.length; i++) ...[
                    if (i > 0) const LineDivider(),
                    _buildRow(groups[month]![i]),
                  ],
                ],
              ),
            ),
          ],
          const SizedBox(height: 24),
          const AppCard(
            flat: true,
            color: AppColors.greenLight,
            child: Row(
              children: [
                Icon(Icons.savings_outlined, color: AppColors.green),
                SizedBox(width: 8),
                Text.rich(
                  TextSpan(
                    text: 'เดือนนี้ใช้ของทันก่อนหมดอายุ ',
                    style: TextStyle(fontSize: 13),
                    children: [
                      TextSpan(text: '82%', style: TextStyle(fontWeight: FontWeight.w700)),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRow(HistoryRecord h) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 9, horizontal: 2),
      child: Row(
        children: [
          AssetImageBox(name: h.imageName, width: 38, height: 38),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  h.itemName,
                  style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14),
                ),
                Text('${thaiDayMonth(h.date)} · ${h.categoryName}', style: subStyle),
              ],
            ),
          ),
          StatusTag(info: historyStatus(h.action)),
        ],
      ),
    );
  }
}
