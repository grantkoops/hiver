import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'finalize_passion_widget.dart' show FinalizePassionWidget;
import 'package:flutter/material.dart';

class FinalizePassionModel extends FlutterFlowModel<FinalizePassionWidget> {
  ///  State fields for stateful widgets in this component.

  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode;
  TextEditingController? textController;
  String? Function(BuildContext, String?)? textControllerValidator;
  bool isDataUploading_newPassionImage = false;
  FFUploadedFile uploadedLocalFile_newPassionImage =
      FFUploadedFile(bytes: Uint8List.fromList([]));
  String uploadedFileUrl_newPassionImage = '';

  // Stores action output result for [Backend Call - Create Document] action in Button widget.
  PassionsRecord? newPassion;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    textFieldFocusNode?.dispose();
    textController?.dispose();
  }
}
