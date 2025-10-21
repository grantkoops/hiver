import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'invite_from_contacts_widget.dart' show InviteFromContactsWidget;
import 'package:flutter/material.dart';

class InviteFromContactsModel
    extends FlutterFlowModel<InviteFromContactsWidget> {
  ///  Local state fields for this component.

  bool isSearching = false;

  ///  State fields for stateful widgets in this component.

  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode;
  TextEditingController? textController;
  String? Function(BuildContext, String?)? textControllerValidator;
  List<ContactsRecord> simpleSearchResults = [];

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    textFieldFocusNode?.dispose();
    textController?.dispose();
  }
}
