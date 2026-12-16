import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../models/category.dart';
import '../models/item.dart';
import '../services/mock_data.dart';
import '../utils/app_colors.dart';
import '../utils/date_utils.dart';
import '../widgets/app_buttons.dart';
import '../widgets/app_scaffold.dart';
import '../widgets/asset_image_box.dart';
import '../widgets/common_widgets.dart';
import '../widgets/input_box.dart';

// 08 เพิ่มรายการทั่วไป — for "อื่น ๆ" and user-created categories.
class AddGeneralPage extends StatefulWidget {
  final int categoryId;
  final int? itemId;

  const AddGeneralPage({super.key, this.categoryId = 5, this.itemId});

  @override
  State createState() => _AddGeneralPageState();
}

class _AddGeneralPageState extends State<AddGeneralPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _detailController = TextEditingController();
  final _noteController = TextEditingController();

  // Categories without their own form (อื่น ๆ + custom).
  final List<Category> categories = MockData.categories
      .where((c) => c.pageKey == null)
      .toList();
  late Category category;
  String subcategory = '';
  String notifyBefore = '30 วัน';
  DateTime expiryDate = DateTime(2027, 1, 5);

  @override
  void initState() {
    super.initState();
    int categoryId = widget.categoryId;
    final Item? item = widget.itemId == null
        ? null
        : MockData.itemById(widget.itemId!);
    if (item != null) {
      categoryId = item.categoryId;
      _nameController.text = item.name;
      _detailController.text = item.detail ?? '';
      _noteController.text = item.note ?? '';
      expiryDate = item.expiryDate;
    }
    category = categories.firstWhere(
      (c) => c.id == categoryId,
      orElse: () => categories.first,
    );
    subcategory = item?.subcategory ?? category.subcategories.first;
  }

  @override
  void dispose() {
    _nameController.dispose();
    _detailController.dispose();
    _noteController.dispose();
    super.dispose();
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
    showMessage(context, 'บันทึก ${_nameController.text} แล้ว');
    context.pop();
  }

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      title: widget.itemId == null ? 'เพิ่มรายการ' : 'แก้ไขรายการ',
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
          children: [
            Row(
              children: [
                Expanded(
                  child: DropdownBox(
                    label: 'หมวดหมู่',
                    value: category.name,
                    options: categories.map((c) => c.name).toList(),
                    leading: AssetImageBox(
                      name: category.iconName,
                      width: 20,
                      height: 20,
                    ),
                    onChanged: (value) {
                      setState(() {
                        category = categories.firstWhere((c) => c.name == value);
                        subcategory = category.subcategories.first;
                      });
                    },
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: DropdownBox(
                    // Key makes the box rebuild when the category changes.
                    key: ValueKey(category.id),
                    label: 'หมวดย่อย',
                    value: subcategory,
                    options: category.subcategories,
                    onChanged: (value) {
                      setState(() {
                        subcategory = value ?? subcategory;
                      });
                    },
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            InputBox(
              label: 'ชื่อรายการ',
              controller: _nameController,
              hint: 'ใบขับขี่รถยนต์',
              validator: (value) =>
                  (value == null || value.isEmpty) ? 'กรุณากรอกชื่อรายการ' : null,
            ),
            const SizedBox(height: 10),
            InputBox(
              label: 'เลขที่ / รายละเอียด',
              controller: _detailController,
              hint: '64012345',
            ),
            const SizedBox(height: 10),
            DateBox(
              label: 'วันหมดอายุ',
              text: thaiDate(expiryDate),
              onTap: _pickExpiryDate,
            ),
            const SizedBox(height: 10),
            const FieldLabel('รูปแนบ (ไม่บังคับ)'),
            InkWell(
              borderRadius: BorderRadius.circular(12),
              onTap: () => showMessage(context, 'เลือกรูป (เร็ว ๆ นี้)'),
              child: Container(
                height: 76,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: AppColors.outline, width: 1.5),
                ),
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.add_a_photo_outlined, color: AppColors.primary),
                    SizedBox(width: 8),
                    Text(
                      'เพิ่มรูป',
                      style: TextStyle(
                        color: AppColors.primary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 10),
            InputBox(
              label: 'หมายเหตุ',
              controller: _noteController,
              hint: 'ต่อที่สำนักงานขนส่งพะเยา',
              maxLines: 2,
            ),
            const SizedBox(height: 10),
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
