import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../models/category.dart';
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

// 13 รายการตามหมวด — one page for "อื่น ๆ" and every user-created category.
class CategoryItemsPage extends StatefulWidget {
  final int categoryId;

  const CategoryItemsPage({super.key, required this.categoryId});

  @override
  State createState() => _CategoryItemsPageState();
}

class _CategoryItemsPageState extends State<CategoryItemsPage> {
  int selectedFilter = 0;

  @override
  Widget build(BuildContext context) {
    final Category category = MockData.categoryById(widget.categoryId);
    final List<Item> all = MockData.itemsOfCategory(category.id);
    final List<String> filters = ['ทั้งหมด', ...category.subcategories];
    final List<Item> shown = selectedFilter == 0
        ? all
        : all.where((i) => i.subcategory == filters[selectedFilter]).toList();

    return AppScaffold(
      title: category.name,
      actions: [
        IconButton(
          icon: const Icon(Icons.edit_outlined),
          onPressed: () => context.push('/categories/${category.id}/edit'),
        ),
        IconButton(
          icon: const Icon(Icons.search_rounded),
          onPressed: () => showMessage(context, 'ค้นหา (เร็ว ๆ นี้)'),
        ),
      ],
      floatingActionButton: AddFab(
        onPressed: () => context.push('/add/general?category=${category.id}'),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 4, 16, 80),
        children: [
          AppCard(
            flat: true,
            color: AppColors.primaryLight,
            child: Row(
              children: [
                AssetImageBox(name: category.iconName, width: 46, height: 46),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('${all.length} รายการ', style: boldStyle),
                      Text(
                        'หมวดย่อย: ${category.subcategories.join(', ')}',
                        style: subStyle,
                      ),
                    ],
                  ),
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
          const SizedBox(height: 24),
          const Row(
            children: [
              AssetImageBox(name: 'cat_empty.png', width: 56, height: 56),
              SizedBox(width: 10),
              Expanded(
                child: Text(
                  'หมวดที่สร้างเอง เช่น "เกม" ก็ใช้หน้านี้',
                  style: subStyle,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildRow(Item item) {
    final int days = daysBetween(MockData.today, item.expiryDate);

    return AppCard(
      padding: const EdgeInsets.all(10),
      onTap: () => context.push('/item/${item.id}'),
      child: Row(
        children: [
          AssetImageBox(name: item.imageName ?? '', width: 42, height: 42),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(item.name, style: boldStyle),
                Text(
                  '${item.subcategory} · ${thaiDate(item.expiryDate)}',
                  style: subStyle,
                ),
              ],
            ),
          ),
          StatusTag(info: generalStatus(days)),
        ],
      ),
    );
  }
}
