import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'media_select_widget.dart' show MediaSelectWidget;
import 'package:flutter/material.dart';

class MediaSelectModel extends FlutterFlowModel<MediaSelectWidget> {
  ///  Local state fields for this page.

  String? currentPhoto;

  bool createHive = true;

  List<String> selectedPhotos = [];
  void addToSelectedPhotos(String item) => selectedPhotos.add(item);
  void removeFromSelectedPhotos(String item) => selectedPhotos.remove(item);
  void removeAtIndexFromSelectedPhotos(int index) =>
      selectedPhotos.removeAt(index);
  void insertAtIndexInSelectedPhotos(int index, String item) =>
      selectedPhotos.insert(index, item);
  void updateSelectedPhotosAtIndex(int index, Function(String) updateFn) =>
      selectedPhotos[index] = updateFn(selectedPhotos[index]);

  FFUploadedFile? currentImageBytes;

  List<FFUploadedFile> imageBytes = [];
  void addToImageBytes(FFUploadedFile item) => imageBytes.add(item);
  void removeFromImageBytes(FFUploadedFile item) => imageBytes.remove(item);
  void removeAtIndexFromImageBytes(int index) => imageBytes.removeAt(index);
  void insertAtIndexInImageBytes(int index, FFUploadedFile item) =>
      imageBytes.insert(index, item);
  void updateImageBytesAtIndex(int index, Function(FFUploadedFile) updateFn) =>
      imageBytes[index] = updateFn(imageBytes[index]);

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
