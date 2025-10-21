import '/backend/backend.dart';
import '/components/reusable/no_groups/no_groups_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'see_more_connections_widget.dart' show SeeMoreConnectionsWidget;
import 'package:flutter/material.dart';

class SeeMoreConnectionsModel
    extends FlutterFlowModel<SeeMoreConnectionsWidget> {
  ///  Local state fields for this component.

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

  List<DocumentReference> selectedConnections = [];
  void addToSelectedConnections(DocumentReference item) =>
      selectedConnections.add(item);
  void removeFromSelectedConnections(DocumentReference item) =>
      selectedConnections.remove(item);
  void removeAtIndexFromSelectedConnections(int index) =>
      selectedConnections.removeAt(index);
  void insertAtIndexInSelectedConnections(int index, DocumentReference item) =>
      selectedConnections.insert(index, item);
  void updateSelectedConnectionsAtIndex(
          int index, Function(DocumentReference) updateFn) =>
      selectedConnections[index] = updateFn(selectedConnections[index]);

  ///  State fields for stateful widgets in this component.

  // Stores action output result for [Backend Call - Read Document] action in seeMoreConnections widget.
  UsersRecord? currentUserDoc;
  // Stores action output result for [Backend Call - Read Document] action in seeMoreConnections widget.
  UsersRecord? connectionDoc;
  // Stores action output result for [Firestore Query - Query a collection] action in seeMoreConnections widget.
  List<UsersRecord>? currentUserConnections;
  // State field(s) for search widget.
  FocusNode? searchFocusNode;
  TextEditingController? searchTextController;
  String? Function(BuildContext, String?)? searchTextControllerValidator;
  List<UsersRecord> simpleSearchResults = [];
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
