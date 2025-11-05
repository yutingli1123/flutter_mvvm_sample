import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../viewmodels/counter_viewmodel.dart';

/// View组件 - 计数器显示部分
class CounterDisplayView extends StatelessWidget {
  const CounterDisplayView({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<CounterViewModel>(
      builder: (context, viewModel, child) {
        return Column(
          children: [
            Text(
              '${viewModel.count}',
              style: Theme.of(context).textTheme.displayLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: Colors.blue,
                  ),
            ),
          ],
        );
      },
    );
  }
}
