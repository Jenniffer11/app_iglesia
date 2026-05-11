import 'package:app_iglesia/src/app/home/app_shell_page.dart';
import 'package:app_iglesia/src/app/theme/app_theme.dart';
import 'package:flutter/material.dart';

class ChurchManagementApp extends StatelessWidget {
  const ChurchManagementApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Nexo Gestion',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      home: const AppShellPage(),
    );
  }
}
