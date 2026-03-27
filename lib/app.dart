import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'core/theme/app_theme.dart';
import 'features/characters/presentation/bloc/character_list/character_list_bloc.dart';
import 'features/characters/presentation/bloc/character_list/character_list_event.dart';
import 'features/characters/presentation/bloc/favorites/favorites_bloc.dart';
import 'features/characters/presentation/bloc/favorites/favorites_event.dart';
import 'features/characters/presentation/pages/characters_page.dart';
import 'features/characters/presentation/pages/favorites_page.dart';
import 'injection_container.dart';

class RickAndMortyApp extends StatefulWidget {
  const RickAndMortyApp({super.key});

  @override
  State<RickAndMortyApp> createState() => _RickAndMortyAppState();
}

class _RickAndMortyAppState extends State<RickAndMortyApp> {
  ThemeMode _themeMode = ThemeMode.dark;

  void _toggleTheme() {
    setState(() {
      _themeMode =
          _themeMode == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<CharacterListBloc>(
          create: (_) =>
              sl<CharacterListBloc>()..add(const FetchCharactersEvent()),
        ),
        BlocProvider<FavoritesBloc>(
          create: (_) =>
              sl<FavoritesBloc>()..add(const LoadFavoritesEvent()),
        ),
      ],
      child: MaterialApp(
        title: 'Rick & Morty',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light,
        darkTheme: AppTheme.dark,
        themeMode: _themeMode,
        home: MainScaffold(
          onToggleTheme: _toggleTheme,
          themeMode: _themeMode,
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// MainScaffold — hosts BottomNavigationBar + IndexedStack
// ---------------------------------------------------------------------------
class MainScaffold extends StatefulWidget {
  final VoidCallback onToggleTheme;
  final ThemeMode themeMode;

  const MainScaffold({
    super.key,
    required this.onToggleTheme,
    required this.themeMode,
  });

  @override
  State<MainScaffold> createState() => _MainScaffoldState();
}

class _MainScaffoldState extends State<MainScaffold> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    final pages = [
      CharactersPage(
        onToggleTheme: widget.onToggleTheme,
        themeMode: widget.themeMode,
      ),
      const FavoritesPage(),
    ];

    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: pages,
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.people_outline),
            activeIcon: Icon(Icons.people),
            label: 'Characters',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.star_outline),
            activeIcon: Icon(Icons.star),
            label: 'Favorites',
          ),
        ],
      ),
    );
  }
}
