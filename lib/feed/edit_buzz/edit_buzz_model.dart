import '/backend/backend.dart';
import '/components/reusable/no_connections/no_connections_widget.dart';
import '/components/reusable/no_groups/no_groups_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'edit_buzz_widget.dart' show EditBuzzWidget;
import 'package:flutter/material.dart';

class EditBuzzModel extends FlutterFlowModel<EditBuzzWidget> {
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

  List<String> images = [];
  void addToImages(String item) => images.add(item);
  void removeFromImages(String item) => images.remove(item);
  void removeAtIndexFromImages(int index) => images.removeAt(index);
  void insertAtIndexInImages(int index, String item) =>
      images.insert(index, item);
  void updateImagesAtIndex(int index, Function(String) updateFn) =>
      images[index] = updateFn(images[index]);

  LocationStruct? buzzLocation;
  void updateBuzzLocationStruct(Function(LocationStruct) updateFn) {
    updateFn(buzzLocation ??= LocationStruct());
  }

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
  // Stores action output result for [Backend Call - Read Document] action in editBuzz widget.
  UsersRecord? currentUserDoc;
  // Stores action output result for [Backend Call - Read Document] action in editBuzz widget.
  UsersRecord? connectionDoc;
  // Stores action output result for [Firestore Query - Query a collection] action in editBuzz widget.
  List<HiveChatRecord>? currentUserGroups;
  // Stores action output result for [Backend Call - Read Document] action in editBuzz widget.
  FeedRecord? originalBuzzDoc;
  bool isDataUploading_uploadData0zn = false;
  List<FFUploadedFile> uploadedLocalFiles_uploadData0zn = [];
  List<String> uploadedFileUrls_uploadData0zn = [];

  // State field(s) for desc widget.
  FocusNode? descFocusNode;
  TextEditingController? descTextController;
  String? Function(BuildContext, String?)? descTextControllerValidator;
  // Stores action output result for [Bottom Sheet - locationSelection] action in Location widget.
  LocationStruct? getLocation;
  DateTime? datePicked1;
  DateTime? datePicked2;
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
  // Stores action output result for [Validate Form] action in Button widget.
  bool? formValidated;
  // Stores action output result for [Backend Call - Read Document] action in Button widget.
  HiveChatRecord? readHiveChat;
  // Stores action output result for [Backend Call - Read Document] action in Button widget.
  UsersRecord? chatOtherUserDoc;
  // Stores action output result for [Firestore Query - Query a collection] action in Button widget.
  List<UsersRecord>? allUsers;

  @override
  void initState(BuildContext context) {
    noConnectionsModel = createModel(context, () => NoConnectionsModel());
    noGroupsModel = createModel(context, () => NoGroupsModel());
  }

  @override
  void dispose() {
    descFocusNode?.dispose();
    descTextController?.dispose();

    noConnectionsModel.dispose();
    noGroupsModel.dispose();
  }
}
