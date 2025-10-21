import '/backend/backend.dart';
import '/components/reusable/no_connections/no_connections_widget.dart';
import '/components/reusable/no_groups/no_groups_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'create_buzz_widget.dart' show CreateBuzzWidget;
import 'package:flutter/material.dart';

class CreateBuzzModel extends FlutterFlowModel<CreateBuzzWidget> {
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

  bool isGroup = false;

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

  LocationStruct? buzzLocation;
  void updateBuzzLocationStruct(Function(LocationStruct) updateFn) {
    updateFn(buzzLocation ??= LocationStruct());
  }

  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // Stores action output result for [Backend Call - Read Document] action in createBuzz widget.
  UsersRecord? currentUserDoc;
  // Stores action output result for [Backend Call - Read Document] action in createBuzz widget.
  UsersRecord? connectionDoc;
  // Stores action output result for [Firestore Query - Query a collection] action in createBuzz widget.
  List<HiveChatRecord>? currentUserGroups;
  bool isDataUploading_uploadData0zn1 = false;
  List<FFUploadedFile> uploadedLocalFiles_uploadData0zn1 = [];
  List<String> uploadedFileUrls_uploadData0zn1 = [];

  // State field(s) for desc widget.
  FocusNode? descFocusNode;
  TextEditingController? descTextController;
  String? Function(BuildContext, String?)? descTextControllerValidator;
  String? _descTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Buzz Description is required';
    }

    return null;
  }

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
  // Stores action output result for [Backend Call - Create Document] action in Button widget.
  FeedRecord? newBuzz1;
  // Stores action output result for [Backend Call - Read Document] action in Button widget.
  HiveChatRecord? readGroupDoc;
  // Stores action output result for [Backend Call - Create Document] action in Button widget.
  FeedRecord? newBuzz4;
  // Stores action output result for [Backend Call - Read Document] action in Button widget.
  HiveChatRecord? readGroupDoc1;
  // Stores action output result for [Backend Call - Create Document] action in Button widget.
  FeedRecord? newBuzz2;
  // Stores action output result for [Backend Call - Create Document] action in Button widget.
  FeedRecord? newBuzz5;
  // Stores action output result for [Firestore Query - Query a collection] action in Button widget.
  List<UsersRecord>? allUsers;
  // Stores action output result for [Backend Call - Create Document] action in Button widget.
  FeedRecord? newBuzz3;
  // Stores action output result for [Backend Call - Create Document] action in Button widget.
  FeedRecord? newBuzz6;

  @override
  void initState(BuildContext context) {
    descTextControllerValidator = _descTextControllerValidator;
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
