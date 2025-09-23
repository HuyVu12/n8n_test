import 'package:flutter/material.dart';

class SendImageView extends StatefulWidget {
  const SendImageView({super.key});

  @override
  State<SendImageView> createState() => _SendImageViewState();
}

class _SendImageViewState extends State<SendImageView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Send file to n8n"), centerTitle: true),
    );
  }
}
