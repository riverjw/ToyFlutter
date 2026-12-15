import 'package:flutter/material.dart';
import 'package:toy_flutter/test_prc/home_screen.dart';

// An introduction to widget testing
// https://docs.flutter.dev/cookbook/testing/widget/introduction

class WidgetTestApp extends StatelessWidget {
  const WidgetTestApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: HomeScreen(
        title: "title",
        message: "message",
      ),
    );
  }
}
