import 'package:flutter/material.dart';
import 'package:flutter_haptic_patterns/flutter_haptic_patterns.dart';

void main() => runApp(const HapticDemoApp());

class HapticDemoApp extends StatelessWidget {
  const HapticDemoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Haptic Patterns Demo',
      theme: ThemeData.dark(useMaterial3: true),
      home: const HapticDemoScreen(),
    );
  }
}

class HapticDemoScreen extends StatelessWidget {
  const HapticDemoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Haptic Patterns')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _PatternTile(
            label: 'Success',
            description: 'medium → heavy (crescendo)',
            onTap: HapticPatterns.success,
          ),
          _PatternTile(
            label: 'Celebration',
            description: 'medium → heavy → medium (triumph)',
            onTap: HapticPatterns.celebration,
          ),
          _PatternTile(
            label: 'Error',
            description: 'heavy → heavy → medium (deflation)',
            onTap: HapticPatterns.error,
          ),
          _PatternTile(
            label: 'Warning',
            description: 'heavy → heavy (double tap)',
            onTap: HapticPatterns.warning,
          ),
          _PatternTile(
            label: 'Transition',
            description: 'single medium impact',
            onTap: HapticPatterns.transition,
          ),
          _PatternTile(
            label: 'Confirm',
            description: 'single light impact',
            onTap: HapticPatterns.confirm,
          ),
          _PatternTile(
            label: 'Selection',
            description: 'selection click',
            onTap: HapticPatterns.selection,
          ),
          _PatternTile(
            label: 'Refresh',
            description: 'single medium impact',
            onTap: HapticPatterns.refresh,
          ),
        ],
      ),
    );
  }
}

class _PatternTile extends StatelessWidget {
  final String label;
  final String description;
  final Future<void> Function() onTap;

  const _PatternTile({
    required this.label,
    required this.description,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        title: Text(label),
        subtitle: Text(description),
        trailing: const Icon(Icons.vibration),
        onTap: onTap,
      ),
    );
  }
}
