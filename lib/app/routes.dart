import 'package:flutter/material.dart';
import '../screens/home_screen.dart';
import '../screens/archive_screen.dart';
import '../screens/favourites_screen.dart';

class Routes {
  static const home = '/';
  static const archive = '/archive';
  static const favourites = '/favourites';

  static Map<String, WidgetBuilder> get map => {
        home: (_) => const HomeScreen(),
        archive: (_) => const ArchiveScreen(),
        favourites: (_) => const FavouritesScreen(),
      };
}
