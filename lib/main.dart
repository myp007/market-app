import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:nexus_market_app/app.dart';

void main() {
  runApp(
    const ProviderScope(
      child: NexusMarketApp(),
    ),
  );
}
