import 'dart:developer';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:n8n_test/data/settings_data.dart' as settings_data;

class SettingsOptionsView extends StatelessWidget {
  const SettingsOptionsView({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: settings_data.isDarkMode,
      builder: (context, value, child) {
        return Scaffold(
          appBar: AppBar(title: Text("Settings"), centerTitle: true),
          body: Column(
            children: [
              ListTile(
                title: Text("Change to ${value ? "Light" : "Dark"} Mode"),
                leading: CupertinoSwitch(
                  value: settings_data.isDarkMode.value,
                  onChanged: (value) => {
                    settings_data.isDarkMode.value = value,
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
