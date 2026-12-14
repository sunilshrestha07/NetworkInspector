import 'package:flutter/widgets.dart';

/// Tracks which screen is on top, so each captured request can be listed
/// under the screen that made it.
///
/// ```dart
/// MaterialApp(navigatorObservers: [NetworkInspectorNavigatorObserver()]);
/// ```
///
/// The screen name is the route's `settings.name`, so routes pushed without
/// one are reported as unknown. Dialogs and bottom sheets are ignored: their
/// requests belong to the screen underneath. A nested navigator needs its
/// own observer instance.
class NetworkInspectorNavigatorObserver extends NavigatorObserver {
  /// Route name of the inspector's own screens, which are never tracked.
  static const String inspectorRouteName = '_network_inspector';

  /// Shared by all instances; the last entry is the screen on top.
  static final List<Route<dynamic>> _routes = [];

  /// Name of the screen currently on top, or `null` if it isn't known.
  static String? get currentScreen =>
      _routes.isEmpty ? null : _routes.last.settings.name;

  @visibleForTesting
  static void resetForTesting() => _routes.clear();

  static bool _isScreen(Route<dynamic>? route) =>
      route is PageRoute && route.settings.name != inspectorRouteName;

  @override
  void didPush(Route<dynamic> route, Route<dynamic>? previousRoute) {
    if (_isScreen(route)) _routes.add(route);
  }

  @override
  void didPop(Route<dynamic> route, Route<dynamic>? previousRoute) {
    _routes.remove(route);
  }

  @override
  void didRemove(Route<dynamic> route, Route<dynamic>? previousRoute) {
    _routes.remove(route);
  }

  @override
  void didReplace({Route<dynamic>? newRoute, Route<dynamic>? oldRoute}) {
    final index = oldRoute == null ? -1 : _routes.indexOf(oldRoute);
    if (index >= 0) _routes.removeAt(index);
    if (_isScreen(newRoute)) {
      _routes.insert(index >= 0 ? index : _routes.length, newRoute!);
    }
  }
}
