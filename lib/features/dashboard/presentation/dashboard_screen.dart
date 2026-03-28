import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/app_spacing.dart';
import '../../../shared/components/app_button.dart';
import '../../../shared/components/app_card.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const stats = [
      ('Jumla ya Vifaa', '12', Icons.devices_other),
      ('Vilivyo Hai', '9', Icons.verified_user),
      ('Vilivyoibiwa', '2', Icons.warning_amber),
      ('Vilivyozuiwa', '1', Icons.block),
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Dashibodi')),
      body: ListView(
        padding: const EdgeInsets.all(AppSpacing.lg),
        children: [
          GridView.count(
            physics: const NeverScrollableScrollPhysics(),
            crossAxisCount: 2,
            shrinkWrap: true,
            childAspectRatio: 1.5,
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            children: stats
                .map(
                  (s) => AppCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [Icon(s.$3), const SizedBox(height: 8), Text(s.$2, style: Theme.of(context).textTheme.headlineMedium), Text(s.$1)],
                    ),
                  ),
                )
                .toList(),
          ),
          const SizedBox(height: AppSpacing.xxl),
          AppButton(label: 'Sajili Kifaa', icon: Icons.app_registration, onPressed: () {}),
          const SizedBox(height: AppSpacing.md),
          AppButton(label: 'Kagua IMEI', icon: Icons.qr_code_scanner, type: AppButtonType.secondary, onPressed: () {}),
          const SizedBox(height: AppSpacing.md),
          AppButton(
            label: 'Ripoti Kimeibiwa',
            icon: Icons.report,
            type: AppButtonType.danger,
            onPressed: () => context.go('/devices'),
          ),
        ],
      ),
    );
  }
}
