import '/backend/backend.dart';
import '/components/reusable/no_group_hives/no_group_hives_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'group_hives_widget.dart' show GroupHivesWidget;
import 'package:flutter/material.dart';

class GroupHivesModel extends FlutterFlowModel<GroupHivesWidget> {
  ///  Local state fields for this page.

  bool isSearching = false;

  List<HivesRecord> groupHivesDocs = [];
  void addToGroupHivesDocs(HivesRecord item) => groupHivesDocs.add(item);
  void removeFromGroupHivesDocs(HivesRecord item) =>
      groupHivesDocs.remove(item);
  void removeAtIndexFromGroupHivesDocs(int index) =>
      groupHivesDocs.removeAt(index);
  void insertAtIndexInGroupHivesDocs(int index, HivesRecord item) =>
      groupHivesDocs.insert(index, item);
  void updateGroupHivesDocsAtIndex(int index, Function(HivesRecord) updateFn) =>
      groupHivesDocs[index] = updateFn(groupHivesDocs[index]);

  List<UsersRecord> rsvpUserList = [];
  void addToRsvpUserList(UsersRecord item) => rsvpUserList.add(item);
  void removeFromRsvpUserList(UsersRecord item) => rsvpUserList.remove(item);
  void removeAtIndexFromRsvpUserList(int index) => rsvpUserList.removeAt(index);
  void insertAtIndexInRsvpUserList(int index, UsersRecord item) =>
      rsvpUserList.insert(index, item);
  void updateRsvpUserListAtIndex(int index, Function(UsersRecord) updateFn) =>
      rsvpUserList[index] = updateFn(rsvpUserList[index]);

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Backend Call - Read Document] action in groupHives widget.
  HiveChatRecord? groupDoc;
  // Stores action output result for [Firestore Query - Query a collection] action in groupHives widget.
  List<HivesRecord>? allHives;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode;
  TextEditingController? textController;
  String? Function(BuildContext, String?)? textControllerValidator;
  List<HivesRecord> simpleSearchResults = [];
  // Stores action output result for [Firestore Query - Query a collection] action in Row widget.
  List<UsersRecord>? initialRSVPUsers1;
  // Model for noGroupHives component.
  late NoGroupHivesModel noGroupHivesModel1;
  // Stores action output result for [Firestore Query - Query a collection] action in Row widget.
  List<UsersRecord>? initialRSVPUsers;
  // Model for noGroupHives component.
  late NoGroupHivesModel noGroupHivesModel2;

  @override
  void initState(BuildContext context) {
    noGroupHivesModel1 = createModel(context, () => NoGroupHivesModel());
    noGroupHivesModel2 = createModel(context, () => NoGroupHivesModel());
  }

  @override
  void dispose() {
    textFieldFocusNode?.dispose();
    textController?.dispose();

    noGroupHivesModel1.dispose();
    noGroupHivesModel2.dispose();
  }
}
