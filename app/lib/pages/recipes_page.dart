import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../models/recipe.dart';
import '../services/mock_data.dart';
import '../utils/app_colors.dart';
import '../widgets/app_buttons.dart';
import '../widgets/app_card.dart';
import '../widgets/app_scaffold.dart';
import '../widgets/asset_image_box.dart';
import '../widgets/common_widgets.dart';

// 16 เมนูแนะนำ — recipes that use the ingredients close to expiry.
class RecipesPage extends StatelessWidget {
  const RecipesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Recipe> recipes = MockData.recipes
        .where((r) => r.type == 'savory')
        .take(3)
        .toList();

    return AppScaffold(
      title: 'เมนูแนะนำ',
      subtitle: 'จากวัตถุดิบที่ใกล้หมดอายุ',
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _buildIngredient('ing_egg.png', 'ไข่'),
              const SizedBox(width: 22),
              _buildIngredient('ing_minced_pork.png', 'หมูสับ'),
              const SizedBox(width: 22),
              _buildIngredient('ing_carrot.png', 'แครอท'),
            ],
          ),
          const SizedBox(height: 10),
          Center(
            child: PillButton(
              text: 'เปลี่ยนวัตถุดิบ',
              filled: false,
              onPressed: () => showMessage(context, 'เลือกวัตถุดิบ (เร็ว ๆ นี้)'),
            ),
          ),
          for (final Recipe recipe in recipes) ...[
            const SizedBox(height: 10),
            _buildRecipeCard(context, recipe),
          ],
        ],
      ),
    );
  }

  Widget _buildIngredient(String image, String name) {
    return Column(
      children: [
        Container(
          width: 62,
          height: 62,
          alignment: Alignment.center,
          decoration: const BoxDecoration(
            color: Colors.white,
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: Color(0x267B5CFA),
                blurRadius: 8,
                offset: Offset(0, 2),
              ),
            ],
          ),
          child: AssetImageBox(name: image, width: 46, height: 46),
        ),
        const SizedBox(height: 4),
        Text(name, style: const TextStyle(fontSize: 12)),
      ],
    );
  }

  Widget _buildRecipeCard(BuildContext context, Recipe recipe) {
    return AppCard(
      padding: const EdgeInsets.all(8),
      onTap: () => context.push('/recipes/${recipe.id}'),
      child: Row(
        children: [
          AssetImageBox(
            name: recipe.imageName,
            width: 92,
            height: 76,
            radius: 12,
            contain: false,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  recipe.name,
                  style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 15),
                ),
                Text(
                  recipe.matchText,
                  style: const TextStyle(fontSize: 12, color: AppColors.orange),
                ),
                const SizedBox(height: 6),
                Row(
                  children: [
                    const Icon(
                      Icons.schedule_outlined,
                      size: 15,
                      color: AppColors.text2,
                    ),
                    const SizedBox(width: 3),
                    Text('${recipe.minutes} นาที', style: subStyle),
                    const Spacer(),
                    PillButton(
                      text: 'ดูสูตร',
                      onPressed: () => context.push('/recipes/${recipe.id}'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
