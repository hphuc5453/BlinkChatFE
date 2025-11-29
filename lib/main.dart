import 'package:blink_chat/core/router/app_router.dart';
import 'package:blink_chat/data/data_sources/sendbird_data_source.dart';
import 'package:blink_chat/data/repositories_impl/sendbird_repository_impl.dart';
import 'package:blink_chat/domain/repositories/sendbird_repository.dart';
import 'package:blink_chat/firebase_options.dart';
import 'package:blink_chat/presentation/login/bloc/login_bloc.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

import 'data/data_sources/firebase_data_source.dart';
import 'data/repositories_impl/firebase_repository_impl.dart';
import 'domain/repositories/firebase_repository.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  await dotenv.load(fileName: "assets/.env");

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider<FirebaseRepository>(
          create: (context) => FirebaseRepositoryImpl(FirebaseDataSource()),
        ),
        RepositoryProvider<SendbirdRepository>(
          create: (context) => SendbirdRepositoryImpl(SendbirdDataSource()),
        )
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider<LoginBloc>(
            create: (context) => LoginBloc(context.read<FirebaseRepository>(),
                context.read<SendbirdRepository>()),
          ),
        ],
        child: MaterialApp.router(
          routerConfig: appRouter,
          theme: ThemeData.light(),
        ),
      ),
    );
  }
}
