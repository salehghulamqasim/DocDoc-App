import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/routing/app_router.dart';
import 'package:flutter_application_1/doc_app.dart';
import 'package:device_preview/device_preview.dart';
import 'package:flutter/foundation.dart'; // for kReleaseMode

// void main() {
//   runApp(
//     DevicePreview(
//       enabled: !kReleaseMode, // Enable only in debug mode
//       builder: (context) => DocApp(appRouter: AppRouter()),
//     ),
//   );
// }

void main() {
  runApp(
    DocApp(appRouter: AppRouter()),
  );
}
