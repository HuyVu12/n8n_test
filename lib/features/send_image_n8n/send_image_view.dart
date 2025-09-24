import 'package:flutter/material.dart';
import 'package:n8n_test/features/send_image_n8n/send_image_vm.dart';
import 'package:n8n_test/features/send_image_n8n/widgets/my_file_tile.dart';
import 'package:provider/provider.dart';

class SendImageView extends StatefulWidget {
  const SendImageView({super.key});

  @override
  State<SendImageView> createState() => _SendImageViewState();
}

class _SendImageViewState extends State<SendImageView> {
  @override
  Widget build(BuildContext context) {
    final vm = Provider.of<SendImageVm>(context);
    return Scaffold(
      appBar: AppBar(title: Text("Send file to n8n"), centerTitle: true),
      floatingActionButton: FloatingActionButton.large(
        onPressed: () {
          vm.selectFile();
        },
        child: Icon(Icons.file_upload_outlined),
      ),
      body: Column(
        children: [
          MyFileTile(file: vm.selectedFile, onSelectRemove: vm.onSelectRemove),
          FilledButton(onPressed: () {}, child: Text("Upload")),
          Divider(indent: 50, endIndent: 50, height: 40),
        ],
      ),
    );
  }
}
