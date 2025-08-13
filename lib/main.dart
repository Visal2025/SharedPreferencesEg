import 'package:flutter/material.dart';
import 'package:sharedpreferences_eg/storing_int.dart';
import 'package:sharedpreferences_eg/string_storing.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: StringStoring(),
      debugShowCheckedModeBanner: false,
    );
  }
}