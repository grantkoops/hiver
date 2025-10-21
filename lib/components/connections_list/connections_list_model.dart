import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'connections_list_widget.dart' show ConnectionsListWidget;
import 'package:flutter/material.dart';

class ConnectionsListModel extends FlutterFlowModel<ConnectionsListWidget> {
  ///  Local state fields for this component.

  bool searchIsActive = false;

  List<UsersRecord> connectionDocs = [];
  void addToConnectionDocs(UsersRecord item) => connectionDocs.add(item);
  void removeFromConnectionDocs(UsersRecord item) =>
      connectionDocs.remove(item);
  void removeAtIndexFromConnectionDocs(int index) =>
      connectionDocs.removeAt(index);
  void insertAtIndexInConnectionDocs(int index, UsersRecord item) =>
      connectionDocs.insert(index, item);
  void updateConnectionDocsAtIndex(int index, Function(UsersRecord) updateFn) =>
      connectionDocs[index] = updateFn(connectionDocs[index]);

  List<DocumentReference> connectionRefs = [];
  void addToConnectionRefs(DocumentReference item) => connectionRefs.add(item);
  void removeFromConnectionRefs(DocumentReference item) =>
      connectionRefs.remove(item);
  void removeAtIndexFromConnectionRefs(int index) =>
      connectionRefs.removeAt(index);
  void insertAtIndexInConnectionRefs(int index, DocumentReference item) =>
      connectionRefs.insert(index, item);
  void updateConnectionRefsAtIndex(
          int index, Function(DocumentReference) updateFn) =>
      connectionRefs[index] = updateFn(connectionRefs[index]);

  UsersRecord? userDoc;

  ///  State fields for stateful widgets in this component.

  // Stores action output result for [Backend Call - Read Document] action in connectionsList widget.
  UsersRecord? retrievedUserDoc;
  // Stores action output result for [Backend Call - Read Document] action in connectionsList widget.
  UsersRecord? tempUser;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode;
  TextEditingController? textController;
  String? Function(BuildContext, String?)? textControllerValidator;
  List<UsersRecord> simpleSearchResults = [];

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    textFieldFocusNode?.dispose();
    textController?.dispose();
  }
}
