import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_radius.dart';

enum AppButtonType { primary, secondary, danger }

class AppButton extends StatelessWidget {
  const AppButton({
    super.key,
    required this.label,
    this.onPressed,
    this.type = AppButtonType.primary,
    this.isLoading = false,
    this.icon,
    this.fullWidth = true,
  });

  final String label;
  final VoidCallback? onPressed;
  final AppButtonType type;
  final bool isLoading;
  final IconData? icon;
  final bool fullWidth;

  @override
  Widget build(BuildContext context) {
    final enabled = onPressed != null && !isLoading;
    final child = isLoading
        ? const SizedBox(height: 18, width: 18, child: CircularProgressIndicator(strokeWidth: 2))
        : Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (icon != null) ...[Icon(icon, size: 18), const SizedBox(width: 8)],
              Text(label),
            ],
          );

    final style = switch (type) {
      AppButtonType.primary => FilledButton.styleFrom(backgroundColor: AppColors.primaryNavy),
      AppButtonType.secondary => OutlinedButton.styleFrom(foregroundColor: AppColors.primaryNavy),
      AppButtonType.danger => FilledButton.styleFrom(backgroundColor: AppColors.danger),
    };

    final button = switch (type) {
      AppButtonType.secondary => OutlinedButton(onPressed: enabled ? onPressed : null, style: style, child: child),
      _ => FilledButton(onPressed: enabled ? onPressed : null, style: style, child: child),
    };

    return SizedBox(
      width: fullWidth ? double.infinity : null,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(AppRadius.medium),
        child: button,
      ),
    );
  }
}
