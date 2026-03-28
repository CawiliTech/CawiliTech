import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';

enum StatusBadgeType { active, stolen, blocked, pending, verified }

class StatusBadge extends StatelessWidget {
  const StatusBadge({super.key, required this.type});

  final StatusBadgeType type;

  @override
  Widget build(BuildContext context) {
    final (label, color) = switch (type) {
      StatusBadgeType.active => ('Active', AppColors.success),
      StatusBadgeType.stolen => ('Stolen', AppColors.danger),
      StatusBadgeType.blocked => ('Blocked', AppColors.gray700),
      StatusBadgeType.pending => ('Pending', AppColors.warning),
      StatusBadgeType.verified => ('Verified', AppColors.success),
    };
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(color: color.withOpacity(0.12), borderRadius: BorderRadius.circular(20)),
      child: Text(label, style: TextStyle(color: color, fontWeight: FontWeight.w600, fontSize: 12)),
    );
  }
}
