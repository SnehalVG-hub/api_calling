import 'package:flutter/material.dart';

import 'services/auth_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // TEMPORARY TEST: remove after checking the console
  try {
    final result = await AuthService().login('emilys', 'emilyspass');
    debugPrint('LOGIN OK: ${result.username}, ${result.email}');
  } catch (e) {
    debugPrint('LOGIN FAILED: $e');
  }

  runApp(
    const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(body: Center(child: Text('Check the console'))),
    ),
  );
}
