import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../models/category.dart';
import '../models/item.dart';
import '../services/mock_data.dart';
import '../utils/app_colors.dart';
import '../utils/date_utils.dart';
import '../widgets/app_buttons.dart';
import '../widgets/app_card.dart';
import '../widgets/app_scaffold.dart';
import '../widgets/asset_image_box.dart';
import '../widgets/common_widgets.dart';

// 14 รายละเอียดรายการ — works for every category.
class ItemDetailPage extends StatelessWidget {
  final int itemId;

  const ItemDetailPage({super.key, required this.itemId});

  @override
  Widget build(BuildContext context) {
    final Item? item = MockData.itemById(itemId);
    if (item == null) {
      return const AppScaffold(
        title: 'รายละเอียด',
        body: Center(child: Text('ไม่พบรายการ')),
      );
    }

    final Category category = MockData.categoryById(item.categoryId);
    final int days = daysBetween(MockData.today, item.expiryDate);
    final bool isRecurring = category.formType == 'recurring';

    return AppScaffold(
      title: 'รายละเอียด',
      actions: [
        IconButton(
          icon: const Icon(Icons.edit_outlined),
          onPressed: () => context.push('/item/${item.id}/edit'),
        ),
        IconButton(
          icon: const Icon(Icons.delete_outline, color: AppColors.red),
          onPressed: () => _confirmDelete(context, item),
        ),
      ],
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
        children: [
          Container(
            height: 130,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              gradient: AppColors.imageGradient,
              borderRadius: BorderRadius.circular(14),
            ),
            child: item.imageName == null
                ? LetterLogo(
                    text: item.logoText ?? item.name[0],
                    color: Color(item.logoColor ?? 0xFF7B5CFA),
                    textColor: Color(item.logoTextColor ?? 0xFFFFFFFF),
                    size: 96,
                  )
                : AssetImageBox(
                    name: item.imageName == 'ing_milk.png'
                        ? 'ing_milk_carton.png'
                        : item.imageName!,
                    width: 116,
                    height: 116,
                  ),
          ),
          const SizedBox(height: 10),
          Text(
            item.name,
            style: const TextStyle(fontSize: 21, fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 2),
          Row(
            children: [
              _tag(
                category.name,
                Color(category.colorValue),
                Color(category.colorValue).withValues(alpha: 0.12),
              ),
              const SizedBox(width: 6),
              if (item.subcategory != null)
                _tag(
                  item.subcategory!,
                  AppColors.primaryText,
                  AppColors.primaryLight2,
                ),
            ],
          ),
          const SizedBox(height: 10),
          _buildStatusCard(item, days, isRecurring),
          const SizedBox(height: 10),
          AppCard(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
            child: Column(children: _buildInfoRows(item)),
          ),
          const SizedBox(height: 24),
          Row(
            children: [
              Expanded(
                child: OutlinePurpleButton(
                  text: isRecurring ? 'ยกเลิกแล้ว' : 'ทิ้งแล้ว',
                  icon: Icons.delete_sweep_outlined,
                  height: 46,
                  onPressed: () {
                    showMessage(context, 'ย้าย ${item.name} ไปที่ประวัติแล้ว');
                    context.pop();
                  },
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: GradientButton(
                  text: isRecurring ? 'ต่ออายุแล้ว' : 'ใช้หมดแล้ว',
                  icon: Icons.check_circle_rounded,
                  onPressed: () {
                    showMessage(context, 'บันทึก ${item.name} แล้ว');
                    context.pop();
                  },
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _tag(String text, Color color, Color background) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 3),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: color,
          fontSize: 11,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  Widget _buildStatusCard(Item item, int days, bool isRecurring) {
    String title;
    Color color = AppColors.pink;
    Color background = AppColors.pinkLight;
    if (days < 0) {
      title = 'หมดอายุแล้ว · ${-days} วัน';
      color = AppColors.red;
      background = AppColors.redLight;
    } else if (days == 0) {
      title = isRecurring ? 'ต่ออายุวันนี้' : 'หมดอายุวันนี้';
    } else if (days <= 7) {
      title = 'ใกล้หมดอายุ · อีก $days วัน';
    } else {
      title = 'ยังไม่หมดอายุ · อีก $days วัน';
      color = AppColors.green;
      background = AppColors.greenLight;
    }

    return AppCard(
      flat: true,
      color: background,
      child: Row(
        children: [
          Icon(Icons.warning_rounded, color: color),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(fontWeight: FontWeight.w700, color: color),
                ),
                Text(
                  '${isRecurring ? 'ต่ออายุ' : 'หมดอายุ'} ${thaiDate(item.expiryDate)}',
                  style: subStyle,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  List<Widget> _buildInfoRows(Item item) {
    final List<List<dynamic>> rows = [];
    if (item.purchaseDate != null) {
      rows.add([Icons.shopping_cart_outlined, 'วันซื้อ', thaiDate(item.purchaseDate!)]);
    }
    if (item.quantity != null) {
      rows.add([Icons.inventory_2_outlined, 'จำนวน', '${item.quantity} ${item.unit ?? ''}']);
    }
    if (item.storage != null) {
      rows.add([Icons.ac_unit_rounded, 'จัดเก็บใน', item.storage!]);
    }
    if (item.price != null) {
      rows.add([Icons.payments_outlined, 'ราคา', '${moneyText(item.price!)} บาท']);
    }
    if (item.brand != null) {
      rows.add([Icons.sell_outlined, 'ยี่ห้อ', item.brand!]);
    }
    if (item.openedDate != null) {
      rows.add([Icons.lock_open_outlined, 'วันที่เปิดใช้', thaiDate(item.openedDate!)]);
    }
    if (item.shop != null) {
      rows.add([Icons.storefront_outlined, 'ร้านค้า', item.shop!]);
    }
    if (item.detail != null) {
      rows.add([Icons.badge_outlined, 'เลขที่', item.detail!]);
    }
    rows.add([
      Icons.notifications_outlined,
      'แจ้งเตือน',
      'ก่อน ${item.notifyDaysBefore} วัน · 08:00',
    ]);

    final List<Widget> widgets = [];
    for (int i = 0; i < rows.length; i++) {
      if (i > 0) widgets.add(const LineDivider());
      widgets.add(
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 9, horizontal: 2),
          child: Row(
            children: [
              Icon(rows[i][0] as IconData, color: AppColors.text2, size: 20),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  rows[i][1] as String,
                  style: const TextStyle(fontSize: 13, color: AppColors.text2),
                ),
              ),
              Text(
                rows[i][2] as String,
                style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
              ),
            ],
          ),
        ),
      );
    }
    return widgets;
  }

  Future<void> _confirmDelete(BuildContext context, Item item) async {
    final bool? ok = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('ลบรายการ'),
        content: Text('ต้องการลบ "${item.name}" ใช่ไหม?'),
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
    if (ok == true && context.mounted) {
      showMessage(context, 'ลบ ${item.name} แล้ว');
      context.pop();
    }
  }
}
