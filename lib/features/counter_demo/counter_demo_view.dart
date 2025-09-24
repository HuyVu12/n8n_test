import 'package:flutter/material.dart';
import 'package:n8n_test/features/counter_demo/counter_demo_vm.dart';
import 'package:provider/provider.dart';

class CounterDemoView extends StatelessWidget {
  const CounterDemoView({super.key});

  @override
  Widget build(BuildContext context) {
    final viewmodel = context.watch<CounterDemoVm>();
    return Scaffold(
      appBar: AppBar(title: Text("Counter Demo"), centerTitle: true),
      floatingActionButton: FloatingActionButton.large(
        onPressed: viewmodel.increment,
        child: Icon(Icons.add),
      ),
      body: Center(
        child: Text('${viewmodel.counter}', style: TextStyle(fontSize: 30)),
      ),
    );
  }
}
