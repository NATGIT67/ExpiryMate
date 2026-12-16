import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../models/item.dart';
import '../services/mock_data.dart';
import '../utils/date_utils.dart';
import '../utils/status_utils.dart';
import '../widgets/app_scaffold.dart';
import '../widgets/asset_image_box.dart';
import '../widgets/common_widgets.dart';
import '../widgets/filter_chips.dart';
import '../widgets/status_tag.dart';

// 10 รายการอาหารในตู้เย็น
class FoodListPage extends StatefulWidget {
  const FoodListPage({super.key});

  @override
  State createState() => _FoodListPageState();
}

class _FoodListPageState extends State<FoodListPage> {
  final List<String> tabs = ['ทั้งหมด', 'ใกล้หมดอายุ', 'หมดอายุแล้ว'];
  int selectedTab = 0;

  @override
  Widget build(BuildContext context) {
    final List<Item> all = MockData.itemsOfCategory(2);
    List<Item> shown = all;
    if (selectedTab == 1) {
      // near expiry = 0-4 days left
      shown = all.where((i) {
        final int d = daysBetween(MockData.today, i.expiryDate);
        return d >= 0 && d <= 4;
      }).toList();
    } else if (selectedTab == 2) {
      shown = all
          .where((i) => daysBetween(MockData.today, i.expiryDate) < 0)
          .toList();
    }

    return AppScaffold(
      title: 'รายการอาหารในตู้เย็น',
      floatingActionButton: AddFab(onPressed: () => context.push('/add/food')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 0),
            child: PillTabs(
              labels: tabs,
              selected: selectedTab,
              onSelected: (index) {
                setState(() {
                  selectedTab = index;
                });
              },
            ),
          ),
          Expanded(
            child: shown.isEmpty
                ? const Center(child: Text('ไม่มีรายการ', style: subStyle))
                : ListView.separated(
                    padding: const EdgeInsets.fromLTRB(16, 8, 16, 80),
                    itemCount: shown.length,
                    separatorBuilder: (context, index) => const LineDivider(),
                    itemBuilder: (context, index) => _buildRow(shown[index]),
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildRow(Item item) {
    final int days = daysBetween(MockData.today, item.expiryDate);

    return InkWell(
      onTap: () => context.push('/item/${item.id}'),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 9, horizontal: 2),
        child: Row(
          children: [
            AssetImageBox(
              name: item.imageName ?? '',
              width: 44,
              height: 44,
              radius: 10,
              background: const Color(0xFFF7F4FF),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(item.name, style: boldStyle),
                  Text('หมดอายุ: ${thaiDate(item.expiryDate)}', style: subStyle),
                ],
              ),
            ),
            StatusTag(info: foodStatus(days)),
          ],
        ),
      ),
    );
  }
}
