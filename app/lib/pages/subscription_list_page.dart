import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../models/item.dart';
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

// 09 รายการ Subscription
class SubscriptionListPage extends StatefulWidget {
  const SubscriptionListPage({super.key});

  @override
  State createState() => _SubscriptionListPageState();
}

class _SubscriptionListPageState extends State<SubscriptionListPage> {
  final List<String> filters = ['ทั้งหมด', 'แอป / AI', 'ดูหนัง', 'เพลง'];
  int selectedFilter = 0;

  @override
  Widget build(BuildContext context) {
    final List<Item> all = MockData.itemsOfCategory(1);
    final List<Item> shown = selectedFilter == 0
        ? all
        : all.where((i) => i.subcategory == filters[selectedFilter]).toList();

    // Monthly cost: yearly price is divided by 12.
    double perMonth = 0;
    int renewThisMonth = 0;
    for (final Item item in all) {
      final double price = item.price ?? 0;
      perMonth += item.billingCycle == 'yearly' ? price / 12 : price;
      if (item.expiryDate.month == MockData.today.month &&
          item.expiryDate.year == MockData.today.year) {
        renewThisMonth++;
      }
    }

    return AppScaffold(
      title: 'บริการสมาชิก',
      actions: [
        IconButton(
          icon: const Icon(Icons.search_rounded),
          onPressed: () => showMessage(context, 'ค้นหา (เร็ว ๆ นี้)'),
        ),
      ],
      floatingActionButton: AddFab(
        onPressed: () => context.push('/add/subscription'),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 4, 16, 80),
        children: [
          AppCard(
            gradient: AppColors.cardGradient,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'ค่าใช้จ่ายต่อเดือน',
                  style: TextStyle(fontSize: 13, color: Color(0xE6FFFFFF)),
                ),
                Text.rich(
                  TextSpan(
                    text: '${moneyText(perMonth)} ',
                    style: const TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                    ),
                    children: const [
                      TextSpan(text: 'บาท', style: TextStyle(fontSize: 15)),
                    ],
                  ),
                ),
                Text(
                  '${all.length} บริการ · ต่ออายุเดือนนี้ $renewThisMonth รายการ',
                  style: const TextStyle(fontSize: 12, color: Color(0xE6FFFFFF)),
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          FilterChipsRow(
            labels: filters,
            selected: selectedFilter,
            onSelected: (index) {
              setState(() {
                selectedFilter = index;
              });
            },
          ),
          for (final Item item in shown) ...[
            const SizedBox(height: 10),
            _buildRow(item),
          ],
        ],
      ),
    );
  }

  Widget _buildRow(Item item) {
    final int days = daysBetween(MockData.today, item.expiryDate);
    final String cycle = item.billingCycle == 'yearly' ? 'ปี' : 'เดือน';

    return AppCard(
      padding: const EdgeInsets.all(10),
      onTap: () => context.push('/item/${item.id}'),
      child: Row(
        children: [
          LetterLogo(
            text: item.logoText ?? item.name[0],
            color: Color(item.logoColor ?? 0xFF7B5CFA),
            textColor: Color(item.logoTextColor ?? 0xFFFFFFFF),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(item.name, style: boldStyle, overflow: TextOverflow.ellipsis),
                Text(
                  '${item.subcategory} · ${moneyText(item.price ?? 0)} บาท/$cycle',
                  style: subStyle,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          StatusTag(info: subscriptionStatus(days)),
        ],
      ),
    );
  }
}
