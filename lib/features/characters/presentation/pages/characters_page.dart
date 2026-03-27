import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/character_list/character_list_bloc.dart';
import '../bloc/character_list/character_list_event.dart';
import '../bloc/character_list/character_list_state.dart';
import '../widgets/character_card.dart';

class CharactersPage extends StatefulWidget {
  final VoidCallback onToggleTheme;
  final ThemeMode themeMode;

  const CharactersPage({
    super.key,
    required this.onToggleTheme,
    required this.themeMode,
  });

  @override
  State<CharactersPage> createState() => _CharactersPageState();
}

class _CharactersPageState extends State<CharactersPage> {
  final _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController
      ..removeListener(_onScroll)
      ..dispose();
    super.dispose();
  }

  /// Fire [FetchMoreCharactersEvent] when we are 90% down the list.
  void _onScroll() {
    if (!_scrollController.hasClients) return;
    final maxScroll = _scrollController.position.maxScrollExtent;
    final currentScroll = _scrollController.offset;
    if (currentScroll >= maxScroll * 0.90) {
      context
          .read<CharacterListBloc>()
          .add(const FetchMoreCharactersEvent());
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('🛸 Rick & Morty'),
        actions: [
          // Theme toggle button
          IconButton(
            icon: Icon(
              widget.themeMode == ThemeMode.dark
                  ? Icons.light_mode_outlined
                  : Icons.dark_mode_outlined,
            ),
            tooltip: widget.themeMode == ThemeMode.dark
                ? 'Switch to light theme'
                : 'Switch to dark theme',
            onPressed: widget.onToggleTheme,
          ),
        ],
      ),
      body: BlocBuilder<CharacterListBloc, CharacterListState>(
        builder: (context, state) {
          // ── Initial full-screen loader ─────────────────────────────────
          if (state is CharacterListLoading || state is CharacterListInitial) {
            return const Center(child: CircularProgressIndicator());
          }

          // ── Error with retry ───────────────────────────────────────────
          if (state is CharacterListError) {
            return _ErrorView(
              message: state.message,
              onRetry: () => context
                  .read<CharacterListBloc>()
                  .add(const FetchCharactersEvent()),
            );
          }

          // ── Loaded ────────────────────────────────────────────────────
          if (state is CharacterListLoaded) {
            final characters = state.characters;

            return RefreshIndicator(
              onRefresh: () async {
                context
                    .read<CharacterListBloc>()
                    .add(const FetchCharactersEvent());
              },
              child: ListView.builder(
                controller: _scrollController,
                physics: const AlwaysScrollableScrollPhysics(),
                // +1 for the bottom loading indicator row
                itemCount:
                    characters.length + (state.isLoadingMore ? 1 : 0),
                itemBuilder: (context, index) {
                  if (index >= characters.length) {
                    // Bottom pagination spinner
                    return const Padding(
                      padding: EdgeInsets.symmetric(vertical: 20),
                      child: Center(child: CircularProgressIndicator()),
                    );
                  }
                  return CharacterCard(
                    key: ValueKey(characters[index].id),
                    character: characters[index],
                  );
                },
              ),
            );
          }

          return const SizedBox.shrink();
        },
      ),
    );
  }
}

// ─── Error view widget ────────────────────────────────────────────────────────

class _ErrorView extends StatelessWidget {
  final String message;
  final VoidCallback onRetry;

  const _ErrorView({required this.message, required this.onRetry});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.wifi_off_rounded, size: 72, color: Colors.grey),
            const SizedBox(height: 20),
            Text(
              'Something went wrong',
              style: Theme.of(context)
                  .textTheme
                  .titleLarge
                  ?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              message,
              textAlign: TextAlign.center,
              style: Theme.of(context)
                  .textTheme
                  .bodyMedium
                  ?.copyWith(color: Colors.grey),
            ),
            const SizedBox(height: 28),
            FilledButton.icon(
              onPressed: onRetry,
              icon: const Icon(Icons.refresh),
              label: const Text('Retry'),
            ),
          ],
        ),
      ),
    );
  }
}
