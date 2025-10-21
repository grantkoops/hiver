import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'followers_list_widget.dart' show FollowersListWidget;
import 'package:flutter/material.dart';

class FollowersListModel extends FlutterFlowModel<FollowersListWidget> {
  ///  Local state fields for this component.

  bool searchIsActive = false;

  List<UsersRecord> followerDocs = [];
  void addToFollowerDocs(UsersRecord item) => followerDocs.add(item);
  void removeFromFollowerDocs(UsersRecord item) => followerDocs.remove(item);
  void removeAtIndexFromFollowerDocs(int index) => followerDocs.removeAt(index);
  void insertAtIndexInFollowerDocs(int index, UsersRecord item) =>
      followerDocs.insert(index, item);
  void updateFollowerDocsAtIndex(int index, Function(UsersRecord) updateFn) =>
      followerDocs[index] = updateFn(followerDocs[index]);

  ///  State fields for stateful widgets in this component.

  // Stores action output result for [Backend Call - Read Document] action in followersList widget.
  UsersRecord? businessUserDoc;
  // Stores action output result for [Backend Call - Read Document] action in followersList widget.
  UsersRecord? followerDoc;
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
