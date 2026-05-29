import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:chokh/providers/settings_state.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final settings = context.watch<SettingsState>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
      ),
      body: ListView(
        children: [
          ListTile(
            title: const Text('Confidence threshold'),
            subtitle: Text('${(settings.confidenceThreshold * 100).toStringAsFixed(0)}%'),
            trailing: SizedBox(
              width: 200,
              child: Slider(
                min: 0.1,
                max: 0.9,
                value: settings.confidenceThreshold,
                onChanged: (value) => settings.setThreshold(value),
              ),
            ),
          ),
          SwitchListTile(
            title: const Text('Use front camera'),
            value: settings.useFrontCamera,
            onChanged: (value) => settings.setUseFrontCamera(value),
          ),
        ],
      ),
    );
  }
}
