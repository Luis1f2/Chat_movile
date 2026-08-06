import 'package:device_preview/device_preview.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'app.dart';
import 'injection_container.dart';

import 'features/auth/presentation/providers/auth_provider.dart';
import 'features/message/presentation/providers/message_provider.dart';
import 'features/friends/presentation/providers/friends_provider.dart';

void main() {
  final injectionContainer = InjectionContainer();

  runApp(
    DevicePreview(
      enabled: kIsWeb && !kReleaseMode,
      builder: (context) {
        return MultiProvider(
          providers: [
            ChangeNotifierProvider<AuthProvider>(
              create: (_) => injectionContainer.authProvider,
            ),
            ChangeNotifierProvider<MessageProvider>(
              create: (_) => injectionContainer.messageProvider,
            ),
            ChangeNotifierProvider<FriendsProvider>(
              create: (_) => injectionContainer.friendsProvider,
            ),
          ],
          child: const App(),
        );
      },
    ),
  );
}
