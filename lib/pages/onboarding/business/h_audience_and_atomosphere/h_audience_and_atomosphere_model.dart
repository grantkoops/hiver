import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'h_audience_and_atomosphere_widget.dart'
    show HAudienceAndAtomosphereWidget;
import 'package:flutter/material.dart';

class HAudienceAndAtomosphereModel
    extends FlutterFlowModel<HAudienceAndAtomosphereWidget> {
  ///  Local state fields for this page.

  List<String> audienceTypes = [
    'Everyone',
    'Kid-Friendly',
    'Pet-Friendly',
    'Family-Friendly',
    'Local Hangout',
    'Adults Only (18+)',
    'Adults Only (21+)',
    'Seniors',
    'Young Adults',
    'Tourists',
    'Members Only',
    'Professionals',
    'Creatives'
  ];
  void addToAudienceTypes(String item) => audienceTypes.add(item);
  void removeFromAudienceTypes(String item) => audienceTypes.remove(item);
  void removeAtIndexFromAudienceTypes(int index) =>
      audienceTypes.removeAt(index);
  void insertAtIndexInAudienceTypes(int index, String item) =>
      audienceTypes.insert(index, item);
  void updateAudienceTypesAtIndex(int index, Function(String) updateFn) =>
      audienceTypes[index] = updateFn(audienceTypes[index]);

  List<String> selectedAtmosphereTypes = [];
  void addToSelectedAtmosphereTypes(String item) =>
      selectedAtmosphereTypes.add(item);
  void removeFromSelectedAtmosphereTypes(String item) =>
      selectedAtmosphereTypes.remove(item);
  void removeAtIndexFromSelectedAtmosphereTypes(int index) =>
      selectedAtmosphereTypes.removeAt(index);
  void insertAtIndexInSelectedAtmosphereTypes(int index, String item) =>
      selectedAtmosphereTypes.insert(index, item);
  void updateSelectedAtmosphereTypesAtIndex(
          int index, Function(String) updateFn) =>
      selectedAtmosphereTypes[index] = updateFn(selectedAtmosphereTypes[index]);

  List<String> selectedAudienceTypes = [];
  void addToSelectedAudienceTypes(String item) =>
      selectedAudienceTypes.add(item);
  void removeFromSelectedAudienceTypes(String item) =>
      selectedAudienceTypes.remove(item);
  void removeAtIndexFromSelectedAudienceTypes(int index) =>
      selectedAudienceTypes.removeAt(index);
  void insertAtIndexInSelectedAudienceTypes(int index, String item) =>
      selectedAudienceTypes.insert(index, item);
  void updateSelectedAudienceTypesAtIndex(
          int index, Function(String) updateFn) =>
      selectedAudienceTypes[index] = updateFn(selectedAudienceTypes[index]);

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
