import 'package:flutter/material.dart';

import '../../../shared/components/empty_state.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Arifa')),
      body: EmptyState(
        icon: Icons.notifications_none,
        message: 'Hakuna arifa mpya kwa sasa.',
        actionLabel: 'Rudi Dashibodi',
        onAction: () => Navigator.pop(context),
      ),
    );
  }
}
