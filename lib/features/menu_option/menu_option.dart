import 'package:flutter/material.dart';
import 'package:n8n_test/features/counter_demo/counter_demo_view.dart';
import 'package:n8n_test/features/counter_demo/counter_demo_vm.dart';
import 'package:n8n_test/features/menu_option/widgets/option_item.dart';
import 'package:n8n_test/features/send_image_n8n/send_image_view.dart';
import 'package:n8n_test/features/send_image_n8n/send_image_vm.dart';
import 'package:n8n_test/features/settings_option/settings_options_view.dart';
import 'package:provider/provider.dart';

class MenuOption extends StatelessWidget {
  const MenuOption({super.key});

  @override
  Widget build(BuildContext context) {
    var optionItems = [
      OptionItem(
        icon: Icon(Icons.settings),
        text: "Settings",
        tooltip: "Try this",
        onPressed: () => Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ChangeNotifierProvider(
              create: (context) => CounterDemoVm(),
              child: SettingsOptionsView(),
            ),
          ),
        ),
      ),
      OptionItem(
        icon: Icon(Icons.plus_one),
        text: "Counter demo",
        tooltip: "Try this",
        onPressed: () => Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ChangeNotifierProvider(
              create: (context) => CounterDemoVm(),
              child: CounterDemoView(),
            ),
          ),
        ),
      ),
      OptionItem(
        icon: Icon(Icons.file_open_sharp),
        text: "Send files to n8n",
        tooltip: "Try this",
        onPressed: () => Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ChangeNotifierProvider(
              create: (context) => SendImageVm(),
              child: SendImageView(),
            ),
          ),
        ),
      ),
    ];
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10),
        child: CustomScrollView(
          slivers: [
            SliverAppBar(
              centerTitle: true,
              title: Text("Select Task"),
              floating: true,
            ),
            SliverGrid(
              delegate: SliverChildBuilderDelegate(
                childCount: optionItems.length,
                (context, index) {
                  return optionItems[index];
                },
              ),
              gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
                maxCrossAxisExtent: 200,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
