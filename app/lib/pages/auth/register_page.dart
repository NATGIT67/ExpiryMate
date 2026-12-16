import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../utils/app_colors.dart';
import '../../widgets/app_buttons.dart';
import '../../widgets/app_scaffold.dart';
import '../../widgets/common_widgets.dart';
import '../../widgets/input_box.dart';

// A2 สมัครสมาชิก — Work 4: supabase.auth.signUp
class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmController = TextEditingController();
  bool _hidePassword = true;
  bool _hideConfirm = true;
  bool _accepted = true;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmController.dispose();
    super.dispose();
  }

  void _register() {
    if (!_formKey.currentState!.validate()) return;
    if (!_accepted) {
      showMessage(context, 'กรุณายอมรับเงื่อนไขการใช้งาน');
      return;
    }
    showMessage(context, 'สมัครสมาชิกสำเร็จ กรุณาเข้าสู่ระบบ');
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

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      title: 'สมัครสมาชิก',
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                'สร้างบัญชีเพื่อเก็บข้อมูลไว้บนเซิร์ฟเวอร์ ใช้ได้หลายเครื่อง',
                textAlign: TextAlign.center,
                style: subStyle,
              ),
              const SizedBox(height: 12),
              InputBox(
                label: 'ชื่อที่แสดง',
                controller: _nameController,
                icon: Icons.person_outline,
                hint: 'CatChill',
                validator: (value) =>
                    (value == null || value.trim().isEmpty) ? 'กรุณากรอกชื่อ' : null,
              ),
              const SizedBox(height: 12),
              InputBox(
                label: 'อีเมล',
                controller: _emailController,
                icon: Icons.mail_outline,
                hint: 'catchill@email.com',
                keyboardType: TextInputType.emailAddress,
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'กรุณากรอกอีเมล';
                  }
                  if (!value.contains('@')) return 'รูปแบบอีเมลไม่ถูกต้อง';
                  return null;
                },
              ),
              const SizedBox(height: 12),
              InputBox(
                label: 'รหัสผ่าน',
                controller: _passwordController,
                icon: Icons.lock_outline,
                obscureText: _hidePassword,
                suffix: _eye(_hidePassword, () {
                  setState(() {
                    _hidePassword = !_hidePassword;
                  });
                }),
                validator: (value) {
                  if (value == null || value.length < 8) {
                    return 'อย่างน้อย 8 ตัวอักษร';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 12),
              InputBox(
                label: 'ยืนยันรหัสผ่าน',
                controller: _confirmController,
                icon: Icons.lock_outline,
                obscureText: _hideConfirm,
                suffix: _eye(_hideConfirm, () {
                  setState(() {
                    _hideConfirm = !_hideConfirm;
                  });
                }),
                validator: (value) {
                  if (value != _passwordController.text) {
                    return 'รหัสผ่านไม่ตรงกัน';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 4),
              Row(
                children: [
                  Checkbox(
                    value: _accepted,
                    activeColor: AppColors.primary,
                    visualDensity: VisualDensity.compact,
                    onChanged: (value) {
                      setState(() {
                        _accepted = value ?? false;
                      });
                    },
                  ),
                  const Text('ยอมรับเงื่อนไขการใช้งาน', style: subStyle),
                ],
              ),
              const SizedBox(height: 24),
              GradientButton(text: 'สมัครสมาชิก', onPressed: _register),
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text('มีบัญชีแล้ว? ', style: subStyle),
                  InkWell(
                    onTap: () => context.pop(),
                    child: const Text(
                      'เข้าสู่ระบบ',
                      style: TextStyle(
                        fontSize: 12,
                        color: AppColors.primary,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
