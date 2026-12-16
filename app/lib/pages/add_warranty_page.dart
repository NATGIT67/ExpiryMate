import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../models/item.dart';
import '../services/mock_data.dart';
import '../utils/app_colors.dart';
import '../utils/date_utils.dart';
import '../widgets/app_buttons.dart';
import '../widgets/app_scaffold.dart';
import '../widgets/asset_image_box.dart';
import '../widgets/common_widgets.dart';
import '../widgets/input_box.dart';

// 06 เพิ่มประกันสินค้า — form type "warranty" (start date + months).
class AddWarrantyPage extends StatefulWidget {
  final int? itemId;

  const AddWarrantyPage({super.key, this.itemId});

  @override
  State createState() => _AddWarrantyPageState();
}

class _AddWarrantyPageState extends State<AddWarrantyPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _shopController = TextEditingController();
  final _priceController = TextEditingController();

  final List<String> types = ['ประกันสินค้า', 'ประกันรถ', 'ประกันสุขภาพ'];
  final List<String> periods = ['6 เดือน', '12 เดือน', '24 เดือน', '36 เดือน'];
  String type = 'ประกันสินค้า';
  String period = '12 เดือน';
  String notifyBefore = '30 วัน';
  DateTime buyDate = DateTime(2026, 1, 20);
  bool renewEveryYear = false;

  @override
  void initState() {
    super.initState();
    final Item? item = widget.itemId == null
        ? null
        : MockData.itemById(widget.itemId!);
    if (item != null) {
      _nameController.text = item.name;
      _shopController.text = item.shop ?? '';
      _priceController.text = item.price?.round().toString() ?? '';
      if (types.contains(item.subcategory)) type = item.subcategory!;
      if (periods.contains('${item.warrantyMonths} เดือน')) {
        period = '${item.warrantyMonths} เดือน';
      }
      buyDate = item.purchaseDate ?? buyDate;
      renewEveryYear = item.autoRenew;
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _shopController.dispose();
    _priceController.dispose();
    super.dispose();
  }

  // วันหมดประกัน = วันที่ซื้อ + ระยะประกัน
  DateTime get endDate {
    final int months = int.parse(period.split(' ').first);
    return addMonths(buyDate, months);
  }

  Future<void> _pickBuyDate() async {
    final DateTime? picked = await pickDate(context, buyDate);
    if (picked == null) return;
    setState(() {
      buyDate = picked;
    });
  }

  void _save() {
    if (!_formKey.currentState!.validate()) return;
    showMessage(context, 'บันทึก ${_nameController.text} แล้ว');
    context.pop();
  }

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      title: widget.itemId == null ? 'เพิ่มประกันสินค้า' : 'แก้ไขประกันสินค้า',
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
          children: [
            Row(
              children: [
                Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(color: AppColors.line),
                      ),
                      child: const AssetImageBox(
                        name: 'prod_earbuds.png',
                        width: 92,
                        height: 92,
                        radius: 14,
                      ),
                    ),
                    Positioned(
                      right: -4,
                      bottom: -4,
                      child: CameraBadge(
                        onTap: () => showMessage(context, 'เลือกรูป (เร็ว ๆ นี้)'),
                      ),
                    ),
                  ],
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: InputBox(
                    label: 'ชื่อสินค้า',
                    controller: _nameController,
                    hint: 'AirPods',
                    validator: (value) => (value == null || value.isEmpty)
                        ? 'กรุณากรอกชื่อสินค้า'
                        : null,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            DropdownBox(
              label: 'ประเภทประกัน',
              value: type,
              options: types,
              icon: Icons.verified_user_outlined,
              iconColor: AppColors.blue,
              onChanged: (value) {
                setState(() {
                  type = value ?? type;
                });
              },
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: DateBox(
                    label: 'วันที่ซื้อ',
                    text: thaiDate(buyDate),
                    onTap: _pickBuyDate,
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: DropdownBox(
                    label: 'ระยะประกัน',
                    value: period,
                    options: periods,
                    onChanged: (value) {
                      setState(() {
                        period = value ?? period;
                      });
                    },
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            const FieldLabel('วันหมดประกัน (คำนวณให้)'),
            InputDecorator(
              decoration: boxDecoration(
                readOnlyStyle: true,
                suffix: const Icon(
                  Icons.event_available_outlined,
                  size: 19,
                  color: AppColors.text2,
                ),
              ),
              child: Text(thaiDate(endDate)),
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: InputBox(
                    label: 'ร้านค้า / เลขกรมธรรม์',
                    controller: _shopController,
                    hint: 'iStudio เซ็นทรัล',
                  ),
                ),
                const SizedBox(width: 8),
                SizedBox(
                  width: 110,
                  child: InputBox(
                    label: 'ราคา (บาท)',
                    controller: _priceController,
                    hint: '8,990',
                    keyboardType: TextInputType.number,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 6),
            Row(
              children: [
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'ต่ออายุทุกปี',
                        style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
                      ),
                      Text('สำหรับประกันรถ / สุขภาพ', style: subStyle),
                    ],
                  ),
                ),
                Switch(
                  value: renewEveryYear,
                  activeTrackColor: AppColors.primary,
                  onChanged: (value) {
                    setState(() {
                      renewEveryYear = value;
                    });
                  },
                ),
              ],
            ),
            const SizedBox(height: 6),
            NotifyBeforeRow(
              value: notifyBefore,
              onChanged: (value) {
                setState(() {
                  notifyBefore = value ?? notifyBefore;
                });
              },
            ),
            const SizedBox(height: 24),
            GradientButton(text: 'บันทึก', onPressed: _save),
          ],
        ),
      ),
    );
  }
}
