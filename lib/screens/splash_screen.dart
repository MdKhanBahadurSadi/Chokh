import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:chokh/providers/app_state.dart';
import 'package:chokh/repositories/detector_repository.dart';
import 'package:chokh/services/permission_service.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();

    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.remove_red_eye,
              size: 80,
              color: Color(0xFF00C896),
            ),
            const SizedBox(height: 16),
            const Text(
              'Chokh',
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 48),
            if (state.isLoading)
              const CircularProgressIndicator(color: Color(0xFF00C896))
            else if (state.errorMessage != null) ...[
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Text(
                  state.errorMessage!,
                  style: const TextStyle(color: Colors.red),
                  textAlign: TextAlign.center,
                ),
              ),
              ElevatedButton(
                onPressed: () {
                  context.read<AppState>().initialize(
                        context.read<DetectorRepository>(),
                        context.read<PermissionService>(),
                      );
                },
                child: const Text('Retry'),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
