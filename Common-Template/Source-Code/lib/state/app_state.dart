import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AppState extends ChangeNotifier {
  AppState._(this._preferences, this._favoriteIds);

  static const _favoritesKey = 'first_aid.favorite_ids';

  final SharedPreferences _preferences;
  Set<String> _favoriteIds;

  Set<String> get favoriteIds => Set.unmodifiable(_favoriteIds);

  bool isFavorite(String guideId) => _favoriteIds.contains(guideId);

  static Future<AppState> load() async {
    final preferences = await SharedPreferences.getInstance();
    return AppState._(
      preferences,
      (preferences.getStringList(_favoritesKey) ?? const <String>[]).toSet(),
    );
  }

  Future<void> toggleFavorite(String guideId) async {
    final updated = Set<String>.of(_favoriteIds);
    if (!updated.add(guideId)) {
      updated.remove(guideId);
    }

    final saved = await _preferences.setStringList(
      _favoritesKey,
      updated.toList()..sort(),
    );
    if (!saved) {
      throw StateError('Could not save your favourite. Please try again.');
    }

    _favoriteIds = updated;
    notifyListeners();
  }
}
