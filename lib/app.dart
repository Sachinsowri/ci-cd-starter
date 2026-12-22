import 'package:flutter/material.dart';

import 'app_config.dart';

class StarterApp extends StatelessWidget {
  const StarterApp({super.key, required this.config});

  final AppConfig config;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: config.title,
      debugShowCheckedModeBanner: config.showDebugBanner,
      home: Scaffold(
        appBar: AppBar(title: Text(config.title)),
        body: Center(child: Text('Flavor: ${config.flavor.name}')),
      ),
    );
  }
}
