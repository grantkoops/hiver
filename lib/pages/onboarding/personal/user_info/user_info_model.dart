import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import '/index.dart';
import 'user_info_widget.dart' show UserInfoWidget;
import 'package:flutter/material.dart';

class UserInfoModel extends FlutterFlowModel<UserInfoWidget> {
  ///  Local state fields for this page.
  /// Gender Button to indicate which one has been selected
  String selectedGender = '';

  ///  State fields for stateful widgets in this page.

  // State field(s) for MonthDropDown widget.
  String? monthDropDownValue;
  FormFieldController<String>? monthDropDownValueController;
  // State field(s) for DayDropDown widget.
  String? dayDropDownValue;
  FormFieldController<String>? dayDropDownValueController;
  // State field(s) for YearDropDown widget.
  String? yearDropDownValue;
  FormFieldController<String>? yearDropDownValueController;
  // State field(s) for phoneInput widget.
  FocusNode? phoneInputFocusNode;
  TextEditingController? phoneInputTextController;
  String? Function(BuildContext, String?)? phoneInputTextControllerValidator;
  // Stores action output result for [Custom Action - dateStringtoDatetime] action in Button widget.
  DateTime? birthdayDatetime;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    phoneInputFocusNode?.dispose();
    phoneInputTextController?.dispose();
  }
}
