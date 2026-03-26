import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../features/auth/auth_controller.dart';
import '../features/home/data/home_repository.dart';
import '../features/shell/app_shell.dart';
import 'theme.dart';

class DemoApp extends StatelessWidget {
  const DemoApp({
    super.key,
    required this.authController,
    required this.homeRepository,
  });

  final AuthController authController;
  final HomeRepository homeRepository;

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider<AuthController>.value(value: authController),
        Provider<HomeRepository>.value(value: homeRepository),
      ],
      child: MaterialApp(
        title: 'Framework App',
        debugShowCheckedModeBanner: false,
        theme: buildAppTheme(),
        home: const AppShell(),
      ),
    );
  }
}
