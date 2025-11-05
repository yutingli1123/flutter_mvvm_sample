import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'views/pages/counter_page.dart';
import 'viewmodels/counter_viewmodel.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Use Provider to provide ViewModel
    return ChangeNotifierProvider(
      create: (context) => CounterViewModel(),
      child: MaterialApp(
        title: 'MVVM Flutter App',
        theme: ThemeData(
          primarySwatch: Colors.blue,
          useMaterial3: true,
        ),
        home: const CounterPage(),
      ),
    );
  }
}
