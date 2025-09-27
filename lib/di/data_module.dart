



import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:get_it/get_it.dart';
import 'package:tutorial_flutter/services/auth_service.dart';
import 'package:tutorial_flutter/services/database_service.dart';

import '../firebase_options.dart';

final GetIt getIt = GetIt.instance;

Future<void> setupDi() async{
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  await DatabaseService.init();

  getIt.registerLazySingleton<FirebaseAuth>(() => FirebaseAuth.instance);
  getIt.registerLazySingleton<AuthService>(() => AuthService(getIt<FirebaseAuth>()));

}