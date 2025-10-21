import '/backend/backend.dart';
import '/components/reusable/no_group_buzz/no_group_buzz_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'group_buzz_widget.dart' show GroupBuzzWidget;
import 'package:flutter/material.dart';

class GroupBuzzModel extends FlutterFlowModel<GroupBuzzWidget> {
  ///  Local state fields for this page.

  bool isSearching = false;

  List<FeedRecord> groupBuzzDocs = [];
  void addToGroupBuzzDocs(FeedRecord item) => groupBuzzDocs.add(item);
  void removeFromGroupBuzzDocs(FeedRecord item) => groupBuzzDocs.remove(item);
  void removeAtIndexFromGroupBuzzDocs(int index) =>
      groupBuzzDocs.removeAt(index);
  void insertAtIndexInGroupBuzzDocs(int index, FeedRecord item) =>
      groupBuzzDocs.insert(index, item);
  void updateGroupBuzzDocsAtIndex(int index, Function(FeedRecord) updateFn) =>
      groupBuzzDocs[index] = updateFn(groupBuzzDocs[index]);

  List<UsersRecord> rsvpUserList = [];
  void addToRsvpUserList(UsersRecord item) => rsvpUserList.add(item);
  void removeFromRsvpUserList(UsersRecord item) => rsvpUserList.remove(item);
  void removeAtIndexFromRsvpUserList(int index) => rsvpUserList.removeAt(index);
  void insertAtIndexInRsvpUserList(int index, UsersRecord item) =>
      rsvpUserList.insert(index, item);
  void updateRsvpUserListAtIndex(int index, Function(UsersRecord) updateFn) =>
      rsvpUserList[index] = updateFn(rsvpUserList[index]);

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Backend Call - Read Document] action in groupBuzz widget.
  HiveChatRecord? groupDoc;
  // Stores action output result for [Firestore Query - Query a collection] action in groupBuzz widget.
  List<FeedRecord>? allBuzz;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode;
  TextEditingController? textController;
  String? Function(BuildContext, String?)? textControllerValidator;
  List<FeedRecord> simpleSearchResults = [];
  // Stores action output result for [Firestore Query - Query a collection] action in Container widget.
  List<ChatRecord>? msgOwnerChat2;
  // Stores action output result for [Backend Call - Create Document] action in Container widget.
  ChatRecord? chatRef2;
  // Model for noGroupBuzz component.
  late NoGroupBuzzModel noGroupBuzzModel1;
  // Stores action output result for [Firestore Query - Query a collection] action in Container widget.
  List<ChatRecord>? msgOwnerChat3;
  // Stores action output result for [Backend Call - Create Document] action in Container widget.
  ChatRecord? chatRef3;
  // Model for noGroupBuzz component.
  late NoGroupBuzzModel noGroupBuzzModel2;

  @override
  void initState(BuildContext context) {
    noGroupBuzzModel1 = createModel(context, () => NoGroupBuzzModel());
    noGroupBuzzModel2 = createModel(context, () => NoGroupBuzzModel());
  }

  @override
  void dispose() {
    textFieldFocusNode?.dispose();
    textController?.dispose();

    noGroupBuzzModel1.dispose();
    noGroupBuzzModel2.dispose();
  }
}
