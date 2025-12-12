import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../features/characters/domain/entities/character.dart';
import '../../features/characters/presentation/pages/character_detail_page.dart';
import '../../features/characters/presentation/pages/character_list_page.dart';
import '../../features/favorites/data/models/local_character_model.dart';
import '../../features/favorites/presentation/pages/favorite_editor_page.dart';
import '../../features/favorites/presentation/pages/favorite_list_page.dart';
import '../../features/splash/presentation/pages/splash_page.dart';

class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(path: '/', builder: (context, state) => const SplashPage()),
      GoRoute(
        path: '/api-list',
        builder: (context, state) => const CharacterListPage(),
        routes: [
          GoRoute(
            path: 'detail',
            pageBuilder: (context, state) {
              final character = state.extra as Character;
              return CustomTransitionPage(
                key: state.pageKey,
                child: CharacterDetailPage(character: character),
                transitionsBuilder:
                    (context, animation, secondaryAnimation, child) {
                      return SlideTransition(
                        position:
                            Tween<Offset>(
                              begin: const Offset(1.0, 0.0),
                              end: Offset.zero,
                            ).animate(
                              CurvedAnimation(
                                parent: animation,
                                curve: Curves.easeInOut,
                              ),
                            ),
                        child: child,
                      );
                    },
              );
            },
          ),
        ],
      ),
      GoRoute(
        path: '/prefs',
        builder: (context, state) => const FavoriteListPage(),
        routes: [
          GoRoute(
            path: 'new',
            pageBuilder: (context, state) {
              final character = state.extra as Character?;
              return CustomTransitionPage(
                key: state.pageKey,
                child: FavoriteEditorPage(character: character),
                transitionsBuilder:
                    (context, animation, secondaryAnimation, child) {
                      return SlideTransition(
                        position:
                            Tween<Offset>(
                              begin: const Offset(0.0, 1.0),
                              end: Offset.zero,
                            ).animate(
                              CurvedAnimation(
                                parent: animation,
                                curve: Curves.easeInOut,
                              ),
                            ),
                        child: child,
                      );
                    },
              );
            },
          ),
          GoRoute(
            path: ':id',
            pageBuilder: (context, state) {
              final localCharacter = state.extra as LocalCharacterModel?;
              return CustomTransitionPage(
                key: state.pageKey,
                child: FavoriteEditorPage(localCharacter: localCharacter),
                transitionsBuilder:
                    (context, animation, secondaryAnimation, child) {
                      return SlideTransition(
                        position:
                            Tween<Offset>(
                              begin: const Offset(1.0, 0.0),
                              end: Offset.zero,
                            ).animate(
                              CurvedAnimation(
                                parent: animation,
                                curve: Curves.easeInOut,
                              ),
                            ),
                        child: child,
                      );
                    },
              );
            },
          ),
        ],
      ),
    ],
  );
}
