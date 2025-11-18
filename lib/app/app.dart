import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import '../core/theme/app_theme.dart';
import '../core/router/app_router.dart';
import '../features/auth/presentation/providers/auth_provider.dart';

class DiscoverLKApp extends ConsumerWidget {
  const DiscoverLKApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(appRouterProvider);
    
    return MaterialApp.router(
      title: 'DiscoverLK',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.light,
      routerConfig: router,
      locale: const Locale('en'),
      supportedLocales: const [
        Locale('en', ''), // English
        Locale('si', ''), // Sinhala
        Locale('ta', ''), // Tamil
      ],
    );
  }
}
