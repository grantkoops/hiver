import '/flutter_flow/flutter_flow_util.dart';
import 'f1_add_photos_widget.dart' show F1AddPhotosWidget;
import 'package:flutter/material.dart';

class F1AddPhotosModel extends FlutterFlowModel<F1AddPhotosWidget> {
  ///  Local state fields for this page.

  List<FFUploadedFile> selectedPhotos = [];
  void addToSelectedPhotos(FFUploadedFile item) => selectedPhotos.add(item);
  void removeFromSelectedPhotos(FFUploadedFile item) =>
      selectedPhotos.remove(item);
  void removeAtIndexFromSelectedPhotos(int index) =>
      selectedPhotos.removeAt(index);
  void insertAtIndexInSelectedPhotos(int index, FFUploadedFile item) =>
      selectedPhotos.insert(index, item);
  void updateSelectedPhotosAtIndex(
          int index, Function(FFUploadedFile) updateFn) =>
      selectedPhotos[index] = updateFn(selectedPhotos[index]);

  bool isLoading = false;

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Custom Action - uploadUnauthenticatedImages] action in Container widget.
  List<String>? unauthenticatedPhotos;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
