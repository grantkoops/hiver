import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'hive_attendees_list_widget.dart' show HiveAttendeesListWidget;
import 'package:flutter/material.dart';

class HiveAttendeesListModel extends FlutterFlowModel<HiveAttendeesListWidget> {
  ///  Local state fields for this page.

  bool isSearching = false;

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Firestore Query - Query a collection] action in hiveAttendeesList widget.
  List<UsersRecord>? rSVPList;
  // State field(s) for NewSearch widget.
  final newSearchKey = GlobalKey();
  FocusNode? newSearchFocusNode;
  TextEditingController? newSearchTextController;
  String? newSearchSelectedOption;
  String? Function(BuildContext, String?)? newSearchTextControllerValidator;
  List<UsersRecord> simpleSearchResults = [];

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    newSearchFocusNode?.dispose();
  }
}
