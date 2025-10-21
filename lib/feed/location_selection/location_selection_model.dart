import '/backend/backend.dart';
import '/backend/schema/structs/index.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'location_selection_widget.dart' show LocationSelectionWidget;
import 'package:flutter/material.dart';

class LocationSelectionModel extends FlutterFlowModel<LocationSelectionWidget> {
  ///  Local state fields for this component.

  bool mapSelected = true;

  bool customSelected = true;

  LocationStruct? location;
  void updateLocationStruct(Function(LocationStruct) updateFn) {
    updateFn(location ??= LocationStruct());
  }

  ///  State fields for stateful widgets in this component.

  final formKey2 = GlobalKey<FormState>();
  final formKey1 = GlobalKey<FormState>();
  // State field(s) for PlacePicker widget.
  FFPlace placePickerValue = FFPlace();
  // State field(s) for CustomLoc widget.
  FocusNode? customLocFocusNode;
  TextEditingController? customLocTextController;
  String? Function(BuildContext, String?)? customLocTextControllerValidator;
  String? _customLocTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Custom Location is required';
    }

    return null;
  }

  @override
  void initState(BuildContext context) {
    customLocTextControllerValidator = _customLocTextControllerValidator;
  }

  @override
  void dispose() {
    customLocFocusNode?.dispose();
    customLocTextController?.dispose();
  }

  /// Action blocks.
  Future updateLocation(BuildContext context) async {
    logFirebaseEvent('updateLocation_update_component_state');
    updateLocationStruct(
      (e) => e..map = placePickerValue.latLng,
    );
  }
}
