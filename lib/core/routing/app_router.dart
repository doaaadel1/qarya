import 'package:go_router/go_router.dart';
import 'package:flutter/material.dart';

import '../../features/authentication/presentation/views/register_view.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) {
        return Scaffold(
          body: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text('Qarya Home'),

                const SizedBox(height: 20),

                ElevatedButton(
                  onPressed: () {
                    context.go('/login');
                  },
                  child: const Text('Go to Login'),
                ),
                const SizedBox(height: 12),

                ElevatedButton(
                  onPressed: () {
                    context.go('/register');
                  },
                  child: const Text('Go to Register'),
                ),
              ],
            ),
          ),
        );
      },
    ),

    GoRoute(
      path: '/login',
      builder: (context, state) {
        return const Scaffold(body: Center(child: Text('Login Screen')));
      },
    ),
    GoRoute(
      path: '/register',
      builder: (context, state) {
        return const RegisterView();
      },
    ),
  ],
);
