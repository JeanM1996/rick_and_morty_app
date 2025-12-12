import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:rick_and_morty_app/l10n/app_localizations.dart';

import '../../../../injection_container.dart';
import '../../../characters/domain/entities/character.dart';
import '../../data/models/local_character_model.dart';
import '../cubit/preference_cubit.dart';

class FavoriteEditorPage extends StatefulWidget {
  final Character? character;
  final LocalCharacterModel? localCharacter;

  const FavoriteEditorPage({super.key, this.character, this.localCharacter});

  @override
  State<FavoriteEditorPage> createState() => _FavoriteEditorPageState();
}

class _FavoriteEditorPageState extends State<FavoriteEditorPage> {
  final _customNameController = TextEditingController();
  late final int _characterId;
  late final String _image;
  late final String _originalName;
  late final String _status;
  late final String _species;
  late final String _type;
  late final String _gender;
  late final String _originName;
  late final String _locationName;

  @override
  void initState() {
    super.initState();
    if (widget.localCharacter != null) {
      _characterId = widget.localCharacter!.id;
      _customNameController.text = widget.localCharacter!.customName;
      _image = widget.localCharacter!.image;
      _originalName = widget.localCharacter!.name;
      _status = widget.localCharacter!.status;
      _species = widget.localCharacter!.species;
      _type = widget.localCharacter!.type;
      _gender = widget.localCharacter!.gender;
      _originName = widget.localCharacter!.originName;
      _locationName = widget.localCharacter!.locationName;
    } else if (widget.character != null) {
      _characterId = widget.character!.id;
      _customNameController.text = widget.character!.name;
      _image = widget.character!.image;
      _originalName = widget.character!.name;
      _status = widget.character!.status;
      _species = widget.character!.species;
      _type = widget.character!.type;
      _gender = widget.character!.gender;
      _originName = widget.character!.originName;
      _locationName = widget.character!.locationName;
    } else {
      // Should not happen, but handle gracefully
      _characterId = 0;
      _image = '';
      _originalName = '';
      _status = '';
      _species = '';
      _type = '';
      _gender = '';
      _originName = '';
      _locationName = '';
    }
  }

  @override
  void dispose() {
    _customNameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<PreferenceCubit>(),
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            widget.localCharacter != null
                ? AppLocalizations.of(context)!.editFavorite
                : AppLocalizations.of(context)!.addFavorite,
          ),
        ),
        body: Builder(
          builder: (context) {
            return SingleChildScrollView(
              child: Column(
                children: [
                  Hero(
                    tag: 'favorite_editor_image_$_characterId',
                    child: CachedNetworkImage(
                      imageUrl: _image,
                      height: 300,
                      width: double.infinity,
                      fit: BoxFit.cover,
                      placeholder: (context, url) => Container(
                        height: 300,
                        color: Colors.grey[800],
                        child: const Center(child: CircularProgressIndicator()),
                      ),
                      errorWidget: (context, url, error) => Container(
                        height: 300,
                        color: Colors.grey[800],
                        child: const Icon(Icons.error, size: 50),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(24.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          AppLocalizations.of(context)!.originalName,
                          style: Theme.of(context).textTheme.titleSmall
                              ?.copyWith(
                                color: Colors.grey,
                                fontWeight: FontWeight.bold,
                              ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          _originalName,
                          style: Theme.of(context).textTheme.headlineSmall
                              ?.copyWith(
                                fontWeight: FontWeight.bold,
                                color: Theme.of(context).colorScheme.primary,
                              ),
                        ),
                        const SizedBox(height: 24),
                        TextField(
                          controller: _customNameController,
                          decoration: InputDecoration(
                            labelText: AppLocalizations.of(context)!.customName,
                            prefixIcon: const Icon(Icons.edit),
                            helperText:
                                'Give your favorite character a nickname!',
                          ),
                        ),
                        const SizedBox(height: 32),
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton.icon(
                            onPressed: () {
                              if (_customNameController.text.isEmpty) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(
                                      AppLocalizations.of(
                                        context,
                                      )!.pleaseEnterName,
                                    ),
                                    backgroundColor: Colors.red,
                                  ),
                                );
                                return;
                              }

                              final characterToSave = LocalCharacterModel(
                                id: _characterId,
                                name: _originalName,
                                image: _image,
                                status: _status,
                                species: _species,
                                type: _type,
                                gender: _gender,
                                originName: _originName,
                                locationName: _locationName,
                                customName: _customNameController.text,
                              );

                              context.read<PreferenceCubit>().saveFavorite(
                                characterToSave,
                              );

                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text('Favorite saved!'),
                                  backgroundColor: Colors.green,
                                ),
                              );
                              context.pop();
                            },
                            icon: const Icon(Icons.save),
                            label: Text(AppLocalizations.of(context)!.save),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
