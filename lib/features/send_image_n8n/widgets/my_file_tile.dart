import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';

class MyFileTile extends StatelessWidget {
  PlatformFile? file;
  void Function()? onSelectRemove;
  MyFileTile({super.key, required this.file, required this.onSelectRemove});

  @override
  Widget build(BuildContext context) {
    return file == null
        ? ListTile(title: Text("Bạn chưa chọn file nào."))
        : ListTile(
            title: Text(file!.name),
            leading: Icon(Icons.file_present_rounded, size: 30),
            subtitle: Text('Path: ${file!.path}\nSize: ${file!.size} bytes'),
            trailing: IconButton(
              onPressed: onSelectRemove,
              icon: Icon(Icons.delete, size: 30),
            ),
          );
  }
}
