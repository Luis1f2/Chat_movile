import 'package:device_preview/device_preview.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'app.dart';
import 'injection_container.dart';

import 'features/auth/presentation/providers/auth_provider.dart';

void main() {
  final injectionContainer = InjectionContainer();

  runApp(
    DevicePreview(
      enabled: !kReleaseMode,
      builder: (context) {
        return MultiProvider(
          providers: [
            ChangeNotifierProvider<AuthProvider>(
              create: (_) => injectionContainer.authProvider,
            ),
          ],
          child: const App(),
        );
      },
    ),
  );
}