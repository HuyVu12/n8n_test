import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:n8n_test/send_image_n8n/send_image_model.dart';

class SendImageVm extends ChangeNotifier {
  var model = SendImageModel();
  PlatformFile? selectedFile = null;
  void selectFile() async {
    await model.funcSelectSingleFile();
    selectedFile = model.selectedFiles.isNotEmpty
        ? model.selectedFiles[0]
        : null;
    notifyListeners();
  }
}
