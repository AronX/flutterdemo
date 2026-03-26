import 'package:flutter/widgets.dart';

import 'app/app.dart';
import 'core/network/dio_client.dart';
import 'core/storage/local_storage.dart';
import 'features/auth/auth_controller.dart';
import 'features/home/data/home_repository.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final storage = await LocalStorage.create();
  final dioClient = DioClient();
  final authController = AuthController(storage)..restoreSession();
  final homeRepository = HomeRepository(dioClient);

  runApp(
    DemoApp(authController: authController, homeRepository: homeRepository),
  );
}
