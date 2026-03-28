import 'package:flutter/material.dart';

class ForgotPinScreen extends StatelessWidget {
  const ForgotPinScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(title: const Text('Umesahau PIN')), body: const Center(child: Text('Mchakato wa kurejesha PIN.')));
  }
}
