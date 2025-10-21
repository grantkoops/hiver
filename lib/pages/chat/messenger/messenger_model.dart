import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'messenger_widget.dart' show MessengerWidget;
import 'package:flutter/material.dart';

class MessengerModel extends FlutterFlowModel<MessengerWidget> {
  ///  Local state fields for this page.

  String image = '';

  ///  State fields for stateful widgets in this page.

  // State field(s) for Column widget.
  ScrollController? columnController;
  // State field(s) for messages widget.
  ScrollController? messagesScrollController;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode;
  TextEditingController? textController;
  String? Function(BuildContext, String?)? textControllerValidator;
  // Stores action output result for [Custom Action - checkSpace] action in TextField widget.
  String? msgTxt;
  // Stores action output result for [Backend Call - Create Document] action in TextField widget.
  MessageRecord? currentMsg;
  bool isDataUploading_uploadData08w = false;
  FFUploadedFile uploadedLocalFile_uploadData08w =
      FFUploadedFile(bytes: Uint8List.fromList([]));
  String uploadedFileUrl_uploadData08w = '';

  @override
  void initState(BuildContext context) {
    columnController = ScrollController();
    messagesScrollController = ScrollController();
  }

  @override
  void dispose() {
    columnController?.dispose();
    messagesScrollController?.dispose();
    textFieldFocusNode?.dispose();
    textController?.dispose();
  }
}
