import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'add_groups_widget.dart' show AddGroupsWidget;
import 'package:flutter/material.dart';

class AddGroupsModel extends FlutterFlowModel<AddGroupsWidget> {
  ///  Local state fields for this component.

  bool searchIsActive = false;

  List<HiveChatRecord> groupDocs = [];
  void addToGroupDocs(HiveChatRecord item) => groupDocs.add(item);
  void removeFromGroupDocs(HiveChatRecord item) => groupDocs.remove(item);
  void removeAtIndexFromGroupDocs(int index) => groupDocs.removeAt(index);
  void insertAtIndexInGroupDocs(int index, HiveChatRecord item) =>
      groupDocs.insert(index, item);
  void updateGroupDocsAtIndex(int index, Function(HiveChatRecord) updateFn) =>
      groupDocs[index] = updateFn(groupDocs[index]);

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

  ///  State fields for stateful widgets in this component.

  // Stores action output result for [Firestore Query - Query a collection] action in addGroups widget.
  List<HiveChatRecord>? currentUserGroups;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode;
  TextEditingController? textController;
  String? Function(BuildContext, String?)? textControllerValidator;
  List<HiveChatRecord> simpleSearchResults = [];

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    textFieldFocusNode?.dispose();
    textController?.dispose();
  }
}
