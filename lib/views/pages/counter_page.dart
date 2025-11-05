import 'package:flutter/material.dart';
import '../widgets/counter_display_view.dart';
import '../widgets/counter_controls_view.dart';

/// Page Layer - Counter Page
/// Composed of multiple View components
class CounterPage extends StatelessWidget {
  const CounterPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('MVVM Counter Example'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              const SizedBox(height: 20),
              
              // View Component 1: Counter Display View
              const CounterDisplayView(),
              
              const SizedBox(height: 40),

              // View Component 2: Counter Controls View
              const CounterControlsView(),
              
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
