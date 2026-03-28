import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/app_spacing.dart';
import '../../../shared/components/app_button.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.xxl),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('RASIMISHA', style: Theme.of(context).textTheme.displayLarge),
              const SizedBox(height: AppSpacing.lg),
              const Text('Linda umiliki wa kifaa chako. Thibitisha, fuatilia na urejeshe usalama.'),
              const SizedBox(height: AppSpacing.xxxl),
              AppButton(label: 'Anza Sasa', onPressed: () => context.go('/login')),
            ],
          ),
        ),
      ),
    );
  }
}
