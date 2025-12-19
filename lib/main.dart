// lib/main.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:go_router/go_router.dart';

import 'firebase_options.dart';
import 'models/book.dart';
import 'pages/auth/login_page.dart';
import 'pages/auth/signup_page.dart';
import 'pages/home/book_detail_page.dart';
import 'pages/home/home_page.dart';
import 'pages/settings_page.dart';
import 'providers/auth_provider.dart';
import 'providers/theme_provider.dart'; // Imports themeModeProvider

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const ProviderScope(child: MyApp()));
}

// 1. Router Setup
final _routerProvider = Provider<GoRouter>((ref) {
  final authState = ref.watch(authStateProvider);
  final isUserLoggedIn = authState.value != null;

  return GoRouter(
    initialLocation: '/',
    redirect: (context, state) {
      final isAuthPage = state.matchedLocation == '/login' || state.matchedLocation == '/signup';

      if (!isUserLoggedIn && !isAuthPage) {
        return '/login';
      }
      if (isUserLoggedIn && isAuthPage) {
        return '/';
      }
      return null;
    },
    routes: [
      GoRoute(path: '/', builder: (context, state) => const HomePage()),
      GoRoute(path: '/login', builder: (context, state) => const LoginPage()),
      GoRoute(path: '/signup', builder: (context, state) => const SignUpPage()),
      GoRoute(path: '/settings', builder: (context, state) => const SettingsPage()),
      GoRoute(
        path: '/book-detail',
        name: 'bookDetail',
        builder: (context, state) {
          final book = state.extra as Book?;
          if (book == null) return const Center(child: Text('Error: Book not found'));
          return BookDetailPage(book: book);
        },
      ),
    ],
  );
});

// 2. Main App Widget
class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // CRITICAL: Watch the themeModeProvider directly to get the ThemeMode value.
    final themeMode = ref.watch(themeModeProvider);

    final router = ref.watch(_routerProvider);

    return MaterialApp.router(
      title: 'Book Catalog',
      debugShowCheckedModeBanner: false,

      // Apply the theme state
      themeMode: themeMode,

      // Define your Light Theme
      theme: ThemeData(
        colorSchemeSeed: Colors.deepPurple,
        useMaterial3: true,
        brightness: Brightness.light,
      ),
      // Define your Dark Theme
      darkTheme: ThemeData(
        colorSchemeSeed: Colors.deepPurple,
        useMaterial3: true,
        brightness: Brightness.dark,
      ),

      routerConfig: router,
    );
  }
}