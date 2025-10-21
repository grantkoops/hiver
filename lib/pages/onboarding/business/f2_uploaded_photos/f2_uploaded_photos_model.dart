import '/flutter_flow/flutter_flow_util.dart';
import 'f2_uploaded_photos_widget.dart' show F2UploadedPhotosWidget;
import 'package:flutter/material.dart';

class F2UploadedPhotosModel extends FlutterFlowModel<F2UploadedPhotosWidget> {
  ///  Local state fields for this component.

  List<String> photosCompState = [];
  void addToPhotosCompState(String item) => photosCompState.add(item);
  void removeFromPhotosCompState(String item) => photosCompState.remove(item);
  void removeAtIndexFromPhotosCompState(int index) =>
      photosCompState.removeAt(index);
  void insertAtIndexInPhotosCompState(int index, String item) =>
      photosCompState.insert(index, item);
  void updatePhotosCompStateAtIndex(int index, Function(String) updateFn) =>
      photosCompState[index] = updateFn(photosCompState[index]);

  bool areImagesLoading = true;

  ///  State fields for stateful widgets in this component.

  // Stores action output result for [Custom Action - uploadUnauthenticatedImages] action in IconButton widget.
  List<String>? unauthenticatedImages;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
