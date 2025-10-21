import '/backend/backend.dart';
import '/backend/custom_cloud_functions/custom_cloud_function_response_manager.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'admin_tools_widget.dart' show AdminToolsWidget;
import 'package:flutter/material.dart';

class AdminToolsModel extends FlutterFlowModel<AdminToolsWidget> {
  ///  Local state fields for this component.

  int? totalNumber;

  List<DocumentReference> currentConnections = [];
  void addToCurrentConnections(DocumentReference item) =>
      currentConnections.add(item);
  void removeFromCurrentConnections(DocumentReference item) =>
      currentConnections.remove(item);
  void removeAtIndexFromCurrentConnections(int index) =>
      currentConnections.removeAt(index);
  void insertAtIndexInCurrentConnections(int index, DocumentReference item) =>
      currentConnections.insert(index, item);
  void updateCurrentConnectionsAtIndex(
          int index, Function(DocumentReference) updateFn) =>
      currentConnections[index] = updateFn(currentConnections[index]);

  int? currentIndex = 0;

  DateTime? combinedDateTime;

  DocumentReference? currentLoopItem;

  ///  State fields for stateful widgets in this component.

  // Stores action output result for [Firestore Query - Query a collection] action in Row widget.
  List<UsersRecord>? allUsers;
  // Stores action output result for [Firestore Query - Query a collection] action in Row widget.
  List<NotificationsRecord>? allNotificationsFromCurrentUser;
  // Stores action output result for [Cloud Function - rollOverRecurringHivesHttp] action in Row widget.
  RollOverRecurringHivesHttpCloudFunctionCallResponse? cloudFunction1j6;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
