import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'screens/screen_a.dart';
import 'screens/screen_b.dart';
import 'screens/screen_c.dart';

final GoRouter router = GoRouter(
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => const ScreenA(),
    ),
    GoRoute(
      path: '/screenB',
      builder: (context, state) {
        final extra = state.extra as Map<String, dynamic>?;
        return ScreenB(
          phrase: extra?['phrase'],
          hashtags: extra?['hashtags'],
        );
      },
    ),
    GoRoute(
      path: '/screenC',
      builder: (context, state) => const ScreenC(),
    ),
  ],
);