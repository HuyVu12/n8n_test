import 'dart:developer';
import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class SendImageVm extends ChangeNotifier {
  FilePickerResult? result;
  List<PlatformFile> select_files = [];

  void selectFile() async {
    result = await FilePicker.platform.pickFiles(allowMultiple: true);
    if (result != null) {
      List<PlatformFile> files = result!.files;
      for (PlatformFile file in files) {
        if (select_files.contains(file) == false) {
          select_files.add(file);
        }

        var url = Uri.https(
          '20ff58edea411b3241cba87e3f06d0b9.serveo.net',
          'webhook-test/ee6588ad-ca04-49c6-be66-a6ca822e34fc',
        );
        var response = await http.post(
          url,
          body: {'file_name': file.name, 'file_bytes': file.bytes.toString()},
        );
        log('$response');
        // var request = http.MultipartRequest('POST', url);
        // if (file.bytes != null) {
        //   request.files.add(
        //     http.MultipartFile.fromBytes(
        //       'file',
        //       file.bytes!,
        //       filename: file.name,
        //     ),
        //   );
        // }

        // var response = await request.send();
        // var responseBody = await response.stream.bytesToString();

        // log('Status: ${response.statusCode}');
        // log('Body: $responseBody');
      }
    }
  }
}
