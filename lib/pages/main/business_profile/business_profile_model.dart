import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'business_profile_widget.dart' show BusinessProfileWidget;
import 'package:flutter/material.dart';

class BusinessProfileModel extends FlutterFlowModel<BusinessProfileWidget> {
  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Firestore Query - Query a collection] action in Button widget.
  List<ChatRecord>? existingChat;
  // Stores action output result for [Backend Call - Create Document] action in Button widget.
  ChatRecord? newChatReference;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
