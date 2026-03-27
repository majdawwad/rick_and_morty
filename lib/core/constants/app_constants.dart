/// Central place for all app-wide constants.
/// Never hard-code strings or magic numbers elsewhere — reference this class.
class AppConstants {
  AppConstants._();

  // ─── API ──────────────────────────────────────────────────────────────────
  static const String baseUrl = 'https://rickandmortyapi.com/api';
  static const String characterEndpoint = '/character';
  static const int pageSize = 20;
  static const int requestTimeoutSeconds = 15;

  // ─── Database ─────────────────────────────────────────────────────────────
  static const String databaseName = 'rick_and_morty.db';
  static const int databaseVersion = 1;

  // ─── Table names ──────────────────────────────────────────────────────────
  static const String cachedCharactersTable = 'cached_characters';
  static const String favoriteCharactersTable = 'favorite_characters';
}
