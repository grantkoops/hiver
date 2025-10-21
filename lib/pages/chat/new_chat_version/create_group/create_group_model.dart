import '/backend/backend.dart';
import '/components/reusable/no_connections/no_connections_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'create_group_widget.dart' show CreateGroupWidget;
import 'package:flutter/material.dart';

class CreateGroupModel extends FlutterFlowModel<CreateGroupWidget> {
  ///  Local state fields for this page.

  String? chatImage = '';

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Backend Call - Create Document] action in Text widget.
  HiveChatRecord? chatRef;
  bool isDataUploading_uploadedData = false;
  FFUploadedFile uploadedLocalFile_uploadedData =
      FFUploadedFile(bytes: Uint8List.fromList([]));
  String uploadedFileUrl_uploadedData = '';

  // State field(s) for groupName widget.
  FocusNode? groupNameFocusNode;
  TextEditingController? groupNameTextController;
  String? Function(BuildContext, String?)? groupNameTextControllerValidator;
  // Model for noConnections component.
  late NoConnectionsModel noConnectionsModel;

  @override
  void initState(BuildContext context) {
    noConnectionsModel = createModel(context, () => NoConnectionsModel());
  }

  @override
  void dispose() {
    groupNameFocusNode?.dispose();
    groupNameTextController?.dispose();

    noConnectionsModel.dispose();
  }
}
