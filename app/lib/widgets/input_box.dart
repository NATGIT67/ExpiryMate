import 'package:material_ui/material_ui.dart';

import '../utils/app_colors.dart';

// Same look for every text box (.in in the mockup).
InputDecoration boxDecoration({
  IconData? icon,
  Color? iconColor,
  Widget? suffix,
  String? hint,
  bool readOnlyStyle = false,
}) {
  OutlineInputBorder border(Color color, double width) {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(10),
      borderSide: BorderSide(color: color, width: width),
    );
  }

  return InputDecoration(
    isDense: true,
    filled: true,
    fillColor: readOnlyStyle ? AppColors.primaryLight : Colors.white,
    hintText: hint,
    hintStyle: const TextStyle(color: AppColors.text3),
    contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 11),
    prefixIcon: icon == null
        ? null
        : Icon(icon, size: 19, color: iconColor ?? AppColors.text2),
    prefixIconConstraints: const BoxConstraints(minWidth: 40, minHeight: 40),
    suffixIcon: suffix,
    suffixIconConstraints: const BoxConstraints(minWidth: 40, minHeight: 40),
    enabledBorder: border(AppColors.field, 1),
    focusedBorder: border(AppColors.primary, 1.5),
    errorBorder: border(AppColors.red, 1),
    focusedErrorBorder: border(AppColors.red, 1.5),
    border: border(AppColors.field, 1),
  );
}

// Field label above a box (.lbl).
class FieldLabel extends StatelessWidget {
  final String text;

  const FieldLabel(this.text, {super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 5),
      child: Text(
        text,
        style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
      ),
    );
  }
}

// Label + TextFormField.
class InputBox extends StatelessWidget {
  final String label;
  final TextEditingController? controller;
  final IconData? icon;
  final Widget? suffix;
  final String? hint;
  final bool obscureText;
  final bool readOnly;
  final bool readOnlyStyle;
  final int maxLines;
  final TextInputType? keyboardType;
  final String? Function(String?)? validator;
  final VoidCallback? onTap;
  final ValueChanged<String>? onChanged;

  const InputBox({
    super.key,
    required this.label,
    this.controller,
    this.icon,
    this.suffix,
    this.hint,
    this.obscureText = false,
    this.readOnly = false,
    this.readOnlyStyle = false,
    this.maxLines = 1,
    this.keyboardType,
    this.validator,
    this.onTap,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        FieldLabel(label),
        TextFormField(
          controller: controller,
          obscureText: obscureText,
          readOnly: readOnly || readOnlyStyle,
          maxLines: maxLines,
          keyboardType: keyboardType,
          validator: validator,
          onTap: onTap,
          onChanged: onChanged,
          style: const TextStyle(fontSize: 14),
          decoration: boxDecoration(
            icon: icon,
            suffix: suffix,
            hint: hint,
            readOnlyStyle: readOnlyStyle,
          ),
        ),
      ],
    );
  }
}

// Label + read-only box that opens the date picker.
class DateBox extends StatelessWidget {
  final String label;
  final String text;
  final VoidCallback onTap;

  const DateBox({
    super.key,
    required this.label,
    required this.text,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        FieldLabel(label),
        InkWell(
          borderRadius: BorderRadius.circular(10),
          onTap: onTap,
          child: InputDecorator(
            decoration: boxDecoration(
              suffix: const Icon(
                Icons.calendar_month_outlined,
                size: 19,
                color: AppColors.text2,
              ),
            ),
            child: Text(text, style: const TextStyle(fontSize: 14)),
          ),
        ),
      ],
    );
  }
}

// Label + DropdownButtonFormField.
class DropdownBox extends StatelessWidget {
  final String label;
  final String value;
  final List<String> options;
  final ValueChanged<String?> onChanged;
  final IconData? icon;
  final Color? iconColor;
  final Widget? leading;

  const DropdownBox({
    super.key,
    required this.label,
    required this.value,
    required this.options,
    required this.onChanged,
    this.icon,
    this.iconColor,
    this.leading,
  });

  @override
  Widget build(BuildContext context) {
    InputDecoration decoration = boxDecoration(icon: icon, iconColor: iconColor);
    if (leading != null) {
      decoration = decoration.copyWith(
        prefixIcon: Padding(padding: const EdgeInsets.all(10), child: leading),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        FieldLabel(label),
        DropdownButtonFormField<String>(
          initialValue: value,
          isExpanded: true,
          icon: const Icon(Icons.expand_more_rounded, color: AppColors.text2),
          decoration: decoration,
          borderRadius: BorderRadius.circular(12),
          style: const TextStyle(
            fontSize: 14,
            color: AppColors.text,
            fontFamily: 'IBMPlexSansThaiLooped',
          ),
          items: options
              .map(
                (o) => DropdownMenuItem<String>(
                  value: o,
                  child: Text(o, overflow: TextOverflow.ellipsis),
                ),
              )
              .toList(),
          onChanged: onChanged,
        ),
      ],
    );
  }
}

// Small dropdown (.dd), e.g. "3 วัน".
class SmallDropdown extends StatelessWidget {
  final String value;
  final List<String> options;
  final ValueChanged<String?>? onChanged; // null = disabled
  final double height;

  const SmallDropdown({
    super.key,
    required this.value,
    required this.options,
    required this.onChanged,
    this.height = 32,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      padding: const EdgeInsets.only(left: 12, right: 4),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: AppColors.field),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: value,
          isDense: true,
          borderRadius: BorderRadius.circular(12),
          icon: const Icon(
            Icons.expand_more_rounded,
            size: 18,
            color: AppColors.text2,
          ),
          style: const TextStyle(
            fontSize: 13,
            color: AppColors.text,
            fontFamily: 'IBMPlexSansThaiLooped',
          ),
          items: options
              .map((o) => DropdownMenuItem<String>(value: o, child: Text(o)))
              .toList(),
          onChanged: onChanged,
        ),
      ),
    );
  }
}

// "แจ้งเตือนก่อนล่วงหน้า  [3 วัน v]"
class NotifyBeforeRow extends StatelessWidget {
  final String value;
  final ValueChanged<String?> onChanged;
  final List<String> options;

  const NotifyBeforeRow({
    super.key,
    required this.value,
    required this.onChanged,
    this.options = const ['1 วัน', '3 วัน', '7 วัน', '14 วัน', '30 วัน'],
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const Text(
          'แจ้งเตือนก่อนล่วงหน้า',
          style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
        ),
        SmallDropdown(value: value, options: options, onChanged: onChanged),
      ],
    );
  }
}

// Shared date picker (Thai locale is not loaded, so the year shows in A.D.).
Future<DateTime?> pickDate(BuildContext context, DateTime initial) {
  return showDatePicker(
    context: context,
    initialDate: initial,
    firstDate: DateTime(2020),
    lastDate: DateTime(2035),
  );
}
