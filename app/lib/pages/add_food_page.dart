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

// 05 เพิ่มรายการอาหาร — form type "expiry" (one expiry date).
class AddFoodPage extends StatefulWidget {
  final int? itemId;

  const AddFoodPage({super.key, this.itemId});

  @override
  State createState() => _AddFoodPageState();
}

class _AddFoodPageState extends State<AddFoodPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();

  final List<String> units = ['กล่อง', 'ฟอง', 'ถุง', 'หัว', 'กรัม', 'ชิ้น'];
  final List<String> types = [
    'ผลิตภัณฑ์นม',
    'ไข่',
    'เนื้อสัตว์',
    'ผัก',
    'ผลไม้',
    'ขนมปัง',
  ];
  final List<String> storages = ['ตู้เย็น', 'ช่องแช่แข็ง', 'ชั้นวาง'];

  DateTime buyDate = DateTime(2026, 12, 5);
  DateTime expiryDate = DateTime(2026, 12, 12);
  int quantity = 1;
  String unit = 'กล่อง';
  String type = 'ผลิตภัณฑ์นม';
  String storage = 'ตู้เย็น';

  @override
  void initState() {
    super.initState();
    final Item? item = widget.itemId == null
        ? null
        : MockData.itemById(widget.itemId!);
    if (item != null) {
      _nameController.text = item.name;
      buyDate = item.purchaseDate ?? buyDate;
      expiryDate = item.expiryDate;
      quantity = item.quantity ?? 1;
      if (units.contains(item.unit)) unit = item.unit!;
      if (types.contains(item.subcategory)) type = item.subcategory!;
      if (storages.contains(item.storage)) storage = item.storage!;
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  Future<void> _pickBuyDate() async {
    final DateTime? picked = await pickDate(context, buyDate);
    if (picked == null) return;
    setState(() {
      buyDate = picked;
    });
  }

  Future<void> _pickExpiryDate() async {
    final DateTime? picked = await pickDate(context, expiryDate);
    if (picked == null) return;
    setState(() {
      expiryDate = picked;
    });
  }

  void _save() {
    if (!_formKey.currentState!.validate()) return;
    if (expiryDate.isBefore(buyDate)) {
      showMessage(context, 'วันหมดอายุต้องไม่ก่อนวันซื้อ');
      return;
    }
    showMessage(context, 'บันทึก ${_nameController.text} แล้ว');
    context.pop();
  }

  Widget _qtyButton(IconData icon, bool filled, VoidCallback onTap) {
    return InkWell(
      borderRadius: BorderRadius.circular(9),
      onTap: onTap,
      child: Container(
        width: 34,
        height: 34,
        decoration: BoxDecoration(
          color: filled ? AppColors.primaryLight2 : Colors.white,
          borderRadius: BorderRadius.circular(9),
          border: filled ? null : Border.all(color: AppColors.field),
        ),
        child: Icon(
          icon,
          size: 18,
          color: filled ? AppColors.primary : AppColors.text,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      title: widget.itemId == null ? 'เพิ่มรายการอาหาร' : 'แก้ไขรายการอาหาร',
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
          children: [
            Stack(
              children: [
                Container(
                  height: 116,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    gradient: AppColors.imageGradient,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: const AssetImageBox(
                    name: 'ing_milk_carton.png',
                    width: 104,
                    height: 104,
                  ),
                ),
                Positioned(
                  right: 10,
                  bottom: 10,
                  child: CameraBadge(
                    size: 38,
                    iconSize: 20,
                    // Work 3: image_picker
                    onTap: () => showMessage(context, 'เลือกรูป (เร็ว ๆ นี้)'),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 9),
            InputBox(
              label: 'ชื่ออาหาร',
              controller: _nameController,
              hint: 'นมสด',
              validator: (value) =>
                  (value == null || value.isEmpty) ? 'กรุณากรอกชื่ออาหาร' : null,
            ),
            const SizedBox(height: 9),
            Row(
              children: [
                Expanded(
                  child: DateBox(
                    label: 'วันซื้อ',
                    text: thaiDate(buyDate),
                    onTap: _pickBuyDate,
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: DateBox(
                    label: 'วันหมดอายุ',
                    text: thaiDate(expiryDate),
                    onTap: _pickExpiryDate,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 9),
            const FieldLabel('จำนวน'),
            Row(
              children: [
                SmallDropdown(
                  value: unit,
                  options: units,
                  onChanged: (value) {
                    setState(() {
                      unit = value ?? unit;
                    });
                  },
                ),
                const Spacer(),
                _qtyButton(Icons.remove_rounded, false, () {
                  if (quantity <= 1) return;
                  setState(() {
                    quantity--;
                  });
                }),
                SizedBox(
                  width: 44,
                  child: Text(
                    '$quantity',
                    textAlign: TextAlign.center,
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                ),
                _qtyButton(Icons.add_rounded, true, () {
                  setState(() {
                    quantity++;
                  });
                }),
              ],
            ),
            const SizedBox(height: 9),
            Row(
              children: [
                Expanded(
                  child: DropdownBox(
                    label: 'ประเภท',
                    value: type,
                    options: types,
                    icon: Icons.local_drink_outlined,
                    iconColor: AppColors.blue,
                    onChanged: (value) {
                      setState(() {
                        type = value ?? type;
                      });
                    },
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: DropdownBox(
                    label: 'จัดเก็บใน',
                    value: storage,
                    options: storages,
                    icon: Icons.ac_unit_rounded,
                    iconColor: AppColors.blue,
                    onChanged: (value) {
                      setState(() {
                        storage = value ?? storage;
                      });
                    },
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            GradientButton(text: 'บันทึก', onPressed: _save),
          ],
        ),
      ),
    );
  }
}
