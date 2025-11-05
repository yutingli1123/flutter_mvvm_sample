import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../viewmodels/counter_viewmodel.dart';

/// View Component - Counter Control Buttons
class CounterControlsView extends StatelessWidget {
  const CounterControlsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        // Decrement button
        FloatingActionButton(
          onPressed: () {
            context.read<CounterViewModel>().decrement();
          },
          heroTag: 'decrement',
          child: const Icon(Icons.remove),
        ),
        const SizedBox(width: 20),
        // Reset button
        FloatingActionButton(
          onPressed: () {
            context.read<CounterViewModel>().reset();
          },
          heroTag: 'reset',
          backgroundColor: Colors.grey,
          child: const Icon(Icons.refresh),
        ),
        const SizedBox(width: 20),
        // Increment button
        FloatingActionButton(
          onPressed: () {
            context.read<CounterViewModel>().increment();
          },
          heroTag: 'increment',
          child: const Icon(Icons.add),
        ),
      ],
    );
  }
}
