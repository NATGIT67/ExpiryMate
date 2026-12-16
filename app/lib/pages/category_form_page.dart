import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../models/category.dart';
import '../services/mock_data.dart';
import '../utils/app_colors.dart';
import '../widgets/app_buttons.dart';
import '../widgets/app_card.dart';
import '../widgets/app_scaffold.dart';
import '../widgets/asset_image_box.dart';
import '../widgets/common_widgets.dart';
import '../widgets/input_box.dart';

// 25 เพิ่ม/แก้หมวดหมู่ (categoryId == null -> new)
class CategoryFormPage extends StatefulWidget {
  final int? categoryId;

  const CategoryFormPage({super.key, this.categoryId});

  @override
  State createState() => _CategoryFormPageState();
}

class _CategoryFormPageState extends State<CategoryFormPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();

  final List<String> icons = [
    'ic_game.png',
    'ic_subscription.png',
    'ic_food.png',
    'ic_warranty.png',
    'ic_cosmetics.png',
    'ic_document.png',
  ];
  final List<int> colors = [
    0xFF26A69A,
    0xFF7B5CFA,
    0xFF3DB874,
    0xFF4F8EF7,
    0xFFFF5C8A,
    0xFFFF8A3D,
    0xFF8D6E63,
  ];
  // value, title, example
  final List<List<String>> formTypes = [
    ['expiry', 'วันหมดอายุครั้งเดียว', 'อาหาร เอกสาร ยา'],
    ['recurring', 'ต่ออายุวนรอบ', 'มีราคาและรอบจ่าย'],
    ['warranty', 'รับประกัน', 'วันเริ่ม + จำนวนเดือน'],
    ['pao', 'หลังเปิดใช้', 'วันเปิด + อายุหลังเปิด'],
  ];

  String iconName = 'ic_game.png';
  int colorValue = 0xFF26A69A;
  String formType = 'recurring';
  String notifyBefore = '3 วัน';
  List<String> subcategories = [];

  @override
  void initState() {
    super.initState();
    if (widget.categoryId != null) {
      final Category c = MockData.categoryById(widget.categoryId!);
      _nameController.text = c.name;
      iconName = icons.contains(c.iconName) ? c.iconName : icons.first;
      colorValue = colors.contains(c.colorValue) ? c.colorValue : colors.first;
      formType = c.formType;
      notifyBefore = '${c.defaultNotifyDays} วัน';
      subcategories = List.of(c.subcategories);
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  Future<void> _addSubcategory() async {
    final TextEditingController controller = TextEditingController();
    final String? name = await showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('เพิ่มหมวดย่อย'),
        content: TextField(
          controller: controller,
          autofocus: true,
          decoration: const InputDecoration(hintText: 'เช่น Steam'),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('ยกเลิก'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, controller.text.trim()),
            child: const Text('เพิ่ม'),
          ),
        ],
      ),
    );
    controller.dispose();
    if (name == null || name.isEmpty) return;
    setState(() {
      subcategories.add(name);
    });
  }

  void _save() {
    if (!_formKey.currentState!.validate()) return;
    showMessage(context, 'บันทึกหมวด ${_nameController.text} แล้ว');
    context.pop();
  }

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      title: widget.categoryId == null ? 'หมวดหมู่ใหม่' : 'แก้ไขหมวดหมู่',
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
          children: [
            InputBox(
              label: 'ชื่อหมวด',
              controller: _nameController,
              hint: 'เกม',
              validator: (value) =>
                  (value == null || value.trim().isEmpty) ? 'กรุณากรอกชื่อหมวด' : null,
            ),
            const SizedBox(height: 9),
            const FieldLabel('ไอคอน'),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                for (final String icon in icons)
                  InkWell(
                    borderRadius: BorderRadius.circular(12),
                    onTap: () {
                      setState(() {
                        iconName = icon;
                      });
                    },
                    child: Container(
                      width: 46,
                      height: 46,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        border: icon == iconName
                            ? Border.all(color: AppColors.primary, width: 2)
                            : Border.all(color: AppColors.line),
                      ),
                      child: AssetImageBox(name: icon, width: 32, height: 32),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 9),
            const FieldLabel('สี'),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                for (final int color in colors)
                  InkWell(
                    customBorder: const CircleBorder(),
                    onTap: () {
                      setState(() {
                        colorValue = color;
                      });
                    },
                    child: Container(
                      width: 36,
                      height: 36,
                      padding: const EdgeInsets.all(3),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: color == colorValue
                            ? Border.all(color: Color(color), width: 2)
                            : null,
                      ),
                      child: Container(
                        decoration: BoxDecoration(
                          color: Color(color),
                          shape: BoxShape.circle,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 9),
            const FieldLabel('แบบฟอร์ม'),
            AppCard(
              padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
              child: RadioGroup<String>(
                groupValue: formType,
                onChanged: (value) {
                  setState(() {
                    formType = value ?? formType;
                  });
                },
                child: Column(
                  children: [
                    for (final List<String> f in formTypes)
                      InkWell(
                        onTap: () {
                          setState(() {
                            formType = f[0];
                          });
                        },
                        child: Row(
                          children: [
                            Radio<String>(
                              value: f[0],
                              activeColor: AppColors.primary,
                              visualDensity: VisualDensity.compact,
                            ),
                            Expanded(
                              child: Text.rich(
                                TextSpan(
                                  text: f[1],
                                  style: const TextStyle(fontSize: 13),
                                  children: [
                                    TextSpan(text: ' · ${f[2]}', style: subStyle),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 9),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'แจ้งเตือนล่วงหน้าเริ่มต้น',
                  style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
                ),
                SmallDropdown(
                  value: notifyBefore,
                  options: const ['1 วัน', '3 วัน', '7 วัน', '14 วัน', '30 วัน'],
                  onChanged: (value) {
                    setState(() {
                      notifyBefore = value ?? notifyBefore;
                    });
                  },
                ),
              ],
            ),
            const SizedBox(height: 9),
            const FieldLabel('หมวดย่อย'),
            Wrap(
              spacing: 6,
              runSpacing: 6,
              children: [
                for (final String sub in subcategories)
                  InputChip(
                    label: Text(sub),
                    labelStyle: const TextStyle(
                      fontSize: 12,
                      color: AppColors.primaryText,
                      fontWeight: FontWeight.w600,
                    ),
                    backgroundColor: AppColors.primaryLight2,
                    side: BorderSide.none,
                    visualDensity: VisualDensity.compact,
                    deleteIconColor: AppColors.primaryText,
                    onDeleted: () {
                      setState(() {
                        subcategories.remove(sub);
                      });
                    },
                  ),
                ActionChip(
                  label: const Text('+ เพิ่ม'),
                  labelStyle: const TextStyle(
                    fontSize: 12,
                    color: AppColors.primary,
                    fontWeight: FontWeight.w600,
                  ),
                  backgroundColor: Colors.white,
                  side: const BorderSide(color: AppColors.outline, width: 1.5),
                  visualDensity: VisualDensity.compact,
                  onPressed: _addSubcategory,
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
