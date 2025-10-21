import '/backend/backend.dart';
import '/components/reusable/no_connections/no_connections_widget.dart';
import '/components/reusable/no_groups/no_groups_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'share_buzz_widget.dart' show ShareBuzzWidget;
import 'package:flutter/material.dart';

class ShareBuzzModel extends FlutterFlowModel<ShareBuzzWidget> {
  ///  Local state fields for this page.
  /// visibility
  String selectedText = 'Everyone';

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

  List<DocumentReference> selectedGroups = [];
  void addToSelectedGroups(DocumentReference item) => selectedGroups.add(item);
  void removeFromSelectedGroups(DocumentReference item) =>
      selectedGroups.remove(item);
  void removeAtIndexFromSelectedGroups(int index) =>
      selectedGroups.removeAt(index);
  void insertAtIndexInSelectedGroups(int index, DocumentReference item) =>
      selectedGroups.insert(index, item);
  void updateSelectedGroupsAtIndex(
          int index, Function(DocumentReference) updateFn) =>
      selectedGroups[index] = updateFn(selectedGroups[index]);

  List<HiveChatRecord> groupDocs = [];
  void addToGroupDocs(HiveChatRecord item) => groupDocs.add(item);
  void removeFromGroupDocs(HiveChatRecord item) => groupDocs.remove(item);
  void removeAtIndexFromGroupDocs(int index) => groupDocs.removeAt(index);
  void insertAtIndexInGroupDocs(int index, HiveChatRecord item) =>
      groupDocs.insert(index, item);
  void updateGroupDocsAtIndex(int index, Function(HiveChatRecord) updateFn) =>
      groupDocs[index] = updateFn(groupDocs[index]);

  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // Stores action output result for [Backend Call - Read Document] action in shareBuzz widget.
  UsersRecord? currentUserDoc;
  // Stores action output result for [Backend Call - Read Document] action in shareBuzz widget.
  UsersRecord? connectionDoc;
  // Stores action output result for [Firestore Query - Query a collection] action in shareBuzz widget.
  List<HiveChatRecord>? currentUserGroups;
  // Stores action output result for [Backend Call - Read Document] action in shareBuzz widget.
  HivesRecord? hiveDoc;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode;
  TextEditingController? textController;
  String? Function(BuildContext, String?)? textControllerValidator;
  // State field(s) for ShareToGroupSwitch widget.
  bool? shareToGroupSwitchValue;
  // Stores action output result for [Bottom Sheet - seeMoreConnections] action in Text widget.
  List<DocumentReference>? getSelectedConnections;
  // Stores action output result for [Bottom Sheet - seeMoreGroups] action in Text widget.
  List<DocumentReference>? getSelectedGroups;
  // Model for noConnections component.
  late NoConnectionsModel noConnectionsModel;
  // Model for noGroups component.
  late NoGroupsModel noGroupsModel;
  // Stores action output result for [Backend Call - Read Document] action in Button widget.
  HiveChatRecord? readHiveChat;
  // Stores action output result for [Backend Call - Read Document] action in Button widget.
  UsersRecord? chatOtherUserDoc;
  // Stores action output result for [Backend Call - Create Document] action in Button widget.
  FeedRecord? newBuzz1;
  // Stores action output result for [Backend Call - Create Document] action in Button widget.
  FeedRecord? newBuzz2;
  // Stores action output result for [Firestore Query - Query a collection] action in Button widget.
  List<UsersRecord>? allUsers;
  // Stores action output result for [Backend Call - Create Document] action in Button widget.
  FeedRecord? newBuzz3;

  @override
  void initState(BuildContext context) {
    noConnectionsModel = createModel(context, () => NoConnectionsModel());
    noGroupsModel = createModel(context, () => NoGroupsModel());
  }

  @override
  void dispose() {
    textFieldFocusNode?.dispose();
    textController?.dispose();

    noConnectionsModel.dispose();
    noGroupsModel.dispose();
  }
}
