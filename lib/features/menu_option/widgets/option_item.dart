import 'package:flutter/material.dart';

class OptionItem extends StatelessWidget {
  String tooltip;
  Icon icon;
  String text;
  void Function()? onPressed;
  OptionItem({
    super.key,
    required this.tooltip,
    required this.icon,
    required this.text,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Container(
      alignment: Alignment(0, 0),
      decoration: BoxDecoration(
        border: BoxBorder.all(color: colorScheme.onSurface, width: 1),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        spacing: 15,
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          IconButton.outlined(
            iconSize: 50,
            padding: EdgeInsets.all(20),
            onPressed: onPressed,
            icon: icon,
            tooltip: tooltip,
          ),
          Text(text),
          SizedBox(),
        ],
      ),
    );
  }
}
