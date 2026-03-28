import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';

class OfflineBanner extends StatelessWidget {
  const OfflineBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.warning,
      width: double.infinity,
      padding: const EdgeInsets.all(8),
      child: const SafeArea(
        bottom: false,
        child: Text(
          'Huna intaneti. Baadhi ya huduma hazitapatikana.',
          textAlign: TextAlign.center,
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
        ),
      ),
    );
  }
}
