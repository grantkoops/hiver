import '/backend/backend.dart';
import '/components/reusable/no_groups/no_groups_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'see_more_groups_widget.dart' show SeeMoreGroupsWidget;
import 'package:flutter/material.dart';

class SeeMoreGroupsModel extends FlutterFlowModel<SeeMoreGroupsWidget> {
  ///  Local state fields for this component.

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

  // Stores action output result for [Firestore Query - Query a collection] action in seeMoreGroups widget.
  List<HiveChatRecord>? currentUserGroups;
  // State field(s) for search widget.
  FocusNode? searchFocusNode;
  TextEditingController? searchTextController;
  String? Function(BuildContext, String?)? searchTextControllerValidator;
  List<HiveChatRecord> simpleSearchResults = [];
  // Model for noGroups component.
  late NoGroupsModel noGroupsModel1;
  // Model for noGroups component.
  late NoGroupsModel noGroupsModel2;

  @override
  void initState(BuildContext context) {
    noGroupsModel1 = createModel(context, () => NoGroupsModel());
    noGroupsModel2 = createModel(context, () => NoGroupsModel());
  }

  @override
  void dispose() {
    searchFocusNode?.dispose();
    searchTextController?.dispose();

    noGroupsModel1.dispose();
    noGroupsModel2.dispose();
  }
}
