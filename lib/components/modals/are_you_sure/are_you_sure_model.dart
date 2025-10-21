import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'are_you_sure_widget.dart' show AreYouSureWidget;
import 'package:flutter/material.dart';

class AreYouSureModel extends FlutterFlowModel<AreYouSureWidget> {
  ///  Local state fields for this component.

  bool hivingSelected = true;

  bool maybeSelected = false;

  bool noSelected = false;

  ///  State fields for stateful widgets in this component.

  // Stores action output result for [Firestore Query - Query a collection] action in Button widget.
  HiveChatRecord? associatedChat;
  // Stores action output result for [Backend Call - Read Document] action in Button widget.
  HivesRecord? hiveDoc;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
