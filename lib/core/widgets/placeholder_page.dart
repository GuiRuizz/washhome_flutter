import 'package:flutter/material.dart';
import 'wh_app_bar.dart';

/// Temporary route body used while features are being implemented.
class PlaceholderPage extends StatelessWidget {
  const PlaceholderPage({super.key, required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: WHAppBar(title: title),
      body: Center(child: Text(title, style: Theme.of(context).textTheme.titleLarge)),
    );
  }
}
