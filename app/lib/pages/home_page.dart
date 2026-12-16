import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../models/recipe.dart';
import '../services/mock_data.dart';
import '../utils/app_colors.dart';
import '../widgets/app_buttons.dart';
import '../widgets/app_card.dart';
import '../widgets/asset_image_box.dart';
import '../widgets/base_page.dart';
import '../widgets/common_widgets.dart';

// 02 หน้าหลัก (Dashboard) — bottom tab 0.
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final Recipe recipe = MockData.recipes.first;

    final Widget body = ListView(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 14),
      children: [
        AppCard(
          gradient: AppColors.cardGradient,
          padding: const EdgeInsets.all(14),
          onTap: () => context.go('/calendar'),
          child: const Row(
            children: [
              AssetImageBox(name: 'ic_calendar_card.png', width: 52, height: 52),
              SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'รายการที่ต้องจัดการวันนี้',
                      style: TextStyle(fontSize: 13, color: Color(0xE6FFFFFF)),
                    ),
                    Text.rich(
                      TextSpan(
                        text: '${MockData.todayCount} ',
                        style: TextStyle(
                          fontSize: 26,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                          height: 1.2,
                        ),
                        children: [
                          TextSpan(
                            text: 'รายการ',
                            style: TextStyle(fontSize: 17),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              Icon(Icons.chevron_right_rounded, color: Colors.white, size: 26),
            ],
          ),
        ),
        const SizedBox(height: 12),
        GridView.count(
          crossAxisCount: 2,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          mainAxisSpacing: 10,
          crossAxisSpacing: 10,
          childAspectRatio: 1.45,
          children: [
            _buildCategoryCard(
              context,
              'ic_subscription.png',
              'Subscription',
              'subscription',
              AppColors.tintSubscription,
            ),
            _buildCategoryCard(
              context,
              'ic_food.png',
              'Food',
              'food',
              AppColors.tintFood,
            ),
            _buildCategoryCard(
              context,
              'ic_warranty.png',
              'Warranty',
              'warranty',
              AppColors.tintWarranty,
            ),
            _buildCategoryCard(
              context,
              'ic_cosmetics.png',
              'Cosmetics',
              'cosmetic',
              AppColors.tintCosmetic,
            ),
          ],
        ),
        const SizedBox(height: 12),
        SectionTitle(
          title: 'เมนูแนะนำจากวัตถุดิบที่มี',
          actionText: 'ดูเพิ่มเติม',
          onAction: () => context.push('/recipes'),
        ),
        const SizedBox(height: 12),
        AppCard(
          padding: const EdgeInsets.all(8),
          onTap: () => context.push('/recipes/${recipe.id}'),
          child: Row(
            children: [
              AssetImageBox(
                name: recipe.imageName,
                width: 104,
                height: 80,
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
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Text(
                      recipe.matchText,
                      style: const TextStyle(
                        fontSize: 12,
                        color: AppColors.orange,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Align(
                      alignment: Alignment.centerRight,
                      child: PillButton(
                        text: 'ดูสูตร',
                        onPressed: () => context.push('/recipes/${recipe.id}'),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );

    return BasePage(
      index: 0,
      appBar: _buildHeader(context),
      body: body,
    );
  }

  PreferredSizeWidget _buildHeader(BuildContext context) {
    return PreferredSize(
      preferredSize: const Size.fromHeight(62),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            children: [
              const Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'สวัสดีครับ! 👋',
                      style: TextStyle(fontSize: 21, fontWeight: FontWeight.w700),
                    ),
                    Text(
                      'มาดูสิ่งที่ต้องจัดการกันเถอะ',
                      style: TextStyle(fontSize: 13, color: AppColors.text2),
                    ),
                  ],
                ),
              ),
              IconButton(
                onPressed: () => context.go('/notifications'),
                icon: Badge(
                  label: Text(
                    '${MockData.notifications.where((n) => !n.isRead).length}',
                  ),
                  backgroundColor: AppColors.red,
                  child: const Icon(Icons.notifications_outlined, size: 26),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCategoryCard(
    BuildContext context,
    String icon,
    String title,
    String key,
    Color tint,
  ) {
    return AppCard(
      flat: true,
      color: tint,
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
      onTap: () => context.push('/category/$key'),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          AssetImageBox(name: icon, width: 50, height: 50),
          const SizedBox(height: 4),
          Text(
            title,
            style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700),
          ),
          Text('${MockData.dashboardCounts[key]} รายการ', style: subStyle),
        ],
      ),
    );
  }
}
