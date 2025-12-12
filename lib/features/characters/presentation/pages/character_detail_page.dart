import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:rick_and_morty_app/l10n/app_localizations.dart';
import 'package:share_plus/share_plus.dart';

import '../../domain/entities/character.dart';

class CharacterDetailPage extends StatelessWidget {
  final Character character;

  const CharacterDetailPage({super.key, required this.character});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 400,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              title: Text(
                character.name,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  shadows: [
                    Shadow(
                      offset: Offset(0, 1),
                      blurRadius: 3.0,
                      color: Colors.black,
                    ),
                  ],
                ),
              ),
              background: Hero(
                tag: 'character_image_${character.id}',
                child: CachedNetworkImage(
                  imageUrl: character.image,
                  fit: BoxFit.cover,
                  placeholder: (context, url) => Container(
                    color: Colors.grey[800],
                    child: const Center(child: CircularProgressIndicator()),
                  ),
                  errorWidget: (context, url, error) => const Icon(Icons.error),
                ),
              ),
            ),
            leading: Padding(
              padding: const EdgeInsets.all(8.0),
              child: CircleAvatar(
                backgroundColor: Colors.black.withValues(alpha: 0.5),
                child: IconButton(
                  icon: const Icon(Icons.arrow_back, color: Colors.white),
                  onPressed: () => context.pop(),
                ),
              ),
            ),
            actions: [
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: CircleAvatar(
                  backgroundColor: Colors.black.withValues(alpha: 0.5),
                  child: IconButton(
                    icon: const Icon(Icons.share, color: Colors.white),
                    onPressed: () {
                      Share.share(
                        'Check out ${character.name} from Rick and Morty!\n'
                        'Status: ${character.status}\n'
                        'Species: ${character.species}\n'
                        'Location: ${character.locationName}\n'
                        'Image: ${character.image}',
                      );
                    },
                  ),
                ),
              ),
            ],
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildSectionTitle(context, 'Info'),
                  const SizedBox(height: 10),
                  _buildInfoCard(context, [
                    _buildInfoRow(
                      context,
                      AppLocalizations.of(context)!.status,
                      character.status,
                      icon: Icons.monitor_heart,
                      color: character.status == 'Alive'
                          ? Colors.green
                          : character.status == 'Dead'
                          ? Colors.red
                          : Colors.grey,
                    ),
                    _buildInfoRow(
                      context,
                      AppLocalizations.of(context)!.species,
                      character.species,
                      icon: Icons.person,
                    ),
                    _buildInfoRow(
                      context,
                      AppLocalizations.of(context)!.type,
                      character.type.isNotEmpty
                          ? character.type
                          : AppLocalizations.of(context)!.unknown,
                      icon: Icons.category,
                    ),
                    _buildInfoRow(
                      context,
                      AppLocalizations.of(context)!.gender,
                      character.gender,
                      icon: character.gender == 'Male'
                          ? Icons.male
                          : character.gender == 'Female'
                          ? Icons.female
                          : Icons.transgender,
                    ),
                  ]),
                  const SizedBox(height: 24),
                  _buildSectionTitle(context, 'Location'),
                  const SizedBox(height: 10),
                  _buildInfoCard(context, [
                    _buildInfoRow(
                      context,
                      AppLocalizations.of(context)!.origin,
                      character.originName,
                      icon: Icons.public,
                    ),
                    _buildInfoRow(
                      context,
                      AppLocalizations.of(context)!.location,
                      character.locationName,
                      icon: Icons.location_on,
                    ),
                  ]),
                  const SizedBox(height: 100), // Space for FAB
                ],
              ),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          // Add to favorites logic
          // For now, just navigate to editor with this character
          context.push('/prefs/new', extra: character);
        },
        icon: const Icon(Icons.favorite),
        label: Text(AppLocalizations.of(context)!.addToFavorites),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }

  Widget _buildSectionTitle(BuildContext context, String title) {
    return Text(
      title,
      style: Theme.of(context).textTheme.headlineSmall?.copyWith(
        color: Theme.of(context).colorScheme.primary,
        fontWeight: FontWeight.bold,
      ),
    );
  }

  Widget _buildInfoCard(BuildContext context, List<Widget> children) {
    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(children: children),
      ),
    );
  }

  Widget _buildInfoRow(
    BuildContext context,
    String label,
    String value, {
    IconData? icon,
    Color? color,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        children: [
          if (icon != null) ...[
            Icon(icon, color: color ?? Colors.grey, size: 20),
            const SizedBox(width: 12),
          ],
          Expanded(
            flex: 2,
            child: Text(
              label,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.grey,
              ),
            ),
          ),
          Expanded(
            flex: 3,
            child: Text(
              value,
              style: Theme.of(context).textTheme.bodyLarge,
              textAlign: TextAlign.end,
            ),
          ),
        ],
      ),
    );
  }
}
