// Automatic FlutterFlow imports
import '/backend/backend.dart';
import '/backend/schema/structs/index.dart';
import '/backend/schema/enums/enums.dart';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom widgets
import '/custom_code/actions/index.dart'; // Imports custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart';
// Begin custom widget code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'dart:typed_data';
import 'package:http/http.dart' as http;
import 'package:pro_image_editor/pro_image_editor.dart';

class ImageEditor extends StatefulWidget {
  const ImageEditor({
    super.key,
    this.width,
    this.height,
    required this.imagePath, // <-- String image path (Firebase URL)
    required this.onSave,
  });

  final double? width;
  final double? height;
  final String imagePath; // <-- New: image path instead of FFUploadedFile
  final Future Function(FFUploadedFile newImage) onSave;

  @override
  State<ImageEditor> createState() => _ImageEditorState();
}

class _ImageEditorState extends State<ImageEditor> {
  late Future<Uint8List> imageBytesFuture;

  @override
  void initState() {
    super.initState();
    imageBytesFuture = _loadImageBytes();
  }

  Future<Uint8List> _loadImageBytes() async {
    try {
      final response = await http.get(Uri.parse(widget.imagePath));
      if (response.statusCode == 200) {
        return response.bodyBytes;
      } else {
        throw Exception('Failed to load image');
      }
    } catch (e) {
      print('Image load error: $e');
      rethrow;
    }
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<Uint8List>(
      future: imageBytesFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState != ConnectionState.done) {
          return const Center(child: CircularProgressIndicator());
        }

        if (snapshot.hasError || !snapshot.hasData) {
          return const Center(child: Text('Failed to load image'));
        }

        return ProImageEditor.memory(
          snapshot.data!,
          callbacks: ProImageEditorCallbacks(
            onImageEditingComplete: (Uint8List editedBytes) async {
              final editedFile = FFUploadedFile(
                name: 'edited_image.jpg',
                bytes: editedBytes,
              );
              await widget.onSave(editedFile);
              Navigator.pop(context);
            },
          ),
        );
      },
    );
  }
}

// Set your widget name, define your parameter, and then add the
// boilerplate code using the green button on the right!
