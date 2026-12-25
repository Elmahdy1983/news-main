// lib/features/views/settings_view.dart

import 'package:flutter/material.dart';
import 'package:news/main.dart';
import 'package:news/features/views/about_view.dart';

class SettingsView extends StatefulWidget {
  const SettingsView({super.key});

  @override
  State<SettingsView> createState() => _SettingsViewState();
}

class _SettingsViewState extends State<SettingsView> {
  bool notifications = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('الإعدادات')),
      body: ListView(
        children: [
          ValueListenableBuilder<ThemeMode>(
            valueListenable: themeNotifier,
            builder: (context, mode, child) {
              return SwitchListTile(
                secondary: const Icon(Icons.dark_mode),
                title: const Text('الوضع الليلي'),
                value: mode == ThemeMode.dark,
                onChanged: (isDark) {
                  themeNotifier.value =
                      isDark ? ThemeMode.dark : ThemeMode.light;
                },
              );
            },
          ),
          SwitchListTile(
            secondary: const Icon(Icons.notifications),
            title: const Text('الإشعارات'),
            value: notifications,
            onChanged: (value) => setState(() => notifications = value),
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.info_outline),
            title: const Text('عن التطبيق'),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const AboutView()),
              );
            },
          ),
        ],
      ),
    );
  }
}