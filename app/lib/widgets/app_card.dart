import 'package:material_ui/material_ui.dart';

import '../utils/app_colors.dart';

// White rounded card with a soft purple shadow (.card in the mockup).
// flat = tinted card without border and shadow.
class AppCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry padding;
  final Color color;
  final Gradient? gradient;
  final bool flat;
  final double radius;
  final VoidCallback? onTap;

  const AppCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(12),
    this.color = AppColors.card,
    this.gradient,
    this.flat = false,
    this.radius = 16,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final bool isGradient = gradient != null;

    return Container(
      decoration: BoxDecoration(
        color: isGradient ? null : color,
        gradient: gradient,
        borderRadius: BorderRadius.circular(radius),
        border: flat || isGradient ? null : Border.all(color: AppColors.line),
        boxShadow: flat
            ? null
            : [
                BoxShadow(
                  color: isGradient
                      ? const Color(0x596E4FF6)
                      : const Color(0x147B5CFA),
                  blurRadius: isGradient ? 16 : 10,
                  offset: Offset(0, isGradient ? 6 : 2),
                ),
              ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(radius),
          onTap: onTap,
          child: Padding(padding: padding, child: child),
        ),
      ),
    );
  }
}
