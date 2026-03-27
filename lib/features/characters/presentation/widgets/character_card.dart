import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/character_entity.dart';
import '../bloc/character_list/character_list_bloc.dart';
import '../bloc/character_list/character_list_event.dart';
import '../bloc/favorites/favorites_bloc.dart';
import '../bloc/favorites/favorites_event.dart';
import 'favorite_button.dart';
import 'status_badge.dart';

/// Reusable character card used on both the Characters and Favorites pages.
///
/// [showRemoveButton] — when true (favorites page) the star fires
/// [RemoveFavoriteEvent]; when false (characters page) it fires
/// [ToggleCharacterFavoriteEvent].
class CharacterCard extends StatelessWidget {
  final CharacterEntity character;
  final bool showRemoveButton;

  const CharacterCard({
    super.key,
    required this.character,
    this.showRemoveButton = false,
  });

  void _onFavoriteTap(BuildContext context) {
    if (showRemoveButton) {
      // Favorites page → remove
      context
          .read<FavoritesBloc>()
          .add(RemoveFavoriteEvent(character));
    } else {
      // Characters page → toggle + sync favorites tab
      context
          .read<CharacterListBloc>()
          .add(ToggleCharacterFavoriteEvent(character));
      context
          .read<FavoritesBloc>()
          .add(const LoadFavoritesEvent());
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: () {},
        child: SizedBox(
          height: 120,
          child: Row(
            children: [
              // ── Character image ─────────────────────────────────────────
              ClipRRect(
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(16),
                  bottomLeft: Radius.circular(16),
                ),
                child: CachedNetworkImage(
                  imageUrl: character.image,
                  width: 120,
                  height: 120,
                  fit: BoxFit.cover,
                  placeholder: (_, __) => Container(
                    width: 120,
                    height: 120,
                    color: Colors.grey.withOpacity(0.15),
                    child: const Center(
                      child: CircularProgressIndicator(strokeWidth: 2),
                    ),
                  ),
                  errorWidget: (_, __, ___) => Container(
                    width: 120,
                    height: 120,
                    color: Colors.grey.withOpacity(0.15),
                    child: const Icon(Icons.broken_image, size: 36),
                  ),
                ),
              ),

              // ── Character info ──────────────────────────────────────────
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(12, 10, 4, 10),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        character.name,
                        style:
                            Theme.of(context).textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.bold,
                                ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 5),
                      StatusBadge(status: character.status),
                      const SizedBox(height: 6),
                      _InfoRow(
                        icon: Icons.science_outlined,
                        label: character.species,
                      ),
                      const SizedBox(height: 3),
                      _InfoRow(
                        icon: Icons.location_on_outlined,
                        label: character.locationName,
                      ),
                    ],
                  ),
                ),
              ),

              // ── Favorite button ─────────────────────────────────────────
              FavoriteButton(
                isFavorite: character.isFavorite,
                onTap: () => _onFavoriteTap(context),
              ),
            ],
          ),
        ),
      ),
    )
        // Smooth fade + subtle slide-in on first render
        .animate()
        .fadeIn(duration: 280.ms, curve: Curves.easeOut)
        .slideX(begin: 0.04, end: 0, duration: 280.ms, curve: Curves.easeOut);
  }
}

// ─── Small helper row used for species / location ─────────────────────────────

class _InfoRow extends StatelessWidget {
  final IconData icon;
  final String label;

  const _InfoRow({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 13, color: Colors.grey),
        const SizedBox(width: 4),
        Expanded(
          child: Text(
            label,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: Colors.grey,
                ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }
}
