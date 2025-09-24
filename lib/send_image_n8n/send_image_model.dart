import 'dart:developer';

import 'package:file_picker/file_picker.dart';
import 'package:http/http.dart' as http;

class SendImageModel {
  FilePickerResult? result;
  List<PlatformFile> selectedFiles = [];

  Future<void> funcSendFileToN8N() async {
    var url = Uri.https(
      'pearlie-unmaledictive-cordie.ngrok-free.app',
      'webhook-test/ee6588ad-ca04-49c6-be66-a6ca822e34fc',
    );
    var request = http.MultipartRequest('POST', url);

    List<PlatformFile> files = result!.files;
    for (PlatformFile file in files) {
      if (file.bytes != null) {
        request.files.add(
          http.MultipartFile.fromBytes(
            'file',
            file.bytes!,
            filename: file.name,
          ),
        );
      }
    }

    var response = await request.send();
    var responseBody = await response.stream.bytesToString();

    log('Status: ${response.statusCode}');
    log('Body: $responseBody');
  }

  Future<void> funcSelectSingleFile() async {
    result = await FilePicker.platform.pickFiles(
      // allowMultiple: true,
      withData: true,
    );
    if (result != null) {
      selectedFiles = result!.files;
    }
  }
}
