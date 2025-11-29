import 'package:blink_chat/core/cache/secure_cache_helper.dart';
import 'package:blink_chat/core/router/router_names.dart';
import 'package:blink_chat/core/router/router_paths.dart';
import 'package:blink_chat/presentation/home/views/home_screen.dart';
import 'package:blink_chat/presentation/login/views/login_screen.dart';
import 'package:go_router/go_router.dart';

import '../../presentation/error/error_screen.dart';

final GoRouter appRouter = GoRouter(
    routes: [
      GoRoute(
          path: RouterPaths.login,
          name: RouterNames.login,
          builder: (context, state) => const LoginScreen()),
      GoRoute(
          path: RouterPaths.main,
          name: RouterNames.main,
          builder: (context, state) => const HomeScreen()),
    ],
    redirect: (context, state) async {
      final isLoggedIn = await SecureCacheHelper().getAuthToken();
      if (isLoggedIn != null && isLoggedIn.isNotEmpty) {
        return RouterPaths.main;
      }
      return RouterPaths.login;
    },
    errorBuilder: (context, state) => const ErrorScreen());
