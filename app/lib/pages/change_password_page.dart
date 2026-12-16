import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../utils/app_colors.dart';
import '../widgets/app_buttons.dart';
import '../widgets/app_card.dart';
import '../widgets/app_scaffold.dart';
import '../widgets/common_widgets.dart';
import '../widgets/input_box.dart';

// 23 เปลี่ยนรหัสผ่าน — Work 4: supabase.auth.updateUser
class ChangePasswordPage extends StatefulWidget {
  const ChangePasswordPage({super.key});

  @override
  State createState() => _ChangePasswordPageState();
}

class _ChangePasswordPageState extends State<ChangePasswordPage> {
  final _formKey = GlobalKey<FormState>();
  final _currentController = TextEditingController();
  final _newController = TextEditingController();
  final _confirmController = TextEditingController();
  bool _hideCurrent = true;
  bool _hideNew = true;
  bool _hideConfirm = true;

  @override
  void dispose() {
    _currentController.dispose();
    _newController.dispose();
    _confirmController.dispose();
    super.dispose();
  }

  bool get _longEnough => _newController.text.length >= 8;
  bool get _hasNumber => _newController.text.contains(RegExp(r'[0-9]'));
  bool get _notSame =>
      _newController.text.isNotEmpty &&
      _newController.text != _currentController.text;

  void _save() {
    if (!_formKey.currentState!.validate()) return;
    if (!_longEnough || !_hasNumber || !_notSame) {
      showMessage(context, 'รหัสผ่านใหม่ยังไม่ตรงตามเงื่อนไข');
      return;
    }
    showMessage(context, 'เปลี่ยนรหัสผ่านแล้ว');
    context.pop();
  }

  Widget _eye(bool hidden, VoidCallback onPressed) {
    return IconButton(
      icon: Icon(
        hidden ? Icons.visibility_off_outlined : Icons.visibility_outlined,
        size: 19,
        color: AppColors.text2,
      ),
      onPressed: onPressed,
    );
  }

  Widget _rule(bool ok, String text) {
    return Row(
      children: [
        Icon(
          ok ? Icons.check_circle_rounded : Icons.radio_button_unchecked_rounded,
          size: 18,
          color: ok ? AppColors.green : AppColors.text2,
        ),
        const SizedBox(width: 6),
        Text(
          text,
          style: TextStyle(
            fontSize: 13,
            color: ok ? AppColors.green : AppColors.text2,
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      title: 'เปลี่ยนรหัสผ่าน',
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
          children: [
            InputBox(
              label: 'รหัสผ่านปัจจุบัน',
              controller: _currentController,
              icon: Icons.lock_outline,
              obscureText: _hideCurrent,
              suffix: _eye(_hideCurrent, () {
                setState(() {
                  _hideCurrent = !_hideCurrent;
                });
              }),
              validator: (value) =>
                  (value == null || value.isEmpty) ? 'กรุณากรอกรหัสผ่านปัจจุบัน' : null,
              onChanged: (value) => setState(() {}),
            ),
            const SizedBox(height: 12),
            InputBox(
              label: 'รหัสผ่านใหม่',
              controller: _newController,
              icon: Icons.lock_reset_outlined,
              obscureText: _hideNew,
              suffix: _eye(_hideNew, () {
                setState(() {
                  _hideNew = !_hideNew;
                });
              }),
              onChanged: (value) => setState(() {}),
            ),
            const SizedBox(height: 12),
            InputBox(
              label: 'ยืนยันรหัสผ่านใหม่',
              controller: _confirmController,
              icon: Icons.lock_reset_outlined,
              obscureText: _hideConfirm,
              suffix: _eye(_hideConfirm, () {
                setState(() {
                  _hideConfirm = !_hideConfirm;
                });
              }),
              validator: (value) =>
                  value != _newController.text ? 'รหัสผ่านไม่ตรงกัน' : null,
            ),
            const SizedBox(height: 12),
            AppCard(
              flat: true,
              color: AppColors.primaryLight,
              child: Column(
                children: [
                  _rule(_longEnough, 'อย่างน้อย 8 ตัวอักษร'),
                  const SizedBox(height: 6),
                  _rule(_hasNumber, 'มีตัวเลขอย่างน้อย 1 ตัว'),
                  const SizedBox(height: 6),
                  _rule(_notSame, 'ไม่ซ้ำกับรหัสผ่านเดิม'),
                ],
              ),
            ),
            const SizedBox(height: 32),
            GradientButton(text: 'เปลี่ยนรหัสผ่าน', onPressed: _save),
          ],
        ),
      ),
    );
  }
}
