import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:rick_and_morty_app/features/favorites/presentation/widgets/favorite_grid_item.dart';
import 'package:rick_and_morty_app/features/favorites/presentation/widgets/favorite_list_item.dart';
import 'package:rick_and_morty_app/l10n/app_localizations.dart';

import '../../../../injection_container.dart';
import '../cubit/preference_cubit.dart';
import '../cubit/preference_state.dart';

class FavoriteListPage extends StatelessWidget {
  const FavoriteListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<PreferenceCubit>()..loadFavorites(),
      child: const FavoriteListView(),
    );
  }
}

class FavoriteListView extends StatelessWidget {
  const FavoriteListView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 120.0,
            floating: true,
            pinned: true,
            title: Text(AppLocalizations.of(context)!.favoritesTitle),
          ),
          BlocBuilder<PreferenceCubit, PreferenceState>(
            builder: (context, state) {
              if (state is PreferenceLoading) {
                return const SliverFillRemaining(
                  child: Center(child: CircularProgressIndicator()),
                );
              } else if (state is PreferenceError) {
                return SliverFillRemaining(
                  child: Center(child: Text(state.message)),
                );
              } else if (state is PreferenceLoaded) {
                if (state.favorites.isEmpty) {
                  return SliverFillRemaining(
                    child: Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(
                            Icons.favorite_border,
                            size: 64,
                            color: Colors.grey,
                          ),
                          const SizedBox(height: 16),
                          Text(AppLocalizations.of(context)!.noFavorites),
                        ],
                      ),
                    ),
                  );
                }
                final isWideScreen = MediaQuery.of(context).size.width > 600;

                if (isWideScreen) {
                  return SliverGrid(
                    gridDelegate:
                        const SliverGridDelegateWithMaxCrossAxisExtent(
                          maxCrossAxisExtent: 300,
                          childAspectRatio: 0.8,
                          crossAxisSpacing: 16,
                          mainAxisSpacing: 16,
                        ),
                    delegate: SliverChildBuilderDelegate((context, index) {
                      final favorite = state.favorites[index];
                      return FavoriteGridItem(favorite: favorite);
                    }, childCount: state.favorites.length),
                  );
                } else {
                  return SliverList(
                    delegate: SliverChildBuilderDelegate((context, index) {
                      final favorite = state.favorites[index];
                      return FavoriteListItem(favorite: favorite);
                    }, childCount: state.favorites.length),
                  );
                }
              }
              return const SliverToBoxAdapter(child: SizedBox.shrink());
            },
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // Navigate to API list to select a character
          context.go('/api-list');
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
