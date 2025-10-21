import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'detail_buzz_widget.dart' show DetailBuzzWidget;
import 'package:flutter/material.dart';

class DetailBuzzModel extends FlutterFlowModel<DetailBuzzWidget> {
  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Firestore Query - Query a collection] action in Container widget.
  List<ChatRecord>? msgOwnerChat;
  // Stores action output result for [Backend Call - Create Document] action in Container widget.
  ChatRecord? chatRef;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
