import '/backend/backend.dart';
import '/components/reusable/no_connections/no_connections_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'add_chat_widget.dart' show AddChatWidget;
import 'package:flutter/material.dart';

class AddChatModel extends FlutterFlowModel<AddChatWidget> {
  ///  Local state fields for this page.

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

  List<DocumentReference> selectedUsers = [];
  void addToSelectedUsers(DocumentReference item) => selectedUsers.add(item);
  void removeFromSelectedUsers(DocumentReference item) =>
      selectedUsers.remove(item);
  void removeAtIndexFromSelectedUsers(int index) =>
      selectedUsers.removeAt(index);
  void insertAtIndexInSelectedUsers(int index, DocumentReference item) =>
      selectedUsers.insert(index, item);
  void updateSelectedUsersAtIndex(
          int index, Function(DocumentReference) updateFn) =>
      selectedUsers[index] = updateFn(selectedUsers[index]);

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Backend Call - Read Document] action in addChat widget.
  UsersRecord? userDoc;
  // Stores action output result for [Backend Call - Read Document] action in addChat widget.
  UsersRecord? connectionDoc;
  // Stores action output result for [Firestore Query - Query a collection] action in addChat widget.
  List<UsersRecord>? currentUserConnections;
  // State field(s) for search widget.
  FocusNode? searchFocusNode;
  TextEditingController? searchTextController;
  String? Function(BuildContext, String?)? searchTextControllerValidator;
  List<UsersRecord> simpleSearchResults = [];
  // Model for noConnections component.
  late NoConnectionsModel noConnectionsModel1;
  // Model for noConnections component.
  late NoConnectionsModel noConnectionsModel2;
  // Stores action output result for [Firestore Query - Query a collection] action in Button widget.
  List<ChatRecord>? plschatsCopy;
  // Stores action output result for [Firestore Query - Query a collection] action in Button widget.
  UsersRecord? selectedUserDoc;
  // Stores action output result for [Backend Call - Create Document] action in Button widget.
  ChatRecord? chatRefCopy;

  @override
  void initState(BuildContext context) {
    noConnectionsModel1 = createModel(context, () => NoConnectionsModel());
    noConnectionsModel2 = createModel(context, () => NoConnectionsModel());
  }

  @override
  void dispose() {
    searchFocusNode?.dispose();
    searchTextController?.dispose();

    noConnectionsModel1.dispose();
    noConnectionsModel2.dispose();
  }
}
