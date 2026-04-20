// lib/main.dart
// Full implementation added in Task 11.
// Stub: compiles cleanly so other tasks can add imports without conflicts.
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

void main() {
  runApp(const ProviderScope(child: _DalilPlaceholder()));
}

class _DalilPlaceholder extends StatelessWidget {
  const _DalilPlaceholder();

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: Scaffold(body: Center(child: Text('DALIL'))),
    );
  }
}
