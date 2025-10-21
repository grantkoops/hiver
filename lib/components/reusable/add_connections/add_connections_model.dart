import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'add_connections_widget.dart' show AddConnectionsWidget;
import 'package:flutter/material.dart';

class AddConnectionsModel extends FlutterFlowModel<AddConnectionsWidget> {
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

  List<DocumentReference> selectedConnections = [];
  void addToSelectedConnections(DocumentReference item) =>
      selectedConnections.add(item);
  void removeFromSelectedConnections(DocumentReference item) =>
      selectedConnections.remove(item);
  void removeAtIndexFromSelectedConnections(int index) =>
      selectedConnections.removeAt(index);
  void insertAtIndexInSelectedConnections(int index, DocumentReference item) =>
      selectedConnections.insert(index, item);
  void updateSelectedConnectionsAtIndex(
          int index, Function(DocumentReference) updateFn) =>
      selectedConnections[index] = updateFn(selectedConnections[index]);

  ///  State fields for stateful widgets in this component.

  // Stores action output result for [Backend Call - Read Document] action in addConnections widget.
  UsersRecord? userDoc;
  // Stores action output result for [Backend Call - Read Document] action in addConnections widget.
  UsersRecord? connectionDoc;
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
