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

// 04 เพิ่มบริการสมาชิก — form type "recurring".
// itemId != null means edit mode (/item/:id/edit).
class AddSubscriptionPage extends StatefulWidget {
  final int? itemId;
  final String? sub; // ai | movie (preset subcategory from the add page)

  const AddSubscriptionPage({super.key, this.itemId, this.sub});

  @override
  State createState() => _AddSubscriptionPageState();
}

class _AddSubscriptionPageState extends State<AddSubscriptionPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _priceController = TextEditingController();
  final _noteController = TextEditingController();

  final List<String> cycles = ['รายเดือน', 'รายปี'];
  final List<String> subcategories = ['แอป / AI', 'ดูหนัง', 'เพลง'];
  String cycle = 'รายเดือน';
  String subcategory = 'ดูหนัง';
  String notifyBefore = '3 วัน';
  DateTime renewDate = MockData.today;

  @override
  void initState() {
    super.initState();
    if (widget.sub == 'ai') subcategory = 'แอป / AI';
    if (widget.sub == 'movie') subcategory = 'ดูหนัง';

    final Item? item = widget.itemId == null
        ? null
        : MockData.itemById(widget.itemId!);
    if (item != null) {
      _nameController.text = item.name;
      _priceController.text = item.price?.round().toString() ?? '';
      _noteController.text = item.note ?? '';
      cycle = item.billingCycle == 'yearly' ? 'รายปี' : 'รายเดือน';
      subcategory = item.subcategory ?? subcategory;
      renewDate = item.expiryDate;
      notifyBefore = '${item.notifyDaysBefore} วัน';
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _priceController.dispose();
    _noteController.dispose();
    super.dispose();
  }

  Future<void> _pickRenewDate() async {
    final DateTime? picked = await pickDate(context, renewDate);
    if (picked == null) return;
    setState(() {
      renewDate = picked;
    });
  }

  void _save() {
    if (!_formKey.currentState!.validate()) return;
    showMessage(context, 'บันทึก ${_nameController.text} แล้ว');
    context.pop();
  }

  @override
  Widget build(BuildContext context) {
    final String name = _nameController.text;

    return AppScaffold(
      title: widget.itemId == null ? 'เพิ่มบริการสมาชิก' : 'แก้ไขบริการสมาชิก',
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
          children: [
            AppCard(
              child: Row(
                children: [
                  LetterLogo(
                    text: name.isEmpty ? '?' : name[0].toUpperCase(),
                    color: const Color(0xFF111111),
                    textColor: const Color(0xFFE50914),
                    size: 52,
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: TextFormField(
                      controller: _nameController,
                      style: const TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w700,
                      ),
                      decoration: const InputDecoration(
                        border: InputBorder.none,
                        hintText: 'ชื่อบริการ เช่น Netflix',
                      ),
                      validator: (value) => (value == null || value.isEmpty)
                          ? 'กรุณากรอกชื่อบริการ'
                          : null,
                      onChanged: (value) => setState(() {}),
                    ),
                  ),
                  const Icon(
                    Icons.edit_outlined,
                    color: AppColors.text2,
                    size: 20,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 11),
            DropdownBox(
              label: 'หมวดย่อย',
              value: subcategory,
              options: subcategories,
              onChanged: (value) {
                setState(() {
                  subcategory = value ?? subcategory;
                });
              },
            ),
            const SizedBox(height: 11),
            InputBox(
              label: 'ราคา (บาท)',
              controller: _priceController,
              hint: '199',
              keyboardType: TextInputType.number,
              validator: (value) =>
                  double.tryParse(value ?? '') == null ? 'กรุณากรอกราคา' : null,
            ),
            const SizedBox(height: 11),
            DropdownBox(
              label: 'รอบการชำระเงิน',
              value: cycle,
              options: cycles,
              onChanged: (value) {
                setState(() {
                  cycle = value ?? cycle;
                });
              },
            ),
            const SizedBox(height: 11),
            DateBox(
              label: 'วันต่ออายุ',
              text: thaiDate(renewDate),
              onTap: _pickRenewDate,
            ),
            const SizedBox(height: 11),
            NotifyBeforeRow(
              value: notifyBefore,
              onChanged: (value) {
                setState(() {
                  notifyBefore = value ?? notifyBefore;
                });
              },
            ),
            const SizedBox(height: 11),
            InputBox(
              label: 'หมายเหตุ',
              controller: _noteController,
              hint: 'แพ็กเกจมาตรฐาน',
              maxLines: 2,
            ),
            const SizedBox(height: 24),
            GradientButton(text: 'บันทึก', onPressed: _save),
          ],
        ),
      ),
    );
  }
}
