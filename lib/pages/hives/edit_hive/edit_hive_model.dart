import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import '/index.dart';
import 'edit_hive_widget.dart' show EditHiveWidget;
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';

class EditHiveModel extends FlutterFlowModel<EditHiveWidget> {
  ///  Local state fields for this page.

  List<String> photosPageState = [];
  void addToPhotosPageState(String item) => photosPageState.add(item);
  void removeFromPhotosPageState(String item) => photosPageState.remove(item);
  void removeAtIndexFromPhotosPageState(int index) =>
      photosPageState.removeAt(index);
  void insertAtIndexInPhotosPageState(int index, String item) =>
      photosPageState.insert(index, item);
  void updatePhotosPageStateAtIndex(int index, Function(String) updateFn) =>
      photosPageState[index] = updateFn(photosPageState[index]);

  String? hiveName;

  String? aboutHive;

  String? hiveAddress;

  String? customLocation;

  bool isCustomLocation = false;

  bool isProtected = false;

  DateTime? startDateTime;

  DateTime? endDateTime;

  String? recurs;

  String? hiveType;

  String? hiveVisibility;

  bool isPrivate = true;

  List<DocumentReference> privateList = [];
  void addToPrivateList(DocumentReference item) => privateList.add(item);
  void removeFromPrivateList(DocumentReference item) =>
      privateList.remove(item);
  void removeAtIndexFromPrivateList(int index) => privateList.removeAt(index);
  void insertAtIndexInPrivateList(int index, DocumentReference item) =>
      privateList.insert(index, item);
  void updatePrivateListAtIndex(
          int index, Function(DocumentReference) updateFn) =>
      privateList[index] = updateFn(privateList[index]);

  bool isValidEndTime = true;

  List<String> linkInfo = [];
  void addToLinkInfo(String item) => linkInfo.add(item);
  void removeFromLinkInfo(String item) => linkInfo.remove(item);
  void removeAtIndexFromLinkInfo(int index) => linkInfo.removeAt(index);
  void insertAtIndexInLinkInfo(int index, String item) =>
      linkInfo.insert(index, item);
  void updateLinkInfoAtIndex(int index, Function(String) updateFn) =>
      linkInfo[index] = updateFn(linkInfo[index]);

  bool isDataLoaded = false;

  ///  State fields for stateful widgets in this page.

  final formKey2 = GlobalKey<FormState>();
  final formKey1 = GlobalKey<FormState>();
  // Stores action output result for [Backend Call - Read Document] action in editHive widget.
  HivesRecord? hive;
  // State field(s) for Carousel widget.
  CarouselSliderController? carouselController;
  int carouselCurrentIndex = 1;

  bool isDataUploading_uploadDataBe8 = false;
  List<FFUploadedFile> uploadedLocalFiles_uploadDataBe8 = [];
  List<String> uploadedFileUrls_uploadDataBe8 = [];

  // State field(s) for HiveName widget.
  FocusNode? hiveNameFocusNode;
  TextEditingController? hiveNameTextController;
  String? Function(BuildContext, String?)? hiveNameTextControllerValidator;
  String? _hiveNameTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Hive Name is required';
    }

    return null;
  }

  // State field(s) for AboutHive widget.
  FocusNode? aboutHiveFocusNode;
  TextEditingController? aboutHiveTextController;
  String? Function(BuildContext, String?)? aboutHiveTextControllerValidator;
  String? _aboutHiveTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'About Hive is required';
    }

    return null;
  }

  // State field(s) for PlacePicker widget.
  FFPlace placePickerValue = FFPlace();
  // State field(s) for CustomLocation widget.
  FocusNode? customLocationFocusNode;
  TextEditingController? customLocationTextController;
  String? Function(BuildContext, String?)?
      customLocationTextControllerValidator;
  String? _customLocationTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Custom Location is required';
    }

    return null;
  }

  // State field(s) for CustomLocationSwitch widget.
  bool? customLocationSwitchValue;
  // State field(s) for ProtectHiveLocationSwitch widget.
  bool? protectHiveLocationSwitchValue;
  DateTime? datePicked1;
  DateTime? datePicked2;
  DateTime? datePicked3;
  DateTime? datePicked4;
  // State field(s) for RecurringDropDown widget.
  String? recurringDropDownValue;
  FormFieldController<String>? recurringDropDownValueController;
  // Stores action output result for [Bottom Sheet - addLink] action in Button widget.
  List<String>? userLinkInfo;
  // Stores action output result for [Bottom Sheet - addLink] action in Button widget.
  List<String>? userLinkInfoUpdated;
  // State field(s) for CategoryChoiceChips widget.
  FormFieldController<List<String>>? categoryChoiceChipsValueController;
  String? get categoryChoiceChipsValue =>
      categoryChoiceChipsValueController?.value?.firstOrNull;
  set categoryChoiceChipsValue(String? val) =>
      categoryChoiceChipsValueController?.value = val != null ? [val] : [];
  // State field(s) for VisibilityChoiceChips widget.
  FormFieldController<List<String>>? visibilityChoiceChipsValueController;
  String? get visibilityChoiceChipsValue =>
      visibilityChoiceChipsValueController?.value?.firstOrNull;
  set visibilityChoiceChipsValue(String? val) =>
      visibilityChoiceChipsValueController?.value = val != null ? [val] : [];
  // Stores action output result for [Bottom Sheet - addConnections] action in Button widget.
  List<DocumentReference>? selectedConnections;
  // Stores action output result for [Custom Action - generateGeohash] action in Button widget.
  String? newGeoHash;

  @override
  void initState(BuildContext context) {
    hiveNameTextControllerValidator = _hiveNameTextControllerValidator;
    aboutHiveTextControllerValidator = _aboutHiveTextControllerValidator;
    customLocationTextControllerValidator =
        _customLocationTextControllerValidator;
  }

  @override
  void dispose() {
    hiveNameFocusNode?.dispose();
    hiveNameTextController?.dispose();

    aboutHiveFocusNode?.dispose();
    aboutHiveTextController?.dispose();

    customLocationFocusNode?.dispose();
    customLocationTextController?.dispose();
  }
}
