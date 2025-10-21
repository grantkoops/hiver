import '/backend/backend.dart';
import '/components/reusable/blocked_content/blocked_content_widget.dart';
import '/components/reusable/nav_bar/nav_bar_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'profile_page_widget.dart' show ProfilePageWidget;
import 'package:flutter/material.dart';

class ProfilePageModel extends FlutterFlowModel<ProfilePageWidget> {
  ///  Local state fields for this page.

  bool isAuthenticatedUser = false;

  List<DocumentReference> mutualConnections = [];
  void addToMutualConnections(DocumentReference item) =>
      mutualConnections.add(item);
  void removeFromMutualConnections(DocumentReference item) =>
      mutualConnections.remove(item);
  void removeAtIndexFromMutualConnections(int index) =>
      mutualConnections.removeAt(index);
  void insertAtIndexInMutualConnections(int index, DocumentReference item) =>
      mutualConnections.insert(index, item);
  void updateMutualConnectionsAtIndex(
          int index, Function(DocumentReference) updateFn) =>
      mutualConnections[index] = updateFn(mutualConnections[index]);

  bool passionsSelected = false;

  String? selectedImage = '';

  bool seeAllSelected = false;

  bool friendshipSelected = false;

  int index = 0;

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

  int? numberOfConnections;

  bool hostedSelected = false;

  /// Whether or not the page has finished populating the connectionDocs
  bool finishedPopulatingConnections = false;

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Backend Call - Read Document] action in profilePage widget.
  UsersRecord? retrievedUser;
  // Stores action output result for [Firestore Query - Query a collection] action in profilePage widget.
  List<PassionsRecord>? passionsOther;
  // Stores action output result for [Backend Call - Read Document] action in ConnectButton widget.
  UsersRecord? userDocument;
  // Stores action output result for [Firestore Query - Query a collection] action in ConnectButton widget.
  NotificationsRecord? notificationToDelete;
  // State field(s) for PassionsAuth widget.
  PageController? passionsAuthController;

  int get passionsAuthCurrentIndex => passionsAuthController != null &&
          passionsAuthController!.hasClients &&
          passionsAuthController!.page != null
      ? passionsAuthController!.page!.round()
      : 0;
  // State field(s) for PassionsOther widget.
  PageController? passionsOtherController;

  int get passionsOtherCurrentIndex => passionsOtherController != null &&
          passionsOtherController!.hasClients &&
          passionsOtherController!.page != null
      ? passionsOtherController!.page!.round()
      : 0;
  // Model for blockedContent component.
  late BlockedContentModel blockedContentModel;
  // Model for navBar component.
  late NavBarModel navBarModel;

  @override
  void initState(BuildContext context) {
    blockedContentModel = createModel(context, () => BlockedContentModel());
    navBarModel = createModel(context, () => NavBarModel());
  }

  @override
  void dispose() {
    blockedContentModel.dispose();
    navBarModel.dispose();
  }
}
