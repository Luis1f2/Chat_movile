import 'package:device_preview/device_preview.dart';
import 'package:flutter/material.dart';

import 'features/auth/presentation/pages/login_page.dart';
import 'features/auth/presentation/pages/register_page.dart';
import 'features/friends/presentation/pages/friends_page.dart';
import 'features/message/presentation/pages/messages_page.dart';

import 'shared/theme/theme.dart';
import 'shared/theme/util.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = createTextTheme(context, 'Roboto', 'Roboto');

    final materialTheme = MaterialTheme(textTheme);

    return MaterialApp(
      title: 'Mensajería App',
      debugShowCheckedModeBanner: false,

      // DevicePreview
      locale: DevicePreview.locale(context),
      builder: DevicePreview.appBuilder,

      // Material 3 Theme
      theme: materialTheme.light(),
      darkTheme: materialTheme.dark(),
      themeMode: ThemeMode.dark,

      // Navegación 1.0
      initialRoute: LoginPage.routeName,
      routes: {
        LoginPage.routeName: (_) => const LoginPage(),
        RegisterPage.routeName: (_) => const RegisterPage(),
        FriendsPage.routeName: (_) => const FriendsPage(),
        MessagesPage.routeName: (_) => const MessagesPage(),
      },
    );
  }
}
