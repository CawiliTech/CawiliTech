import 'package:equatable/equatable.dart';

import '../../shared/components/status_badge.dart';

class DeviceModel extends Equatable {
  const DeviceModel({
    required this.id,
    required this.name,
    required this.brand,
    required this.model,
    required this.imei,
    required this.lastActivity,
    required this.status,
  });

  final String id;
  final String name;
  final String brand;
  final String model;
  final String imei;
  final DateTime lastActivity;
  final StatusBadgeType status;

  @override
  List<Object?> get props => [id, name, brand, model, imei, lastActivity, status];

  factory DeviceModel.fromJson(Map<String, dynamic> json) {
    final status = switch (json['status'] as String? ?? 'active') {
      'stolen' => StatusBadgeType.stolen,
      'blocked' => StatusBadgeType.blocked,
      'pending' => StatusBadgeType.pending,
      'verified' => StatusBadgeType.verified,
      _ => StatusBadgeType.active,
    };

    return DeviceModel(
      id: json['id'] as String,
      name: json['name'] as String,
      brand: json['brand'] as String,
      model: json['model'] as String,
      imei: json['imei'] as String,
      lastActivity: DateTime.tryParse(json['last_activity'] as String? ?? '') ?? DateTime.now(),
      status: status,
    );
  }
}
