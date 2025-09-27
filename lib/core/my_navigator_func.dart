import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class MyNavigatorFunc {
  static void test<T extends ChangeNotifier>({
    required BuildContext context,
    required view,
    T? viewModel,
  }) {
    log('$T');
    if (viewModel != null) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) =>
              ChangeNotifierProvider<T>.value(value: viewModel, child: view),
        ),
      );
    } else {
      Navigator.push(context, MaterialPageRoute(builder: (context) => view));
    }
  }
}
