import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../services/mock_data.dart';
import '../utils/app_colors.dart';
import '../widgets/app_buttons.dart';
import '../widgets/app_scaffold.dart';
import '../widgets/asset_image_box.dart';
import '../widgets/common_widgets.dart';
import '../widgets/input_box.dart';

// 22 แก้ไขข้อมูลส่วนตัว — Work 4: update table profiles.
class EditProfilePage extends StatefulWidget {
  const EditProfilePage({super.key});

  @override
  State createState() => _EditProfilePageState();
}

class _EditProfilePageState extends State<EditProfilePage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController(
    text: MockData.currentUser.displayName,
  );
  final _emailController = TextEditingController(
    text: MockData.currentUser.email,
  );
  final _phoneController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  void _save() {
    if (!_formKey.currentState!.validate()) return;
    showMessage(context, 'บันทึกการเปลี่ยนแปลงแล้ว');
    context.pop();
  }

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      title: 'แก้ไขข้อมูลส่วนตัว',
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
          children: [
            Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: Stack(
                  children: [
                    const AssetImageBox(
                      name: 'cat_avatar.png',
                      width: 110,
                      height: 110,
                      circle: true,
                      contain: false,
                    ),
                    Positioned(
                      right: 2,
                      bottom: 2,
                      child: InkWell(
                        onTap: () => showMessage(context, 'เลือกรูป (เร็ว ๆ นี้)'),
                        child: Container(
                          width: 34,
                          height: 34,
                          decoration: BoxDecoration(
                            color: AppColors.primary,
                            shape: BoxShape.circle,
                            border: Border.all(color: Colors.white, width: 3),
                          ),
                          child: const Icon(
                            Icons.photo_camera_rounded,
                            color: Colors.white,
                            size: 17,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),
            InputBox(
              label: 'ชื่อที่แสดง',
              controller: _nameController,
              icon: Icons.person_outline,
              validator: (value) =>
                  (value == null || value.trim().isEmpty) ? 'กรุณากรอกชื่อ' : null,
            ),
            const SizedBox(height: 12),
            InputBox(
              label: 'อีเมล (เปลี่ยนไม่ได้)',
              controller: _emailController,
              icon: Icons.mail_outline,
              readOnlyStyle: true,
            ),
            const SizedBox(height: 12),
            InputBox(
              label: 'เบอร์โทร (ไม่บังคับ)',
              controller: _phoneController,
              icon: Icons.phone_outlined,
              hint: '08x-xxx-xxxx',
              keyboardType: TextInputType.phone,
            ),
            const SizedBox(height: 32),
            GradientButton(text: 'บันทึกการเปลี่ยนแปลง', onPressed: _save),
          ],
        ),
      ),
    );
  }
}
