import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../models/category.dart';
import '../services/mock_data.dart';
import '../utils/app_colors.dart';
import '../widgets/app_card.dart';
import '../widgets/app_scaffold.dart';
import '../widgets/asset_image_box.dart';
import '../widgets/common_widgets.dart';

// 24 จัดการหมวดหมู่
// Built-in categories cannot be deleted (lock icon); custom ones can be edited.
class CategoriesPage extends StatelessWidget {
  const CategoriesPage({super.key});

  String _detail(Category c) {
    final int count = MockData.itemsOfCategory(c.id).length;
    if (!c.isBuiltIn) return '$count รายการ · ${Category.formTypeLabel(c.formType)}';
    if (c.subcategories.length <= 2) {
      return '$count รายการ · ${c.subcategories.join(', ')}';
    }
    return '$count รายการ · หมวดย่อย ${c.subcategories.length}';
  }

  void _open(BuildContext context, Category c) {
    if (c.pageKey != null) {
      context.push('/category/${c.pageKey}');
    } else {
      context.push('/category/${c.id}');
    }
  }

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      title: 'จัดการหมวดหมู่',
      floatingActionButton: AddFab(
        label: 'หมวดใหม่',
        onPressed: () => context.push('/categories/new'),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 4, 16, 80),
        children: [
          const Text(
            'หมวดหลักลบไม่ได้ · หมวดที่สร้างเองลบได้เมื่อไม่มีรายการ',
            style: subStyle,
          ),
          for (final Category c in MockData.categories) ...[
            const SizedBox(height: 8),
            AppCard(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              onTap: () => _open(context, c),
              child: Row(
                children: [
                  AssetImageBox(name: c.iconName, width: 38, height: 38),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          c.name,
                          style: const TextStyle(
                            fontWeight: FontWeight.w700,
                            fontSize: 14,
                          ),
                        ),
                        Text(
                          _detail(c),
                          style: subStyle,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                  if (c.isBuiltIn)
                    const Icon(Icons.lock_outline, color: AppColors.text3, size: 19)
                  else
                    IconButton(
                      icon: const Icon(
                        Icons.edit_outlined,
                        color: AppColors.text3,
                        size: 19,
                      ),
                      onPressed: () => context.push('/categories/${c.id}/edit'),
                    ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}
