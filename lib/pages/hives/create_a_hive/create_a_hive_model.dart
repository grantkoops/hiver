import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import '/index.dart';
import 'create_a_hive_widget.dart' show CreateAHiveWidget;
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';

class CreateAHiveModel extends FlutterFlowModel<CreateAHiveWidget> {
  ///  Local state fields for this page.

  List<DocumentReference> privateHiveList = [];
  void addToPrivateHiveList(DocumentReference item) =>
      privateHiveList.add(item);
  void removeFromPrivateHiveList(DocumentReference item) =>
      privateHiveList.remove(item);
  void removeAtIndexFromPrivateHiveList(int index) =>
      privateHiveList.removeAt(index);
  void insertAtIndexInPrivateHiveList(int index, DocumentReference item) =>
      privateHiveList.insert(index, item);
  void updatePrivateHiveListAtIndex(
          int index, Function(DocumentReference) updateFn) =>
      privateHiveList[index] = updateFn(privateHiveList[index]);

  List<String> hivePhotos = [];
  void addToHivePhotos(String item) => hivePhotos.add(item);
  void removeFromHivePhotos(String item) => hivePhotos.remove(item);
  void removeAtIndexFromHivePhotos(int index) => hivePhotos.removeAt(index);
  void insertAtIndexInHivePhotos(int index, String item) =>
      hivePhotos.insert(index, item);
  void updateHivePhotosAtIndex(int index, Function(String) updateFn) =>
      hivePhotos[index] = updateFn(hivePhotos[index]);

  List<String> linkInfo = [];
  void addToLinkInfo(String item) => linkInfo.add(item);
  void removeFromLinkInfo(String item) => linkInfo.remove(item);
  void removeAtIndexFromLinkInfo(int index) => linkInfo.removeAt(index);
  void insertAtIndexInLinkInfo(int index, String item) =>
      linkInfo.insert(index, item);
  void updateLinkInfoAtIndex(int index, Function(String) updateFn) =>
      linkInfo[index] = updateFn(linkInfo[index]);

  DateTime? startDateTime;

  DateTime? endDateTime;

  bool isValidEndTime = true;

  List<DocumentReference> privateGroupList = [];
  void addToPrivateGroupList(DocumentReference item) =>
      privateGroupList.add(item);
  void removeFromPrivateGroupList(DocumentReference item) =>
      privateGroupList.remove(item);
  void removeAtIndexFromPrivateGroupList(int index) =>
      privateGroupList.removeAt(index);
  void insertAtIndexInPrivateGroupList(int index, DocumentReference item) =>
      privateGroupList.insert(index, item);
  void updatePrivateGroupListAtIndex(
          int index, Function(DocumentReference) updateFn) =>
      privateGroupList[index] = updateFn(privateGroupList[index]);

  ///  State fields for stateful widgets in this page.

  final formKey2 = GlobalKey<FormState>();
  final formKey3 = GlobalKey<FormState>();
  final formKey1 = GlobalKey<FormState>();
  // State field(s) for Carousel widget.
  CarouselSliderController? carouselController;
  int carouselCurrentIndex = 1;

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
  // State field(s) for Switch widget.
  bool? switchValue;
  // Stores action output result for [Bottom Sheet - addConnections] action in Button widget.
  List<DocumentReference>? selectedConnections;
  // Stores action output result for [Bottom Sheet - addGroups] action in Button widget.
  List<DocumentReference>? selectedGroups;
  // Stores action output result for [Backend Call - Read Document] action in Button widget.
  HiveChatRecord? readHiveChat;
  // Stores action output result for [Backend Call - Read Document] action in Button widget.
  UsersRecord? chatOtherUserDoc;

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

  /// Action blocks.
  Future placePicker(BuildContext context) async {}
}
