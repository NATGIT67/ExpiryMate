import 'package:material_ui/material_ui.dart';

import '../utils/status_utils.dart';

// Small colored label such as "ใกล้หมดอายุ" or "อีก 4 วัน" (.tag).
class StatusTag extends StatelessWidget {
  final StatusInfo info;
  final double fontSize;

  const StatusTag({super.key, required this.info, this.fontSize = 11});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 3),
      decoration: BoxDecoration(
        color: info.background,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        info.text,
        style: TextStyle(
          color: info.color,
          fontSize: fontSize,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
