import 'trust_level.dart';

class DeviceTrustState {
  const DeviceTrustState({required this.trustLevel, required this.riskScore, required this.deviceStatus});

  final TrustLevel trustLevel;
  final int riskScore;
  final String deviceStatus;

  factory DeviceTrustState.fromJson(Map<String, dynamic> json) {
    final trustLevel = switch (json['trust_level'] as String? ?? 'UNVERIFIED') {
      'TRUSTED' => TrustLevel.trusted,
      'LOW_TRUST' => TrustLevel.lowTrust,
      'SUSPICIOUS' => TrustLevel.suspicious,
      _ => TrustLevel.unverified,
    };
    return DeviceTrustState(
      trustLevel: trustLevel,
      riskScore: json['risk_score'] as int? ?? 50,
      deviceStatus: json['device_status'] as String? ?? 'unknown',
    );
  }

  Map<String, dynamic> toJson() => {
        'trust_level': trustLevel.name,
        'risk_score': riskScore,
        'device_status': deviceStatus,
      };
}
