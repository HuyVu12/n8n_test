import 'package:flutter/material.dart';
import 'package:n8n_test/features/counter_demo/counter_demo_model.dart';

class CounterDemoVm extends ChangeNotifier {
  final CounterDemoModel _counter = CounterDemoModel();
  int get counter => _counter.value;
  void increment() {
    _counter.increment();
    notifyListeners();
  }
}
