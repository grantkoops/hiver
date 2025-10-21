import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'hive_messenger_widget.dart' show HiveMessengerWidget;
import 'package:flutter/material.dart';

class HiveMessengerModel extends FlutterFlowModel<HiveMessengerWidget> {
  ///  Local state fields for this page.

  String image = '';

  /// Used to loop through other users to create message notifications.
  int index = 0;

  List<DocumentReference> groupMembers = [];
  void addToGroupMembers(DocumentReference item) => groupMembers.add(item);
  void removeFromGroupMembers(DocumentReference item) =>
      groupMembers.remove(item);
  void removeAtIndexFromGroupMembers(int index) => groupMembers.removeAt(index);
  void insertAtIndexInGroupMembers(int index, DocumentReference item) =>
      groupMembers.insert(index, item);
  void updateGroupMembersAtIndex(
          int index, Function(DocumentReference) updateFn) =>
      groupMembers[index] = updateFn(groupMembers[index]);

  ///  State fields for stateful widgets in this page.

  // State field(s) for Chat widget.
  FocusNode? chatFocusNode;
  TextEditingController? chatTextController;
  String? Function(BuildContext, String?)? chatTextControllerValidator;
  // Stores action output result for [Custom Action - checkSpace] action in Chat widget.
  String? msgTxt;
  // Stores action output result for [Backend Call - Create Document] action in Chat widget.
  MessageRecord? currentMsg;
  // Stores action output result for [Backend Call - Read Document] action in Chat widget.
  HiveChatRecord? hiveChatDoc;
  // Stores action output result for [Backend Call - Read Document] action in Chat widget.
  UsersRecord? msgOwnerDoc;
  bool isDataUploading_uploadData04i = false;
  FFUploadedFile uploadedLocalFile_uploadData04i =
      FFUploadedFile(bytes: Uint8List.fromList([]));
  String uploadedFileUrl_uploadData04i = '';

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    chatFocusNode?.dispose();
    chatTextController?.dispose();
  }
}
