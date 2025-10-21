// Automatic FlutterFlow imports
import '/backend/backend.dart';
import '/backend/schema/structs/index.dart';
import '/backend/schema/enums/enums.dart';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart';
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'dart:io' show File;
import 'dart:typed_data';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:image_picker/image_picker.dart';
import 'package:firebase_storage/firebase_storage.dart';

Future<List<String>> uploadUnauthenticatedImages() async {
  try {
    final ImagePicker picker = ImagePicker();
    final List<XFile>? selectedImages = await picker.pickMultiImage();

    if (selectedImages == null || selectedImages.isEmpty) {
      return [];
    }

    List<String> uploadedFiles = [];
    FirebaseStorage storage = FirebaseStorage.instance;

    for (XFile image in selectedImages) {
      try {
        String fileName =
            '${DateTime.now().millisecondsSinceEpoch}_${image.name}';
        Reference storageRef = storage.ref().child('public_uploads/$fileName');
        UploadTask uploadTask;

        if (kIsWeb) {
          // On web: use putData with bytes
          Uint8List bytes = await image.readAsBytes();
          uploadTask = storageRef.putData(bytes);
        } else {
          // On mobile: use putFile
          File file = File(image.path);
          uploadTask = storageRef.putFile(file);
        }

        TaskSnapshot snapshot = await uploadTask;
        String downloadUrl = await snapshot.ref.getDownloadURL();

        uploadedFiles.add(downloadUrl);
      } catch (e) {
        print('Error uploading image ${image.name}: $e');
        continue;
      }
    }

    return uploadedFiles;
  } catch (e) {
    print('Error selecting images: $e');
    return [];
  }
}
