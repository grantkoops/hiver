import '/flutter_flow/flutter_flow_google_map.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'b_business_location_widget.dart' show BBusinessLocationWidget;
import 'package:flutter/material.dart';

class BBusinessLocationModel extends FlutterFlowModel<BBusinessLocationWidget> {
  ///  Local state fields for this page.

  LatLng? mapCenter;

  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // State field(s) for GoogleMap widget.
  LatLng? googleMapsCenter;
  final googleMapsController = Completer<GoogleMapController>();
  // State field(s) for PlacePicker widget.
  FFPlace placePickerValue = FFPlace();

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}

  /// Action blocks.
  Future googleMapCenter(BuildContext context) async {
    logFirebaseEvent('googleMapCenter_update_page_state');
    mapCenter = placePickerValue.latLng;
    logFirebaseEvent('googleMapCenter_navigate_to');

    context.pushNamed(BBusinessLocationWidget.routeName);
  }
}
