import 'package:flutter/foundation.dart';
import '../models/counter_model.dart';

/// ViewModel Layer - Business Logic
class CounterViewModel extends ChangeNotifier {
  final CounterModel _model = CounterModel();

  int get count => _model.count;

  /// Increment counter
  void increment() {
    _model.increment();
    notifyListeners(); // Notify view to update
  }

  /// Decrement counter
  void decrement() {
    _model.decrement();
    notifyListeners(); // Notify view to update
  }

  /// Reset counter
  void reset() {
    _model.reset();
    notifyListeners(); // Notify view to update
  }

  /// Set specific value
  void setValue(int value) {
    _model.count = value;
    notifyListeners();
  }
}
