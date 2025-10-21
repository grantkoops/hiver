import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import 'edit_settings_widget.dart' show EditSettingsWidget;
import 'package:flutter/material.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';

class EditSettingsModel extends FlutterFlowModel<EditSettingsWidget> {
  ///  State fields for stateful widgets in this component.

  // State field(s) for nameOrDisplay widget.
  FocusNode? nameOrDisplayFocusNode;
  TextEditingController? nameOrDisplayTextController;
  String? Function(BuildContext, String?)? nameOrDisplayTextControllerValidator;
  // State field(s) for phoneInput widget.
  FocusNode? phoneInputFocusNode;
  TextEditingController? phoneInputTextController;
  late MaskTextInputFormatter phoneInputMask;
  String? Function(BuildContext, String?)? phoneInputTextControllerValidator;
  DateTime? datePicked;
  // State field(s) for password widget.
  FocusNode? passwordFocusNode;
  TextEditingController? passwordTextController;
  late bool passwordVisibility;
  String? Function(BuildContext, String?)? passwordTextControllerValidator;
  // State field(s) for passwordConfirm widget.
  FocusNode? passwordConfirmFocusNode;
  TextEditingController? passwordConfirmTextController;
  late bool passwordConfirmVisibility;
  String? Function(BuildContext, String?)?
      passwordConfirmTextControllerValidator;
  // State field(s) for GenderDropDown widget.
  String? genderDropDownValue;
  FormFieldController<String>? genderDropDownValueController;
  // Stores action output result for [Firestore Query - Query a collection] action in Button widget.
  List<FeedRecord>? currentUserAllBuzz;

  @override
  void initState(BuildContext context) {
    passwordVisibility = false;
    passwordConfirmVisibility = false;
  }

  @override
  void dispose() {
    nameOrDisplayFocusNode?.dispose();
    nameOrDisplayTextController?.dispose();

    phoneInputFocusNode?.dispose();
    phoneInputTextController?.dispose();

    passwordFocusNode?.dispose();
    passwordTextController?.dispose();

    passwordConfirmFocusNode?.dispose();
    passwordConfirmTextController?.dispose();
  }
}
