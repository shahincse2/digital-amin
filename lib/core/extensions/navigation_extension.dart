import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';

extension NavigationExtension on BuildContext {
  /// Go to a route (replace current route)
  void goTo(
      String location, {
        Object? extra,
      }) {
    go(location, extra: extra);
  }

  /// Push a new route
  void pushTo(
      String location, {
        Object? extra,
      }) {
    push(location, extra: extra);
  }

  /// Go by route name
  void goNamedTo(
      String name, {
        Map<String, String> pathParameters = const {},
        Map<String, dynamic> queryParameters = const {},
        Object? extra,
      }) {
    goNamed(
      name,
      pathParameters: pathParameters,
      queryParameters: queryParameters,
      extra: extra,
    );
  }

  /// Push by route name
  void pushNamedTo(
      String name, {
        Map<String, String> pathParameters = const {},
        Map<String, dynamic> queryParameters = const {},
        Object? extra,
      }) {
    pushNamed(
      name,
      pathParameters: pathParameters,
      queryParameters: queryParameters,
      extra: extra,
    );
  }

  /// Pop current route
  void popRoute<T extends Object?>([T? result]) {
    pop(result);
  }

  /// Can pop?
  bool get canPopRoute => canPop();
}