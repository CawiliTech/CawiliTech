import 'package:flutter/material.dart';

import '../core/theme/app_theme.dart';
import 'app_router.dart';

class RasimishaApp extends StatelessWidget {
  const RasimishaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Rasimisha',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: ThemeData.dark(useMaterial3: true),
      routerConfig: appRouter,
    );
  }
}
