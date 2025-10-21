import '/backend/backend.dart';
import '/components/reusable/nav_bar/nav_bar_widget.dart';
import '/flutter_flow/flutter_flow_google_map.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'explore_widget.dart' show ExploreWidget;
import 'package:flutter/material.dart';

class ExploreModel extends FlutterFlowModel<ExploreWidget> {
  ///  Local state fields for this page.

  List<HivesRecord> hivesInRadius = [];
  void addToHivesInRadius(HivesRecord item) => hivesInRadius.add(item);
  void removeFromHivesInRadius(HivesRecord item) => hivesInRadius.remove(item);
  void removeAtIndexFromHivesInRadius(int index) =>
      hivesInRadius.removeAt(index);
  void insertAtIndexInHivesInRadius(int index, HivesRecord item) =>
      hivesInRadius.insert(index, item);
  void updateHivesInRadiusAtIndex(int index, Function(HivesRecord) updateFn) =>
      hivesInRadius[index] = updateFn(hivesInRadius[index]);

  String emptyString = '\' \'';

  List<HivesRecord> allowedHives = [];
  void addToAllowedHives(HivesRecord item) => allowedHives.add(item);
  void removeFromAllowedHives(HivesRecord item) => allowedHives.remove(item);
  void removeAtIndexFromAllowedHives(int index) => allowedHives.removeAt(index);
  void insertAtIndexInAllowedHives(int index, HivesRecord item) =>
      allowedHives.insert(index, item);
  void updateAllowedHivesAtIndex(int index, Function(HivesRecord) updateFn) =>
      allowedHives[index] = updateFn(allowedHives[index]);

  List<HivesRecord> allowedActiveHives = [];
  void addToAllowedActiveHives(HivesRecord item) =>
      allowedActiveHives.add(item);
  void removeFromAllowedActiveHives(HivesRecord item) =>
      allowedActiveHives.remove(item);
  void removeAtIndexFromAllowedActiveHives(int index) =>
      allowedActiveHives.removeAt(index);
  void insertAtIndexInAllowedActiveHives(int index, HivesRecord item) =>
      allowedActiveHives.insert(index, item);
  void updateAllowedActiveHivesAtIndex(
          int index, Function(HivesRecord) updateFn) =>
      allowedActiveHives[index] = updateFn(allowedActiveHives[index]);

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Firestore Query - Query a collection] action in explore widget.
  List<HivesRecord>? pageQueryHives;
  // State field(s) for GoogleMap widget.
  LatLng? googleMapsCenter;
  final googleMapsController = Completer<GoogleMapController>();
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
