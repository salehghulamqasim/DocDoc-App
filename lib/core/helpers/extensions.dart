//what are extensions?

// Extensions = add new tricks to existing Dart types (like String, int, etc.)
// so you can call myString.isValidEmail instead of writing a helper function.
//___________________________________________________________________________
// Helpers = small reusable functions (often static) that do common jobs like
// format dates or check internet; extensions are just one kind of helper.

import 'package:flutter/material.dart';

extension NavigationExtension on BuildContext {
  /// Push a new route onto the stack
  Future<T?> pushNamed<T extends Object?>(
    String routeName, {
    Object? arguments,
  }) {
    return Navigator.of(this).pushNamed<T>(routeName, arguments: arguments);
  }

  /// Replace current route with a new one
  Future<T?> pushReplacementNamed<T extends Object?, TO extends Object?>(
    String routeName, {
    TO? result,
    Object? arguments,
  }) {
    return Navigator.of(this).pushReplacementNamed<T, TO>(
      routeName,
      arguments: arguments,
      result: result,
    );
  }

  /// Push a new route and remove routes until predicate is satisfied
  Future<T?> pushNamedAndRemoveUntil<T extends Object?>(
    String routeName, {
    Object? arguments,
    required RoutePredicate predicate,
  }) {
    return Navigator.of(
      this,
    ).pushNamedAndRemoveUntil<T>(routeName, predicate, arguments: arguments);
  }

  /// Pop current route
  void pop<T extends Object?>([T? result]) {
    Navigator.of(this).pop(result);
  }

  /// Check if can pop
  bool canPop() => Navigator.of(this).canPop();
}


// import 'package:flutter/material.dart';

// extension Navigation on BuildContext{
//   void Function() pushNamed(String routeName, {Object? arguments}) {
//     return () => Navigator.of(this).pushNamed(routeName, arguments: arguments);
//   }

//   void Function() pushReplacementNamed(String routeName, {Object? arguments}) {
//     return () => Navigator.of(this).pushReplacementNamed(routeName, arguments: arguments);
//   }

//   void Function() pushNamedAndRemoveUntil(String routeName, {Object? arguments}) {
//     return () => Navigator.of(this).pushNamedAndRemoveUntil(
//       routeName,
//       (route) => false,
//       arguments: arguments,
//     );
//   }

//   void pop() {
//     Navigator.of(this).pop();
//   }
// }