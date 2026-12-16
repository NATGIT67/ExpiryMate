import 'package:material_ui/material_ui.dart';

import '../utils/app_colors.dart';

// Picture from assets/images. If the file is missing, a striped box with the
// file name is shown instead (same as the mockup).
class AssetImageBox extends StatelessWidget {
  final String name;
  final double width;
  final double height;
  final double radius;
  final bool circle;
  final bool contain;
  final Color? background;

  const AssetImageBox({
    super.key,
    required this.name,
    required this.width,
    required this.height,
    this.radius = 0,
    this.circle = false,
    this.contain = true,
    this.background,
  });

  @override
  Widget build(BuildContext context) {
    final BorderRadius borderRadius = BorderRadius.circular(
      circle ? width / 2 : radius,
    );

    return ClipRRect(
      borderRadius: borderRadius,
      child: Container(
        width: width,
        height: height,
        color: background,
        child: Image.asset(
          'assets/images/$name',
          width: width,
          height: height,
          fit: contain ? BoxFit.contain : BoxFit.cover,
          errorBuilder: (context, error, stackTrace) {
            return _buildMissing();
          },
        ),
      ),
    );
  }

  Widget _buildMissing() {
    return Container(
      width: width,
      height: height,
      alignment: Alignment.center,
      padding: const EdgeInsets.all(2),
      decoration: BoxDecoration(
        color: AppColors.primaryLight,
        border: Border.all(color: const Color(0xFFB9A9F5)),
      ),
      child: Text(
        name,
        textAlign: TextAlign.center,
        overflow: TextOverflow.clip,
        style: const TextStyle(fontSize: 9, color: Color(0xFF8A7FB3)),
      ),
    );
  }
}

// Square letter logo for subscriptions without a picture (Netflix = N).
class LetterLogo extends StatelessWidget {
  final String text;
  final Color color;
  final Color textColor;
  final double size;

  const LetterLogo({
    super.key,
    required this.text,
    required this.color,
    this.textColor = Colors.white,
    this.size = 42,
  });

  @override
  Widget build(BuildContext context) {
    double fontSize = size * 0.55;
    if (text.length > 1) fontSize = size * 0.36;

    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(size / 4),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: textColor,
          fontSize: fontSize,
          fontWeight: FontWeight.w800,
          fontFamily: 'Arial',
        ),
      ),
    );
  }
}
