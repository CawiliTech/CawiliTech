import 'package:flutter/material.dart';

import '../../../core/theme/app_spacing.dart';
import '../../../shared/components/app_button.dart';
import '../../../shared/components/app_text_field.dart';

class RecoveryScreen extends StatefulWidget {
  const RecoveryScreen({super.key});

  @override
  State<RecoveryScreen> createState() => _RecoveryScreenState();
}

class _RecoveryScreenState extends State<RecoveryScreen> {
  final pinController = TextEditingController();
  final otpController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Urejeshaji wa Akaunti')),
      body: ListView(
        padding: const EdgeInsets.all(AppSpacing.xxl),
        children: [
          const Text('Kifaa kinaonekana kipya. Kamilisha urejeshaji kwa hatua za usalama.'),
          const SizedBox(height: AppSpacing.xxl),
          AppTextField(controller: pinController, label: 'PIN ya akaunti', isPassword: true, maxLength: 6),
          const SizedBox(height: AppSpacing.lg),
          AppTextField(controller: otpController, label: 'OTP', keyboardType: TextInputType.number),
          const SizedBox(height: AppSpacing.lg),
          const ListTile(leading: Icon(Icons.history), title: Text('Kagua historia ya kifaa kilichopita')),
          const SizedBox(height: AppSpacing.lg),
          AppButton(label: 'Thibitisha Urejeshaji', onPressed: () {}),
        ],
      ),
    );
  }
}
