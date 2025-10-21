import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'edit_business_profile_widget.dart' show EditBusinessProfileWidget;
import 'package:flutter/material.dart';

class EditBusinessProfileModel
    extends FlutterFlowModel<EditBusinessProfileWidget> {
  ///  Local state fields for this page.

  String? newProfilePhoto;

  String? newBackgroundMedia;

  bool isProfilePhotoChanged = false;

  bool isBackgroundMediaChanged = false;

  bool isBusinessNameChanged = false;

  bool isUsernameChanged = false;

  bool isDescriptionChanged = false;

  bool isUsernameTaken = false;

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Firestore Query - Query a collection] action in Button widget.
  List<FeedRecord>? currentUserAllBuzz;
  bool isDataUploading_uploadData81q = false;
  FFUploadedFile uploadedLocalFile_uploadData81q =
      FFUploadedFile(bytes: Uint8List.fromList([]));
  String uploadedFileUrl_uploadData81q = '';

  bool isDataUploading_uploadData1l9 = false;
  FFUploadedFile uploadedLocalFile_uploadData1l9 =
      FFUploadedFile(bytes: Uint8List.fromList([]));
  String uploadedFileUrl_uploadData1l9 = '';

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
  }
}
