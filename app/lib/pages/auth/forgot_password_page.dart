import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../utils/app_colors.dart';
import '../../widgets/app_buttons.dart';
import '../../widgets/app_card.dart';
import '../../widgets/app_scaffold.dart';
import '../../widgets/asset_image_box.dart';
import '../../widgets/common_widgets.dart';
import '../../widgets/input_box.dart';

// A3 ลืมรหัสผ่าน — Work 4: supabase.auth.resetPasswordForEmail
class ForgotPasswordPage extends StatefulWidget {
  const ForgotPasswordPage({super.key});

  @override
  State createState() => _ForgotPasswordPageState();
}

class _ForgotPasswordPageState extends State<ForgotPasswordPage> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  void _send() {
    if (!_formKey.currentState!.validate()) return;
    showMessage(context, 'ส่งลิงก์ไปที่ ${_emailController.text} แล้ว');
    context.pop();
  }

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      title: 'ลืมรหัสผ่าน',
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 10),
              const Center(
                child: AssetImageBox(
                  name: 'cat_happy_small.png',
                  width: 130,
                  height: 130,
                ),
              ),
              const SizedBox(height: 14),
              const Text(
                'รีเซ็ตรหัสผ่าน',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 19, fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 6),
              const Text(
                'กรอกอีเมลที่ใช้สมัคร\nระบบจะส่งลิงก์สำหรับตั้งรหัสผ่านใหม่ไปให้',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 13, color: AppColors.text2),
              ),
              const SizedBox(height: 14),
              InputBox(
                label: 'อีเมล',
                controller: _emailController,
                icon: Icons.mail_outline,
                hint: 'catchill@email.com',
                keyboardType: TextInputType.emailAddress,
                validator: (value) {
                  if (value == null || !value.contains('@')) {
                    return 'กรุณากรอกอีเมลให้ถูกต้อง';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 14),
              GradientButton(text: 'ส่งลิงก์รีเซ็ตรหัสผ่าน', onPressed: _send),
              const SizedBox(height: 60),
              const AppCard(
                flat: true,
                color: AppColors.primaryLight,
                child: Row(
                  children: [
                    Icon(Icons.info_outline, color: AppColors.primary),
                    SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        'ไม่พบอีเมล? ลองดูในโฟลเดอร์จดหมายขยะ',
                        style: subStyle,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
