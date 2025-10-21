import '/backend/backend.dart';
import '/components/reusable/no_history_hive_invites/no_history_hive_invites_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'history_widget.dart' show HistoryWidget;
import 'package:flutter/material.dart';

class HistoryModel extends FlutterFlowModel<HistoryWidget> {
  ///  Local state fields for this page.

  bool searchSelected = true;

  List<DocumentReference> pastHivesList = [];
  void addToPastHivesList(DocumentReference item) => pastHivesList.add(item);
  void removeFromPastHivesList(DocumentReference item) =>
      pastHivesList.remove(item);
  void removeAtIndexFromPastHivesList(int index) =>
      pastHivesList.removeAt(index);
  void insertAtIndexInPastHivesList(int index, DocumentReference item) =>
      pastHivesList.insert(index, item);
  void updatePastHivesListAtIndex(
          int index, Function(DocumentReference) updateFn) =>
      pastHivesList[index] = updateFn(pastHivesList[index]);

  List<String> allHivesList = [];
  void addToAllHivesList(String item) => allHivesList.add(item);
  void removeFromAllHivesList(String item) => allHivesList.remove(item);
  void removeAtIndexFromAllHivesList(int index) => allHivesList.removeAt(index);
  void insertAtIndexInAllHivesList(int index, String item) =>
      allHivesList.insert(index, item);
  void updateAllHivesListAtIndex(int index, Function(String) updateFn) =>
      allHivesList[index] = updateFn(allHivesList[index]);

  List<String> hiveNames = [];
  void addToHiveNames(String item) => hiveNames.add(item);
  void removeFromHiveNames(String item) => hiveNames.remove(item);
  void removeAtIndexFromHiveNames(int index) => hiveNames.removeAt(index);
  void insertAtIndexInHiveNames(int index, String item) =>
      hiveNames.insert(index, item);
  void updateHiveNamesAtIndex(int index, Function(String) updateFn) =>
      hiveNames[index] = updateFn(hiveNames[index]);

  List<String> hiveDocIDs = [];
  void addToHiveDocIDs(String item) => hiveDocIDs.add(item);
  void removeFromHiveDocIDs(String item) => hiveDocIDs.remove(item);
  void removeAtIndexFromHiveDocIDs(int index) => hiveDocIDs.removeAt(index);
  void insertAtIndexInHiveDocIDs(int index, String item) =>
      hiveDocIDs.insert(index, item);
  void updateHiveDocIDsAtIndex(int index, Function(String) updateFn) =>
      hiveDocIDs[index] = updateFn(hiveDocIDs[index]);

  List<HivesRecord> allPastHivesDocList = [];
  void addToAllPastHivesDocList(HivesRecord item) =>
      allPastHivesDocList.add(item);
  void removeFromAllPastHivesDocList(HivesRecord item) =>
      allPastHivesDocList.remove(item);
  void removeAtIndexFromAllPastHivesDocList(int index) =>
      allPastHivesDocList.removeAt(index);
  void insertAtIndexInAllPastHivesDocList(int index, HivesRecord item) =>
      allPastHivesDocList.insert(index, item);
  void updateAllPastHivesDocListAtIndex(
          int index, Function(HivesRecord) updateFn) =>
      allPastHivesDocList[index] = updateFn(allPastHivesDocList[index]);

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Firestore Query - Query a collection] action in history widget.
  List<HivesRecord>? hivesWithRSVPList;
  // Stores action output result for [Firestore Query - Query a collection] action in history widget.
  List<NotificationsRecord>? oldHives;
  // Stores action output result for [Custom Action - filterPastHives] action in history widget.
  List<DocumentReference>? filteredDocs;
  // Stores action output result for [Backend Call - Read Document] action in history widget.
  NotificationsRecord? readDoc;
  // Stores action output result for [Backend Call - Read Document] action in history widget.
  HivesRecord? readHiveDoc;
  // State field(s) for OldSearch widget.
  FocusNode? oldSearchFocusNode;
  TextEditingController? oldSearchTextController;
  String? Function(BuildContext, String?)? oldSearchTextControllerValidator;
  // Model for noHistoryHiveInvites component.
  late NoHistoryHiveInvitesModel noHistoryHiveInvitesModel1;
  // Model for noHistoryHiveInvites component.
  late NoHistoryHiveInvitesModel noHistoryHiveInvitesModel2;

  @override
  void initState(BuildContext context) {
    noHistoryHiveInvitesModel1 =
        createModel(context, () => NoHistoryHiveInvitesModel());
    noHistoryHiveInvitesModel2 =
        createModel(context, () => NoHistoryHiveInvitesModel());
  }

  @override
  void dispose() {
    oldSearchFocusNode?.dispose();
    oldSearchTextController?.dispose();

    noHistoryHiveInvitesModel1.dispose();
    noHistoryHiveInvitesModel2.dispose();
  }
}
