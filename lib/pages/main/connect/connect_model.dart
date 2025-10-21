import '/flutter_flow/flutter_flow_util.dart';
import 'connect_widget.dart' show ConnectWidget;
import 'package:flutter/material.dart';

class ConnectModel extends FlutterFlowModel<ConnectWidget> {
  ///  Local state fields for this component.

  List<DocumentReference> connections = [];
  void addToConnections(DocumentReference item) => connections.add(item);
  void removeFromConnections(DocumentReference item) =>
      connections.remove(item);
  void removeAtIndexFromConnections(int index) => connections.removeAt(index);
  void insertAtIndexInConnections(int index, DocumentReference item) =>
      connections.insert(index, item);
  void updateConnectionsAtIndex(
          int index, Function(DocumentReference) updateFn) =>
      connections[index] = updateFn(connections[index]);

  List<String> myConnections = [];
  void addToMyConnections(String item) => myConnections.add(item);
  void removeFromMyConnections(String item) => myConnections.remove(item);
  void removeAtIndexFromMyConnections(int index) =>
      myConnections.removeAt(index);
  void insertAtIndexInMyConnections(int index, String item) =>
      myConnections.insert(index, item);
  void updateMyConnectionsAtIndex(int index, Function(String) updateFn) =>
      myConnections[index] = updateFn(myConnections[index]);

  int numMutualConnections = 0;

  bool clickedReceived = true;

  bool? hasContactsPermission;

  ///  State fields for stateful widgets in this component.

  // Stores action output result for [Custom Action - syncContacts] action in Button widget.
  bool? refreshContactsButton;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
