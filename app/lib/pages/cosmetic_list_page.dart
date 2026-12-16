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

// 12 รายการเครื่องสำอาง (grid 2 columns, 3 when the phone is rotated)
class CosmeticListPage extends StatefulWidget {
  const CosmeticListPage({super.key});

  @override
  State createState() => _CosmeticListPageState();
}

class _CosmeticListPageState extends State<CosmeticListPage> {
  final List<String> filters = ['ทั้งหมด', 'ครีม', 'เซรั่ม', 'กันแดด'];
  int selectedFilter = 0;

  @override
  Widget build(BuildContext context) {
    final List<Item> all = MockData.itemsOfCategory(4);
    final List<Item> shown = selectedFilter == 0
        ? all
        : all.where((i) => i.subcategory == filters[selectedFilter]).toList();

    return AppScaffold(
      title: 'เครื่องสำอาง',
      actions: [
        IconButton(
          icon: const Icon(Icons.search_rounded),
          onPressed: () => showMessage(context, 'ค้นหา (เร็ว ๆ นี้)'),
        ),
      ],
      floatingActionButton: AddFab(
        onPressed: () => context.push('/add/cosmetic'),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 10),
            child: FilterChipsRow(
              labels: filters,
              selected: selectedFilter,
              onSelected: (index) {
                setState(() {
                  selectedFilter = index;
                });
              },
            ),
          ),
          Expanded(
            child: OrientationBuilder(
              builder: (context, orientation) {
                return GridView.builder(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 80),
                  itemCount: shown.length,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: orientation == Orientation.portrait ? 2 : 3,
                    mainAxisSpacing: 10,
                    crossAxisSpacing: 10,
                    mainAxisExtent: 190,
                  ),
                  itemBuilder: (context, index) => _buildCard(shown[index]),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCard(Item item) {
    final int days = daysBetween(MockData.today, item.expiryDate);
    final String opened = item.openedDate == null ? 'ยังไม่เปิด' : 'เปิดแล้ว';

    return AppCard(
      padding: const EdgeInsets.all(8),
      onTap: () => context.push('/item/${item.id}'),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          LayoutBuilder(
            builder: (context, constraints) {
              return AssetImageBox(
                name: item.imageName ?? '',
                width: constraints.maxWidth,
                height: 100,
                radius: 10,
                background: AppColors.pinkLight,
              );
            },
          ),
          const SizedBox(height: 6),
          Text(
            item.name,
            style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13),
            overflow: TextOverflow.ellipsis,
          ),
          Text(
            '${item.brand} · $opened',
            style: subStyle,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 5),
          StatusTag(info: cosmeticStatus(days)),
        ],
      ),
    );
  }
}
