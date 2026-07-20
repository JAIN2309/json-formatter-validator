import 'package:flutter/material.dart';
import 'screens/json_editor_screen.dart';
import 'theme/app_theme.dart';

void main() {
  runApp(const JsonFormatterApp());
}

class JsonFormatterApp extends StatelessWidget {
  const JsonFormatterApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'JSON Formatter & Validator',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkTheme,
      home: const JsonEditorScreen(),
    );
  }
}
