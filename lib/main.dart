import 'package:exapp/data/repositories/authentication_repository.dart';
import 'package:exapp/utils/app.dart';
import 'package:flutter/material.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'data/services/api_service.dart'; // Import the ApiService

Future<void> main() async {
  // Widgets Binding
  final WidgetsBinding widgetsBinding =
      WidgetsFlutterBinding.ensureInitialized();

  // GetX Local Storage
  await GetStorage.init();

  // ToDo: Await Native Splash
  FlutterNativeSplash.preserve(widgetsBinding: widgetsBinding);

  // Initialize ApiService & Authentication Repository
  Get.put(ApiService()); // Register ApiService
  Get.put(AuthenticationRepository()); // Register AuthenticationRepository

  runApp(const App());
}
