import 'package:material_ui/material_ui.dart';

import '../../models/recipe.dart';
import '../../services/mock_data.dart';
import '../../utils/app_colors.dart';
import '../../widgets/admin_base_page.dart';
import '../../widgets/app_buttons.dart';
import '../../widgets/app_card.dart';
import '../../widgets/asset_image_box.dart';
import '../../widgets/common_widgets.dart';
import '../../widgets/filter_chips.dart';
import '../../widgets/input_box.dart';

// 29 Admin: จัดการสูตรอาหาร — add/edit form opens in a bottom sheet.
// Work 4: CRUD on tables recipes, recipe_ingredients, recipe_steps.
class AdminRecipesPage extends StatefulWidget {
  const AdminRecipesPage({super.key});

  @override
  State createState() => _AdminRecipesPageState();
}

class _AdminRecipesPageState extends State<AdminRecipesPage> {
  List<Recipe> recipes = List.of(MockData.recipes);
  int selectedFilter = 0;

  Future<void> _openForm(Recipe? recipe) async {
    final nameController = TextEditingController(text: recipe?.name ?? '');
    final minutesController = TextEditingController(
      text: recipe == null ? '' : '${recipe.minutes}',
    );

    final bool? saved = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Padding(
          padding: EdgeInsets.fromLTRB(
            16,
            16,
            16,
            16 + MediaQuery.of(context).viewInsets.bottom,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                recipe == null ? 'เพิ่มสูตรอาหาร' : 'แก้ไขสูตรอาหาร',
                style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 12),
              InputBox(label: 'ชื่อเมนู', controller: nameController, hint: 'ไข่เจียวหมูสับ'),
              const SizedBox(height: 10),
              InputBox(
                label: 'เวลา (นาที)',
                controller: minutesController,
                hint: '20',
                keyboardType: TextInputType.number,
              ),
              const SizedBox(height: 16),
              GradientButton(
                text: 'บันทึก',
                onPressed: () => Navigator.pop(context, true),
              ),
            ],
          ),
        );
      },
    );

    final String name = nameController.text;
    nameController.dispose();
    minutesController.dispose();
    if (saved == true && mounted) {
      showMessage(context, 'บันทึกสูตร $name แล้ว');
    }
  }

  Future<void> _confirmDelete(Recipe recipe) async {
    final bool? ok = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('ลบสูตรอาหาร'),
        content: Text('ต้องการลบ "${recipe.name}" ใช่ไหม?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('ยกเลิก'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('ลบ', style: TextStyle(color: AppColors.red)),
          ),
        ],
      ),
    );
    if (ok == true) {
      setState(() {
        recipes.remove(recipe);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final List<String> filters = ['ทั้งหมด (${recipes.length})', 'ของคาว', 'ของหวาน'];
    List<Recipe> shown = recipes;
    if (selectedFilter == 1) shown = recipes.where((r) => r.type == 'savory').toList();
    if (selectedFilter == 2) shown = recipes.where((r) => r.type == 'dessert').toList();

    final Widget body = ListView(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 80),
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
        for (final Recipe r in shown) ...[
          const SizedBox(height: 8),
          AppCard(
            padding: const EdgeInsets.all(8),
            child: Row(
              children: [
                AssetImageBox(
                  name: r.imageName,
                  width: 56,
                  height: 48,
                  radius: 10,
                  contain: false,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        r.name,
                        style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14),
                      ),
                      Text(
                        'วัตถุดิบ ${r.ingredients.length} · ${r.minutes} นาที',
                        style: subStyle,
                      ),
                    ],
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.edit_outlined, color: AppColors.text2, size: 20),
                  onPressed: () => _openForm(r),
                ),
                IconButton(
                  icon: const Icon(Icons.delete_outline, color: AppColors.red, size: 20),
                  onPressed: () => _confirmDelete(r),
                ),
              ],
            ),
          ),
        ],
      ],
    );

    return AdminBasePage(
      index: 2,
      title: 'จัดการสูตรอาหาร',
      actions: [
        IconButton(
          icon: const Icon(Icons.search_rounded),
          onPressed: () => showMessage(context, 'ค้นหา (เร็ว ๆ นี้)'),
        ),
      ],
      floatingActionButton: AddFab(label: 'เพิ่มสูตร', onPressed: () => _openForm(null)),
      body: body,
    );
  }
}
