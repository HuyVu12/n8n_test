import 'package:flutter/material.dart';
import 'package:n8n_test/features/menu_option/menu_option.dart';
import 'package:n8n_test/data/settings_data.dart' as settings_data;

void main() {
  runApp(MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: settings_data.isDarkMode,
      builder: (context, isDarkMode, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          theme: ThemeData(
            useMaterial3: true,
            useSystemColors: true,
            colorScheme: isDarkMode ? ColorScheme.dark() : ColorScheme.light(),
          ),
          home: MenuOption(),
        );
      },
    );
  }
}
