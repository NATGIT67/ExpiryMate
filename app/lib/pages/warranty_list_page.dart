import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../models/item.dart';
import '../services/mock_data.dart';
import '../utils/date_utils.dart';
import '../utils/status_utils.dart';
import '../widgets/app_buttons.dart';
import '../widgets/app_card.dart';
import '../widgets/app_scaffold.dart';
import '../widgets/asset_image_box.dart';
import '../widgets/common_widgets.dart';
import '../widgets/status_tag.dart';

// 11 ประกันของฉัน
class WarrantyListPage extends StatelessWidget {
  const WarrantyListPage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Item> items = MockData.itemsOfCategory(3);

    return AppScaffold(
      title: 'ประกันของฉัน',
      floatingActionButton: AddFab(
        onPressed: () => context.push('/add/warranty'),
      ),
      body: ListView.separated(
        padding: const EdgeInsets.fromLTRB(16, 4, 16, 80),
        itemCount: items.length,
        separatorBuilder: (context, index) => const SizedBox(height: 10),
        itemBuilder: (context, index) {
          return _buildCard(context, items[index], index == 0);
        },
      ),
    );
  }

  Widget _buildCard(BuildContext context, Item item, bool showButton) {
    final int days = daysBetween(MockData.today, item.expiryDate);

    return AppCard(
      onTap: () => context.push('/item/${item.id}'),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AssetImageBox(
                name: item.imageName ?? '',
                width: 84,
                height: 84,
                radius: 12,
                background: Colors.white,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.name,
                      style: const TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 15,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      '${item.autoRenew ? 'ต่ออายุทุกปี' : 'ประกันหมดอายุ'}\n'
                      'วันที่ ${thaiDate(item.expiryDate)}',
                      style: subStyle,
                    ),
                    const SizedBox(height: 3),
                    StatusTag(info: warrantyStatus(days), fontSize: 12),
                  ],
                ),
              ),
            ],
          ),
          if (showButton) ...[
            const SizedBox(height: 10),
            SizedBox(
              width: double.infinity,
              child: OutlinePurpleButton(
                text: 'ดูรายละเอียด',
                height: 34,
                fontSize: 13,
                onPressed: () => context.push('/item/${item.id}'),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
