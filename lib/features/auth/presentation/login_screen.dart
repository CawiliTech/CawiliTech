import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/error/error_mapper.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../shared/components/app_button.dart';
import '../../../shared/components/app_text_field.dart';
import 'auth_controller.dart';

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final emailController = TextEditingController();
  final pinController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(authControllerProvider);

    ref.listen(authControllerProvider, (_, next) {
      next.whenOrNull(
        data: (_) => context.go('/dashboard'),
        error: (error, _) {
          final message = ErrorMapper.fromObject(error).message;
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
        },
      );
    });

    return Scaffold(
      appBar: AppBar(title: const Text('Ingia')),
      body: Padding(
        padding: const EdgeInsets.all(AppSpacing.xxl),
        child: Column(
          children: [
            AppTextField(controller: emailController, label: 'Barua pepe', keyboardType: TextInputType.emailAddress),
            const SizedBox(height: AppSpacing.lg),
            AppTextField(controller: pinController, label: 'PIN', isPassword: true, maxLength: 6),
            const SizedBox(height: AppSpacing.xxl),
            AppButton(
              label: 'Ingia',
              isLoading: state.isLoading,
              onPressed: () => ref.read(authControllerProvider.notifier).login(emailController.text, pinController.text),
            ),
          ],
        ),
      ),
    );
  }
}
