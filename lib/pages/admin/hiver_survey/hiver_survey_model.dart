import '/flutter_flow/flutter_flow_util.dart';
import 'hiver_survey_widget.dart' show HiverSurveyWidget;
import 'package:flutter/material.dart';

class HiverSurveyModel extends FlutterFlowModel<HiverSurveyWidget> {
  ///  Local state fields for this component.

  int? currentQuestion = 1;

  List<String> businessContactInfo = [];
  void addToBusinessContactInfo(String item) => businessContactInfo.add(item);
  void removeFromBusinessContactInfo(String item) =>
      businessContactInfo.remove(item);
  void removeAtIndexFromBusinessContactInfo(int index) =>
      businessContactInfo.removeAt(index);
  void insertAtIndexInBusinessContactInfo(int index, String item) =>
      businessContactInfo.insert(index, item);
  void updateBusinessContactInfoAtIndex(int index, Function(String) updateFn) =>
      businessContactInfo[index] = updateFn(businessContactInfo[index]);

  int index = 0;

  ///  State fields for stateful widgets in this component.

  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode1;
  TextEditingController? textController1;
  String? Function(BuildContext, String?)? textController1Validator;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode2;
  TextEditingController? textController2;
  String? Function(BuildContext, String?)? textController2Validator;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode3;
  TextEditingController? textController3;
  String? Function(BuildContext, String?)? textController3Validator;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode4;
  TextEditingController? textController4;
  String? Function(BuildContext, String?)? textController4Validator;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode5;
  TextEditingController? textController5;
  String? Function(BuildContext, String?)? textController5Validator;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode6;
  TextEditingController? textController6;
  String? Function(BuildContext, String?)? textController6Validator;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    textFieldFocusNode1?.dispose();
    textController1?.dispose();

    textFieldFocusNode2?.dispose();
    textController2?.dispose();

    textFieldFocusNode3?.dispose();
    textController3?.dispose();

    textFieldFocusNode4?.dispose();
    textController4?.dispose();

    textFieldFocusNode5?.dispose();
    textController5?.dispose();

    textFieldFocusNode6?.dispose();
    textController6?.dispose();
  }
}
