import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Wasifu')),
      body: const Center(child: Text('Taarifa za mtumiaji na usalama wa akaunti.')),
    );
  }
}
