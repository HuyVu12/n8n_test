import 'package:flutter/material.dart';
import 'package:n8n_test/presentation/views/menu_option.dart';

void main() {
  runApp(MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      // debugShowMaterialGrid: true,
      theme: ThemeData(colorScheme: ColorScheme.light()),
      home: MenuOption(),
    );
  }
}
