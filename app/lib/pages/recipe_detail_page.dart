import 'package:material_ui/material_ui.dart';

import '../models/recipe.dart';
import '../services/mock_data.dart';
import '../utils/app_colors.dart';
import '../widgets/app_buttons.dart';
import '../widgets/app_scaffold.dart';
import '../widgets/asset_image_box.dart';
import '../widgets/common_widgets.dart';

// 17 รายละเอียดสูตรอาหาร
class RecipeDetailPage extends StatefulWidget {
  final int recipeId;

  const RecipeDetailPage({super.key, required this.recipeId});

  @override
  State createState() => _RecipeDetailPageState();
}

class _RecipeDetailPageState extends State<RecipeDetailPage> {
  // Which ingredients are ticked (starts from what the user already has).
  List<bool> checked = [];

  @override
  void initState() {
    super.initState();
    final Recipe? recipe = MockData.recipeById(widget.recipeId);
    if (recipe != null) {
      checked = recipe.ingredients.map((i) => i.inStock).toList();
    }
  }

  @override
  Widget build(BuildContext context) {
    final Recipe? recipe = MockData.recipeById(widget.recipeId);
    if (recipe == null) {
      return const AppScaffold(
        title: 'สูตรอาหาร',
        body: Center(child: Text('ไม่พบสูตรอาหาร')),
      );
    }

    return AppScaffold(
      title: recipe.name,
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
        children: [
          LayoutBuilder(
            builder: (context, constraints) {
              return AssetImageBox(
                name: recipe.imageName,
                width: constraints.maxWidth,
                height: 170,
                radius: 16,
                contain: false,
              );
            },
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              _buildChip(Icons.schedule_outlined, '${recipe.minutes} นาที'),
              _buildChip(Icons.restaurant_outlined, '${recipe.servings} ที่'),
              _buildChip(Icons.local_fire_department_outlined, recipe.difficulty),
            ],
          ),
          const SizedBox(height: 10),
          const Text('ส่วนผสม', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700)),
          const SizedBox(height: 6),
          for (int i = 0; i < recipe.ingredients.length; i++)
            InkWell(
              onTap: () {
                setState(() {
                  checked[i] = !checked[i];
                });
              },
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 3.5),
                child: Row(
                  children: [
                    _buildCheck(checked[i]),
                    const SizedBox(width: 8),
                    Text(
                      '${recipe.ingredients[i].name} ${recipe.ingredients[i].amount}',
                      style: const TextStyle(fontSize: 14),
                    ),
                  ],
                ),
              ),
            ),
          const SizedBox(height: 10),
          const Text(
            'ขั้นตอนการทำ',
            style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 6),
          for (int i = 0; i < recipe.steps.length; i++)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 3.5),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 20,
                    height: 20,
                    alignment: Alignment.center,
                    decoration: const BoxDecoration(
                      color: AppColors.primaryLight2,
                      shape: BoxShape.circle,
                    ),
                    child: Text(
                      '${i + 1}',
                      style: const TextStyle(
                        fontSize: 12,
                        color: AppColors.primary,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(recipe.steps[i], style: const TextStyle(fontSize: 14)),
                  ),
                ],
              ),
            ),
          const SizedBox(height: 24),
          GradientButton(
            text: 'บันทึกสูตร',
            onPressed: () => showMessage(context, 'บันทึกสูตร ${recipe.name} แล้ว'),
          ),
        ],
      ),
    );
  }

  Widget _buildChip(IconData icon, String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: AppColors.line),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 17, color: AppColors.orange),
          const SizedBox(width: 4),
          Text(text, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }

  Widget _buildCheck(bool on) {
    return Container(
      width: 18,
      height: 18,
      decoration: BoxDecoration(
        color: on ? AppColors.primary : Colors.white,
        borderRadius: BorderRadius.circular(5),
        border: on ? null : Border.all(color: const Color(0xFFC9C3D8), width: 1.5),
      ),
      child: on
          ? const Icon(Icons.check_rounded, size: 14, color: Colors.white)
          : null,
    );
  }
}
