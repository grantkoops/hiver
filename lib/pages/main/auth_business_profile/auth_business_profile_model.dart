import '/components/reusable/nav_bar/nav_bar_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'auth_business_profile_widget.dart' show AuthBusinessProfileWidget;
import 'package:flutter/material.dart';

class AuthBusinessProfileModel
    extends FlutterFlowModel<AuthBusinessProfileWidget> {
  ///  Local state fields for this page.

  String? businessHours;

  ///  State fields for stateful widgets in this page.

  bool isDataUploading_uploadDataBr9 = false;
  List<FFUploadedFile> uploadedLocalFiles_uploadDataBr9 = [];
  List<String> uploadedFileUrls_uploadDataBr9 = [];

  // Model for navBar component.
  late NavBarModel navBarModel;

  @override
  void initState(BuildContext context) {
    navBarModel = createModel(context, () => NavBarModel());
  }

  @override
  void dispose() {
    navBarModel.dispose();
  }
}
