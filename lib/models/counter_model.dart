/// Model Layer - Data Model
class CounterModel {
  int count;

  CounterModel({this.count = 0});

  void increment() {
    count++;
  }

  void decrement() {
    count--;
  }

  void reset() {
    count = 0;
  }
}
