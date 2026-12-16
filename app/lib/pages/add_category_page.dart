import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../utils/app_colors.dart';
import '../widgets/app_buttons.dart';
import '../widgets/app_card.dart';
import '../widgets/asset_image_box.dart';
import '../widgets/base_page.dart';
import '../widgets/common_widgets.dart';

// 03 เพิ่มรายการ (เลือกหมวด) — bottom tab 2.
// แอป / AI and แอปดูหนัง open the subscription form with the subcategory set.
class AddCategoryPage extends StatelessWidget {
  const AddCategoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    final Widget body = ListView(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 14),
      children: [
        GridView.count(
          crossAxisCount: 2,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          mainAxisSpacing: 10,
          crossAxisSpacing: 10,
          childAspectRatio: 1.25,
          children: [
            _buildCard(context, 'ic_subscription.png', 'บริการสมาชิก',
                '(Subscription)', AppColors.tintSubscription, '/add/subscription'),
            _buildCard(context, 'ic_food.png', 'อาหารและวัตถุดิบ', '(Food)',
                AppColors.tintFood, '/add/food'),
            _buildCard(context, 'ic_warranty.png', 'ประกันสินค้า', '(Warranty)',
                AppColors.tintWarranty, '/add/warranty'),
            _buildCard(context, 'ic_cosmetics.png', 'เครื่องสำอาง',
                '(Cosmetics)', AppColors.tintPink, '/add/cosmetic'),
            _buildCard(context, 'ic_app_ai.png', 'แอป / AI', '(เช่น ChatGPT)',
                AppColors.tintAi, '/add/subscription?sub=ai'),
            _buildCard(context, 'ic_streaming.png', 'แอปดูหนัง',
                '(เช่น Netflix)', AppColors.tintStreaming,
                '/add/subscription?sub=movie'),
          ],
        ),
        const SizedBox(height: 10),
        AppCard(
          flat: true,
          color: AppColors.primaryLight,
          padding: const EdgeInsets.all(14),
          onTap: () => context.push('/add/general?category=5'),
          child: const Column(
            children: [
              AssetImageBox(name: 'ic_other.png', width: 40, height: 40),
              SizedBox(height: 6),
              Text('อื่น ๆ', style: boldStyle),
            ],
          ),
        ),
        const SizedBox(height: 24),
        OutlinePurpleButton(
          text: 'สร้างหมวดหมู่ใหม่',
          icon: Icons.add_rounded,
          onPressed: () => context.push('/categories/new'),
        ),
      ],
    );

    return BasePage(
      index: 2,
      title: 'เพิ่มรายการ',
      showBack: true,
      body: body,
    );
  }

  Widget _buildCard(
    BuildContext context,
    String icon,
    String title,
    String subtitle,
    Color tint,
    String route,
  ) {
    return AppCard(
      flat: true,
      color: tint,
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 10),
      onTap: () => context.push(route),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          AssetImageBox(name: icon, width: 50, height: 50),
          const SizedBox(height: 6),
          Text(
            title,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w700,
              height: 1.25,
            ),
          ),
          Text(subtitle, textAlign: TextAlign.center, style: subStyle),
        ],
      ),
    );
  }
}
