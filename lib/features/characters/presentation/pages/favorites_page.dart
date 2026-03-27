import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/favorites/favorites_bloc.dart';
import '../bloc/favorites/favorites_event.dart';
import '../bloc/favorites/favorites_state.dart';
import '../widgets/character_card.dart';

class FavoritesPage extends StatelessWidget {
  const FavoritesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('⭐ Favorites'),
        actions: [
          // Sort menu — only shown when there are favorites
          BlocBuilder<FavoritesBloc, FavoritesState>(
            builder: (context, state) {
              if (state is! FavoritesLoaded || state.favorites.isEmpty) {
                return const SizedBox.shrink();
              }
              return _SortMenuButton(currentSort: state.sortType);
            },
          ),
        ],
      ),
      body: BlocBuilder<FavoritesBloc, FavoritesState>(
        builder: (context, state) {
          if (state is FavoritesLoaded) {
            if (state.favorites.isEmpty) {
              return const _EmptyFavoritesView();
            }

            return ListView.builder(
              itemCount: state.favorites.length,
              itemBuilder: (context, index) {
                final character = state.favorites[index];
                return CharacterCard(
                  key: ValueKey(character.id),
                  // Force isFavorite=true so the star is always filled
                  character: character.copyWith(isFavorite: true),
                  showRemoveButton: true,
                );
              },
            );
          }

          if (state is FavoritesError) {
            return Center(
              child: Text(
                state.message,
                style: const TextStyle(color: Colors.grey),
              ),
            );
          }

          return const Center(child: CircularProgressIndicator());
        },
      ),
    );
  }
}

// ─── Sort popup button ────────────────────────────────────────────────────────

class _SortMenuButton extends StatelessWidget {
  final FavoritesSortType currentSort;

  const _SortMenuButton({required this.currentSort});

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton<FavoritesSortType>(
      icon: const Icon(Icons.sort_rounded),
      tooltip: 'Sort favorites',
      initialValue: currentSort,
      onSelected: (type) =>
          context.read<FavoritesBloc>().add(SortFavoritesEvent(type)),
      itemBuilder: (_) => FavoritesSortType.values
          .map(
            (type) => PopupMenuItem<FavoritesSortType>(
              value: type,
              child: Row(
                children: [
                  Icon(
                    currentSort == type
                        ? Icons.radio_button_checked
                        : Icons.radio_button_off,
                    size: 18,
                    color: currentSort == type
                        ? Theme.of(context).colorScheme.primary
                        : Colors.grey,
                  ),
                  const SizedBox(width: 10),
                  Text(type.label),
                ],
              ),
            ),
          )
          .toList(),
    );
  }
}

// ─── Empty state ──────────────────────────────────────────────────────────────

class _EmptyFavoritesView extends StatelessWidget {
  const _EmptyFavoritesView();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(40),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.star_outline_rounded,
              size: 90,
              color: Colors.grey.withOpacity(0.4),
            ),
            const SizedBox(height: 20),
            Text(
              'No favorites yet',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: Colors.grey,
                  ),
            ),
            const SizedBox(height: 10),
            Text(
              'Tap the ⭐ on any character\nto save them here.',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: Colors.grey.withOpacity(0.7),
                  ),
            ),
          ],
        ),
      ),
    );
  }
}
