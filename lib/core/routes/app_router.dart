import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mini_store_app/features/auth/presentation/providers/auth_provider.dart';
import 'package:mini_store_app/features/auth/presentation/screens/login_screen.dart';
import 'package:mini_store_app/features/auth/presentation/screens/otp_screen.dart';
import 'package:mini_store_app/features/auth/presentation/screens/splash_screen.dart';
import 'package:mini_store_app/features/products/presentation/screens/home_screen.dart';
import 'package:mini_store_app/features/products/presentation/screens/product_details_screen.dart';

/// App Routes
class AppRoutes {
  AppRoutes._();

  static const String splash = '/';
  static const String login = '/login';
  static const String otp = '/otp';
  static const String home = '/home';
  static const String productDetails = '/product/:id';
}

/// GoRouter Provider
final goRouterProvider = Provider<GoRouter>((ref) {
  final authState = ref.watch(authStateProvider);

  return GoRouter(
    initialLocation: AppRoutes.splash,
    redirect: (context, state) {
      // تجاهل Redirect للـ Splash
      if (state.fullPath == AppRoutes.splash) {
        return null;
      }

      // التحقق من حالة المستخدم
      final isLoggedIn = authState.whenData((user) => user != null).value ?? false;

      // إذا كان المستخدم مسجل دخول وحاول الذهاب إلى صفحة الدخول
      if (isLoggedIn && (state.fullPath == AppRoutes.login || state.fullPath == AppRoutes.otp)) {
        return AppRoutes.home;
      }

      // إذا لم يكن المستخدم مسجل دخول وحاول الذهاب إلى صفحة البيت
      if (!isLoggedIn && state.fullPath == AppRoutes.home) {
        return AppRoutes.login;
      }

      return null;
    },
    routes: [
      GoRoute(
        path: AppRoutes.splash,
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: AppRoutes.login,
        builder: (context, state) => const LoginScreen(),
        routes: [
          GoRoute(
            path: 'otp',
            builder: (context, state) {
              final phoneNumber = state.extra as String?;
              return OtpScreen(phoneNumber: phoneNumber ?? '');
            },
          ),
        ],
      ),
      GoRoute(
        path: AppRoutes.home,
        builder: (context, state) => const HomeScreen(),
        routes: [
          GoRoute(
            path: 'product/:id',
            builder: (context, state) {
              final productId = state.pathParameters['id'] ?? '';
              return ProductDetailsScreen(productId: productId);
            },
          ),
        ],
      ),
    ],
    errorPageBuilder: (context, state) {
      return MaterialPage(
        child: Scaffold(
          appBar: AppBar(title: const Text('خطأ')),
          body: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('صفحة غير موجودة: ${state.fullPath}'),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: () => context.go(AppRoutes.home),
                  child: const Text('العودة للبيت'),
                ),
              ],
            ),
          ),
        ),
      );
    },
  );
});
