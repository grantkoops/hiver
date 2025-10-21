import '/flutter_flow/flutter_flow_util.dart';
import 'confirm_account_deletion_widget.dart' show ConfirmAccountDeletionWidget;
import 'package:flutter/material.dart';

class ConfirmAccountDeletionModel
    extends FlutterFlowModel<ConfirmAccountDeletionWidget> {
  ///  Local state fields for this component.

  bool isPasswordCorrect = true;

  ///  State fields for stateful widgets in this component.

  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode;
  TextEditingController? textController;
  late bool passwordVisibility;
  String? Function(BuildContext, String?)? textControllerValidator;
  // Stores action output result for [Custom Action - reauthenticateUser] action in Button widget.
  bool? isAuththenicationSucessful;

  @override
  void initState(BuildContext context) {
    passwordVisibility = false;
  }

  @override
  void dispose() {
    textFieldFocusNode?.dispose();
    textController?.dispose();
  }
}
