import 'package:flutter/material.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Mipangilio ya Usalama')),
      body: ListView(
        children: const [
          ListTile(leading: Icon(Icons.lock_outline), title: Text('Badilisha PIN')),
          ListTile(leading: Icon(Icons.security), title: Text('Mambo ya Uthibitishaji')),
          ListTile(leading: Icon(Icons.help_outline), title: Text('Msaada')),
          ListTile(leading: Icon(Icons.gavel_outlined), title: Text('Sheria na Masharti')),
        ],
      ),
    );
  }
}
