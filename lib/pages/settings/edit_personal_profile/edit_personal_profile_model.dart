import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'edit_personal_profile_widget.dart' show EditPersonalProfileWidget;
import 'package:flutter/material.dart';

class EditPersonalProfileModel
    extends FlutterFlowModel<EditPersonalProfileWidget> {
  ///  Local state fields for this page.

  String? photoUrl;

  bool changePic = false;

  double? saveButtonDelay = 50.0;

  bool changeName = false;

  bool changeUsername = false;

  bool changeBio = false;

  bool changeLocation = false;

  bool changeLink = false;

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Firestore Query - Query a collection] action in Button widget.
  UsernamesRecord? existingUsername;
  // Stores action output result for [Firestore Query - Query a collection] action in Button widget.
  List<FeedRecord>? currentUserAllBuzz;
  // Stores action output result for [Firestore Query - Query a collection] action in Button widget.
  List<FeedRecord>? currentUserAllBuzz1;
  bool isDataUploading_uploadDataTty = false;
  FFUploadedFile uploadedLocalFile_uploadDataTty =
      FFUploadedFile(bytes: Uint8List.fromList([]));
  String uploadedFileUrl_uploadDataTty = '';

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
  }
}
