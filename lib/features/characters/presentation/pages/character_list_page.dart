import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:rick_and_morty_app/core/localization/cubit/locale_cubit.dart';
import 'package:rick_and_morty_app/core/theme/cubit/theme_cubit.dart';
import 'package:rick_and_morty_app/features/characters/presentation/widgets/character_grid_item.dart';
import 'package:rick_and_morty_app/features/characters/presentation/widgets/character_list_item.dart';
import 'package:rick_and_morty_app/features/characters/presentation/widgets/filter_bottom_sheet.dart';
import 'package:rick_and_morty_app/l10n/app_localizations.dart';

import '../../../../injection_container.dart';
import '../cubit/api_cubit.dart';
import '../cubit/api_state.dart';

class CharacterListPage extends StatelessWidget {
  const CharacterListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<ApiCubit>()..loadCharacters(),
      child: const CharacterListView(),
    );
  }
}

class CharacterListView extends StatefulWidget {
  const CharacterListView({super.key});

  @override
  State<CharacterListView> createState() => _CharacterListViewState();
}

class _CharacterListViewState extends State<CharacterListView> {
  final _scrollController = ScrollController();
  final _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_isBottom) {
      context.read<ApiCubit>().loadCharacters();
    }
  }

  bool get _isBottom {
    if (!_scrollController.hasClients) return false;
    final maxScroll = _scrollController.position.maxScrollExtent;
    final currentScroll = _scrollController.offset;
    return currentScroll >= (maxScroll * 0.9);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        controller: _scrollController,
        slivers: [
          SliverAppBar(
            expandedHeight: 120.0,
            floating: true,
            pinned: true,
            title: Text(AppLocalizations.of(context)!.characterListTitle),
            actions: [
              IconButton(
                icon: Icon(
                  context.watch<ThemeCubit>().state == ThemeMode.dark
                      ? Icons.light_mode
                      : Icons.dark_mode,
                ),
                onPressed: () {
                  context.read<ThemeCubit>().toggleTheme();
                },
              ),
              PopupMenuButton<Locale>(
                icon: const Icon(Icons.language),
                onSelected: (Locale locale) {
                  context.read<LocaleCubit>().changeLocale(locale);
                },
                itemBuilder: (BuildContext context) => <PopupMenuEntry<Locale>>[
                  const PopupMenuItem<Locale>(
                    value: Locale('en'),
                    child: Text('English'),
                  ),
                  const PopupMenuItem<Locale>(
                    value: Locale('es'),
                    child: Text('Español'),
                  ),
                ],
              ),
              IconButton(
                icon: const Icon(Icons.favorite),
                onPressed: () {
                  context.push('/prefs');
                },
              ),
            ],
            bottom: PreferredSize(
              preferredSize: const Size.fromHeight(60.0),
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
                child: Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _searchController,
                        decoration: InputDecoration(
                          hintText: AppLocalizations.of(
                            context,
                          )!.searchPlaceholder,
                          prefixIcon: const Icon(Icons.search),
                          filled: true,
                          fillColor: Theme.of(context).cardColor,
                        ),
                        onChanged: (value) {
                          context.read<ApiCubit>().search(value);
                        },
                        onSubmitted: (query) {
                          if (query.isEmpty) {
                            context.read<ApiCubit>().loadCharacters(
                              reset: true,
                            );
                          } else {
                            context.read<ApiCubit>().search(query);
                          }
                        },
                      ),
                    ),
                    const SizedBox(width: 8),
                    IconButton(
                      icon: const Icon(Icons.filter_list),
                      onPressed: () {
                        final apiCubit = context.read<ApiCubit>();
                        final state = apiCubit.state;
                        String? currentStatus;
                        String? currentGender;
                        if (state is ApiLoaded) {
                          currentStatus = state.status;
                          currentGender = state.gender;
                        }

                        showModalBottomSheet(
                          context: context,
                          builder: (context) => FilterBottomSheet(
                            currentStatus: currentStatus,
                            currentGender: currentGender,
                            onApply: (status, gender) {
                              apiCubit.loadCharacters(
                                reset: true,
                                status: status,
                                gender: gender,
                              );
                            },
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
          ),
          BlocBuilder<ApiCubit, ApiState>(
            builder: (context, state) {
              if (state is ApiInitial ||
                  (state is ApiLoading && state is! ApiLoaded)) {
                return const SliverFillRemaining(
                  child: Center(child: CircularProgressIndicator()),
                );
              } else if (state is ApiError) {
                return SliverFillRemaining(
                  child: Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          state.message,
                          style: const TextStyle(color: Colors.red),
                        ),
                        const SizedBox(height: 10),
                        ElevatedButton(
                          onPressed: () => context
                              .read<ApiCubit>()
                              .loadCharacters(reset: true),
                          child: Text(AppLocalizations.of(context)!.retry),
                        ),
                      ],
                    ),
                  ),
                );
              } else if (state is ApiLoaded) {
                if (state.characters.isEmpty) {
                  return const SliverFillRemaining(
                    child: Center(child: Text('No characters found')),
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
                    delegate: SliverChildBuilderDelegate(
                      (context, index) {
                        if (index >= state.characters.length) {
                          return const Center(
                            child: Padding(
                              padding: EdgeInsets.all(16.0),
                              child: CircularProgressIndicator(),
                            ),
                          );
                        }
                        final character = state.characters[index];
                        return CharacterGridItem(character: character);
                      },
                      childCount: state.hasReachedMax
                          ? state.characters.length
                          : state.characters.length + 1,
                    ),
                  );
                } else {
                  return SliverList(
                    delegate: SliverChildBuilderDelegate(
                      (context, index) {
                        if (index >= state.characters.length) {
                          return const Center(
                            child: Padding(
                              padding: EdgeInsets.all(16.0),
                              child: CircularProgressIndicator(),
                            ),
                          );
                        }
                        final character = state.characters[index];
                        return CharacterListItem(character: character);
                      },
                      childCount: state.hasReachedMax
                          ? state.characters.length
                          : state.characters.length + 1,
                    ),
                  );
                }
              }
              return const SliverToBoxAdapter(child: SizedBox.shrink());
            },
          ),
        ],
      ),
    );
  }
}
