import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../models/item.dart';
import '../services/mock_data.dart';
import '../utils/app_colors.dart';
import '../utils/date_utils.dart';
import '../widgets/app_buttons.dart';
import '../widgets/app_card.dart';
import '../widgets/app_scaffold.dart';
import '../widgets/asset_image_box.dart';
import '../widgets/common_widgets.dart';
import '../widgets/input_box.dart';

// 07 เพิ่มเครื่องสำอาง — form type "pao" (period after opening).
class AddCosmeticPage extends StatefulWidget {
  final int? itemId;

  const AddCosmeticPage({super.key, this.itemId});

  @override
  State createState() => _AddCosmeticPageState();
}

class _AddCosmeticPageState extends State<AddCosmeticPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _brandController = TextEditingController();

  final List<String> types = ['ครีม', 'เซรั่ม', 'กันแดด'];
  final List<String> paoOptions = ['3 เดือน', '6 เดือน', '12 เดือน', '24 เดือน'];
  String type = 'เซรั่ม';
  String pao = '6 เดือน';
  String notifyBefore = '7 วัน';
  DateTime labelDate = DateTime(2027, 9, 30);
  DateTime openedDate = DateTime(2026, 12, 10);

  @override
  void initState() {
    super.initState();
    final Item? item = widget.itemId == null
        ? null
        : MockData.itemById(widget.itemId!);
    if (item != null) {
      _nameController.text = item.name;
      _brandController.text = item.brand ?? '';
      if (types.contains(item.subcategory)) type = item.subcategory!;
      if (paoOptions.contains('${item.paoMonths} เดือน')) {
        pao = '${item.paoMonths} เดือน';
      }
      openedDate = item.openedDate ?? openedDate;
      labelDate = item.expiryDate;
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _brandController.dispose();
    super.dispose();
  }

  // หมดอายุจริง = วันที่มาก่อน ระหว่างวันบนฉลาก กับ วันเปิดใช้ + อายุหลังเปิด
  DateTime get realExpiry {
    final int months = int.parse(pao.split(' ').first);
    final DateTime afterOpen = addMonths(openedDate, months);
    return afterOpen.isBefore(labelDate) ? afterOpen : labelDate;
  }

  Future<void> _pickLabelDate() async {
    final DateTime? picked = await pickDate(context, labelDate);
    if (picked == null) return;
    setState(() {
      labelDate = picked;
    });
  }

  Future<void> _pickOpenedDate() async {
    final DateTime? picked = await pickDate(context, openedDate);
    if (picked == null) return;
    setState(() {
      openedDate = picked;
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
      title: widget.itemId == null ? 'เพิ่มเครื่องสำอาง' : 'แก้ไขเครื่องสำอาง',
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
                    const AssetImageBox(
                      name: 'ing_serum.png',
                      width: 92,
                      height: 92,
                      radius: 14,
                      background: AppColors.pinkLight,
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
                    hint: 'เซรั่มวิตามินซี',
                    validator: (value) => (value == null || value.isEmpty)
                        ? 'กรุณากรอกชื่อสินค้า'
                        : null,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: InputBox(
                    label: 'ยี่ห้อ',
                    controller: _brandController,
                    hint: 'Garnier',
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: DropdownBox(
                    label: 'ประเภท',
                    value: type,
                    options: types,
                    onChanged: (value) {
                      setState(() {
                        type = value ?? type;
                      });
                    },
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            DateBox(
              label: 'วันหมดอายุบนฉลาก',
              text: thaiDate(labelDate),
              onTap: _pickLabelDate,
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: DateBox(
                    label: 'วันที่เปิดใช้',
                    text: thaiDate(openedDate),
                    onTap: _pickOpenedDate,
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: DropdownBox(
                    label: 'อายุหลังเปิด',
                    value: pao,
                    options: paoOptions,
                    onChanged: (value) {
                      setState(() {
                        pao = value ?? pao;
                      });
                    },
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            AppCard(
              flat: true,
              color: AppColors.pinkLight,
              child: Row(
                children: [
                  const Icon(Icons.info_outline, color: AppColors.pink),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'หมดอายุจริง ${thaiDate(realExpiry)}',
                          style: const TextStyle(
                            fontWeight: FontWeight.w700,
                            fontSize: 13,
                          ),
                        ),
                        Text(
                          'ใช้วันที่มาก่อน: วันบนฉลาก หรือ วันเปิดใช้ + $pao',
                          style: subStyle,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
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
