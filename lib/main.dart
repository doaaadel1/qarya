import 'package:flutter/material.dart';
import 'injection_container.dart';
import 'core/theme/app_theme.dart';
import 'core/routing/app_router.dart';
 import 'package:flutter_localizations/flutter_localizations.dart';
 

void main() {
  setupDependencies();
  runApp(const MyApp());
}

 class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
     

// Inside your app's build method:
return MaterialApp.router(
  theme: AppTheme.light,
  darkTheme: AppTheme.dark,
  themeMode: ThemeMode.system,
  locale: const Locale('ar'),
  supportedLocales: const [Locale('ar'), Locale('en')],
  localizationsDelegates: GlobalMaterialLocalizations.delegates,
  routerConfig: appRouter, // Replace with your existing first screen.
);

  }
}
 