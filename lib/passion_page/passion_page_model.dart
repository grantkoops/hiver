import '/flutter_flow/flutter_flow_util.dart';
import 'passion_page_widget.dart' show PassionPageWidget;
import 'package:flutter/material.dart';

class PassionPageModel extends FlutterFlowModel<PassionPageWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for PassionsLocal widget.
  PageController? passionsLocalController;

  int get passionsLocalCurrentIndex => passionsLocalController != null &&
          passionsLocalController!.hasClients &&
          passionsLocalController!.page != null
      ? passionsLocalController!.page!.round()
      : 0;
  bool isDataUploading_uploadData91c = false;
  FFUploadedFile uploadedLocalFile_uploadData91c =
      FFUploadedFile(bytes: Uint8List.fromList([]));

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
