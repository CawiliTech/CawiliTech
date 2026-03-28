import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/app_spacing.dart';
import '../../../shared/components/app_button.dart';
import '../../../shared/components/app_card.dart';
import '../../../shared/components/empty_state.dart';
import '../../../shared/components/status_badge.dart';
import 'devices_controller.dart';

class DevicesScreen extends ConsumerWidget {
  const DevicesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(devicesControllerProvider);
    return Scaffold(
      appBar: AppBar(title: const Text('Vifaa Vyangu')),
      body: state.when(
        data: (devices) {
          if (devices.isEmpty) {
            return EmptyState(
              icon: Icons.devices_other,
              message: 'Bado hujasajili kifaa chochote.',
              actionLabel: 'Sajili Kifaa',
              onAction: () {},
            );
          }
          return RefreshIndicator(
            onRefresh: ref.read(devicesControllerProvider.notifier).refreshDevices,
            child: ListView.separated(
              padding: const EdgeInsets.all(AppSpacing.lg),
              itemBuilder: (context, index) {
                final device = devices[index];
                return AppCard(
                  onTap: () => context.go('/devices/${device.id}'),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [Text(device.name, style: Theme.of(context).textTheme.titleLarge), StatusBadge(type: device.status)],
                      ),
                      const SizedBox(height: 8),
                      Text('${device.brand} • ${device.model}'),
                      Text('IMEI: ${device.imei}'),
                      Text('Mwisho: ${device.lastActivity}'),
                    ],
                  ),
                );
              },
              separatorBuilder: (_, _) => const SizedBox(height: 12),
              itemCount: devices.length,
            ),
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stack) => Center(child: Text('$error')),
      ),
      floatingActionButton: AppButton(
        label: 'Sajili Kifaa',
        onPressed: () {},
        icon: Icons.add,
        fullWidth: false,
      ),
    );
  }
}
