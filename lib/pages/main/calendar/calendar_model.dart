import '/backend/backend.dart';
import '/components/reusable/no_hives_attending/no_hives_attending_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'calendar_widget.dart' show CalendarWidget;
import 'package:flutter/material.dart';

class CalendarModel extends FlutterFlowModel<CalendarWidget> {
  ///  Local state fields for this page.
  /// Hive documents that current user has RSVPed to...
  ///
  /// used for searching.
  List<HivesRecord> hiveDocuments = [];
  void addToHiveDocuments(HivesRecord item) => hiveDocuments.add(item);
  void removeFromHiveDocuments(HivesRecord item) => hiveDocuments.remove(item);
  void removeAtIndexFromHiveDocuments(int index) =>
      hiveDocuments.removeAt(index);
  void insertAtIndexInHiveDocuments(int index, HivesRecord item) =>
      hiveDocuments.insert(index, item);
  void updateHiveDocumentsAtIndex(int index, Function(HivesRecord) updateFn) =>
      hiveDocuments[index] = updateFn(hiveDocuments[index]);

  List<UsersRecord> rsvpUserList = [];
  void addToRsvpUserList(UsersRecord item) => rsvpUserList.add(item);
  void removeFromRsvpUserList(UsersRecord item) => rsvpUserList.remove(item);
  void removeAtIndexFromRsvpUserList(int index) => rsvpUserList.removeAt(index);
  void insertAtIndexInRsvpUserList(int index, UsersRecord item) =>
      rsvpUserList.insert(index, item);
  void updateRsvpUserListAtIndex(int index, Function(UsersRecord) updateFn) =>
      rsvpUserList[index] = updateFn(rsvpUserList[index]);

  bool isSearching = false;

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Backend Call - Read Document] action in calendar widget.
  HivesRecord? hiveDoc;
  // State field(s) for NewSearch widget.
  FocusNode? newSearchFocusNode;
  TextEditingController? newSearchTextController;
  String? Function(BuildContext, String?)? newSearchTextControllerValidator;
  List<HivesRecord> simpleSearchResults = [];
  // Stores action output result for [Firestore Query - Query a collection] action in Row widget.
  List<UsersRecord>? initialRSVPUsersCopy;
  // Model for noHivesAttending component.
  late NoHivesAttendingModel noHivesAttendingModel1;
  // Stores action output result for [Firestore Query - Query a collection] action in Row widget.
  List<UsersRecord>? initialRSVPUsers;
  // Model for noHivesAttending component.
  late NoHivesAttendingModel noHivesAttendingModel2;

  @override
  void initState(BuildContext context) {
    noHivesAttendingModel1 =
        createModel(context, () => NoHivesAttendingModel());
    noHivesAttendingModel2 =
        createModel(context, () => NoHivesAttendingModel());
  }

  @override
  void dispose() {
    newSearchFocusNode?.dispose();
    newSearchTextController?.dispose();

    noHivesAttendingModel1.dispose();
    noHivesAttendingModel2.dispose();
  }
}
