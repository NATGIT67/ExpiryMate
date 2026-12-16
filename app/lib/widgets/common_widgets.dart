import 'package:material_ui/material_ui.dart';

import '../utils/app_colors.dart';

// Section header with an optional link on the right (.sec).
class SectionTitle extends StatelessWidget {
  final String title;
  final String? actionText;
  final VoidCallback? onAction;

  const SectionTitle({
    super.key,
    required this.title,
    this.actionText,
    this.onAction,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(
            title,
            style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
          ),
        ),
        if (actionText != null)
          InkWell(
            onTap: onAction,
            child: Row(
              children: [
                Text(
                  actionText!,
                  style: const TextStyle(
                    fontSize: 12,
                    color: AppColors.primary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const Icon(
                  Icons.chevron_right_rounded,
                  size: 16,
                  color: AppColors.primary,
                ),
              ],
            ),
          ),
      ],
    );
  }
}

// Thin divider line between rows (.div).
class LineDivider extends StatelessWidget {
  const LineDivider({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(height: 1, color: AppColors.line);
  }
}

// Purple round add button (.fab).
class AddFab extends StatelessWidget {
  final VoidCallback onPressed;
  final String? label;

  const AddFab({super.key, required this.onPressed, this.label});

  @override
  Widget build(BuildContext context) {
    if (label != null) {
      return FloatingActionButton.extended(
        heroTag: null,
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        elevation: 4,
        onPressed: onPressed,
        icon: const Icon(Icons.add_rounded, size: 20),
        label: Text(
          label!,
          style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13),
        ),
      );
    }

    return SizedBox(
      width: 48,
      height: 48,
      child: FloatingActionButton(
        heroTag: null,
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        elevation: 4,
        shape: const CircleBorder(),
        onPressed: onPressed,
        child: const Icon(Icons.add_rounded),
      ),
    );
  }
}

// Text styles used again and again.
const TextStyle subStyle = TextStyle(fontSize: 12, color: AppColors.text2);
const TextStyle boldStyle = TextStyle(fontWeight: FontWeight.w700);

// SnackBar helper for buttons that only show a message in Work 1-2.
void showMessage(BuildContext context, String message) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(content: Text(message)));
}

// Camera badge on top of a picture (dark rounded square).
class CameraBadge extends StatelessWidget {
  final double size;
  final double iconSize;
  final VoidCallback? onTap;

  const CameraBadge({
    super.key,
    this.size = 28,
    this.iconSize = 16,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          color: AppColors.dark,
          borderRadius: BorderRadius.circular(size * 0.27),
        ),
        child: Icon(
          Icons.photo_camera_rounded,
          color: Colors.white,
          size: iconSize,
        ),
      ),
    );
  }
}
