import '/backend/backend.dart';
import '/components/reusable/no_accepted_hive_invites/no_accepted_hive_invites_widget.dart';
import '/components/reusable/no_hive_invites/no_hive_invites_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'invitation_widget.dart' show InvitationWidget;
import 'package:flutter/material.dart';

class InvitationModel extends FlutterFlowModel<InvitationWidget> {
  ///  Local state fields for this page.

  List<DocumentReference> pendingHivesList = [];
  void addToPendingHivesList(DocumentReference item) =>
      pendingHivesList.add(item);
  void removeFromPendingHivesList(DocumentReference item) =>
      pendingHivesList.remove(item);
  void removeAtIndexFromPendingHivesList(int index) =>
      pendingHivesList.removeAt(index);
  void insertAtIndexInPendingHivesList(int index, DocumentReference item) =>
      pendingHivesList.insert(index, item);
  void updatePendingHivesListAtIndex(
          int index, Function(DocumentReference) updateFn) =>
      pendingHivesList[index] = updateFn(pendingHivesList[index]);

  List<DocumentReference> acceptedHivesList = [];
  void addToAcceptedHivesList(DocumentReference item) =>
      acceptedHivesList.add(item);
  void removeFromAcceptedHivesList(DocumentReference item) =>
      acceptedHivesList.remove(item);
  void removeAtIndexFromAcceptedHivesList(int index) =>
      acceptedHivesList.removeAt(index);
  void insertAtIndexInAcceptedHivesList(int index, DocumentReference item) =>
      acceptedHivesList.insert(index, item);
  void updateAcceptedHivesListAtIndex(
          int index, Function(DocumentReference) updateFn) =>
      acceptedHivesList[index] = updateFn(acceptedHivesList[index]);

  List<HivesRecord> allAcceptedHivesList = [];
  void addToAllAcceptedHivesList(HivesRecord item) =>
      allAcceptedHivesList.add(item);
  void removeFromAllAcceptedHivesList(HivesRecord item) =>
      allAcceptedHivesList.remove(item);
  void removeAtIndexFromAllAcceptedHivesList(int index) =>
      allAcceptedHivesList.removeAt(index);
  void insertAtIndexInAllAcceptedHivesList(int index, HivesRecord item) =>
      allAcceptedHivesList.insert(index, item);
  void updateAllAcceptedHivesListAtIndex(
          int index, Function(HivesRecord) updateFn) =>
      allAcceptedHivesList[index] = updateFn(allAcceptedHivesList[index]);

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Firestore Query - Query a collection] action in invitation widget.
  List<NotificationsRecord>? pendingInvites;
  // Stores action output result for [Custom Action - filterPendingHives] action in invitation widget.
  List<DocumentReference>? filteredPendingDocs;
  // Stores action output result for [Firestore Query - Query a collection] action in invitation widget.
  List<HivesRecord>? hivesWithRSVPList;
  // Stores action output result for [Firestore Query - Query a collection] action in invitation widget.
  List<NotificationsRecord>? acceptedInvites;
  // Stores action output result for [Custom Action - filterAcceptedHives] action in invitation widget.
  List<DocumentReference>? filteredAcceptedDocs;
  // Stores action output result for [Backend Call - Read Document] action in invitation widget.
  NotificationsRecord? readNotfDoc1;
  // Stores action output result for [Backend Call - Read Document] action in invitation widget.
  HivesRecord? readHiveRef1;
  // Model for noHiveInvites component.
  late NoHiveInvitesModel noHiveInvitesModel;
  // Model for noAcceptedHiveInvites component.
  late NoAcceptedHiveInvitesModel noAcceptedHiveInvitesModel;

  @override
  void initState(BuildContext context) {
    noHiveInvitesModel = createModel(context, () => NoHiveInvitesModel());
    noAcceptedHiveInvitesModel =
        createModel(context, () => NoAcceptedHiveInvitesModel());
  }

  @override
  void dispose() {
    noHiveInvitesModel.dispose();
    noAcceptedHiveInvitesModel.dispose();
  }
}
