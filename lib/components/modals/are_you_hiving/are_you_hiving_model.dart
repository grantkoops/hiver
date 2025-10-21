import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'are_you_hiving_widget.dart' show AreYouHivingWidget;
import 'package:flutter/material.dart';

class AreYouHivingModel extends FlutterFlowModel<AreYouHivingWidget> {
  ///  Local state fields for this component.

  bool hivingSelected = true;

  bool maybeSelected = false;

  bool noSelected = false;

  ///  State fields for stateful widgets in this component.

  // Stores action output result for [Firestore Query - Query a collection] action in Button widget.
  HiveChatRecord? associatedChat1;
  // Stores action output result for [Backend Call - Read Document] action in Button widget.
  HivesRecord? hiveDoc;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
