import 'package:flutter/material.dart';

class GuideDetailScreen extends StatelessWidget {
  final String guideId;

  const GuideDetailScreen({super.key, required this.guideId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Guide Details')),
      body: Center(child: Text('Guide Detail Screen - ID: $guideId')),
    );
  }
}
