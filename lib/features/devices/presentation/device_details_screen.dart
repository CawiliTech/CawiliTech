import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/di/providers.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../shared/components/app_button.dart';
import '../../../shared/components/app_text_field.dart';

class DeviceDetailsScreen extends ConsumerStatefulWidget {
  const DeviceDetailsScreen({super.key, required this.deviceId});

  final String deviceId;

  @override
  ConsumerState<DeviceDetailsScreen> createState() => _DeviceDetailsScreenState();
}

class _DeviceDetailsScreenState extends ConsumerState<DeviceDetailsScreen> {
  bool showPin = false;
  bool isLoading = false;
  final pinController = TextEditingController();

  Future<void> _reportStolen() async {
    setState(() => isLoading = true);
    await ref.read(devicesRepositoryProvider).reportStolen(deviceId: widget.deviceId, pin: pinController.text);
    setState(() {
      isLoading = false;
      showPin = false;
    });
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Kifaa kimeripotiwa kama kimeibiwa.')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Maelezo ya Kifaa')),
      body: Padding(
        padding: const EdgeInsets.all(AppSpacing.xxl),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(Icons.warning_amber_rounded, color: AppColors.danger, size: 56),
            const SizedBox(height: AppSpacing.lg),
            const Text('Kitendo hiki kitaweka kifaa kama kimeibiwa', style: TextStyle(fontWeight: FontWeight.w700, color: AppColors.danger)),
            const SizedBox(height: AppSpacing.lg),
            const Text('Uthibitisho wa PIN unahitajika ili kuzuia uhalifu wa akaunti.'),
            const SizedBox(height: AppSpacing.xxl),
            if (showPin) ...[
              AppTextField(controller: pinController, label: 'Ingiza PIN', isPassword: true, maxLength: 6),
              const SizedBox(height: AppSpacing.lg),
              AppButton(label: 'Thibitisha na Ripoti', type: AppButtonType.danger, onPressed: _reportStolen, isLoading: isLoading),
            ] else ...[
              AppButton(
                label: 'Ripoti Kifaa Kimeibiwa',
                type: AppButtonType.danger,
                onPressed: () => setState(() => showPin = true),
                icon: Icons.security,
              ),
            ],
          ],
        ),
      ),
    );
  }
}
