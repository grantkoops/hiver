import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'hive_card_widget.dart' show HiveCardWidget;
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';

class HiveCardModel extends FlutterFlowModel<HiveCardWidget> {
  ///  Local state fields for this component.

  int? currentImageIndex = 0;

  List<UsersRecord> hiveRSVPdocs = [];
  void addToHiveRSVPdocs(UsersRecord item) => hiveRSVPdocs.add(item);
  void removeFromHiveRSVPdocs(UsersRecord item) => hiveRSVPdocs.remove(item);
  void removeAtIndexFromHiveRSVPdocs(int index) => hiveRSVPdocs.removeAt(index);
  void insertAtIndexInHiveRSVPdocs(int index, UsersRecord item) =>
      hiveRSVPdocs.insert(index, item);
  void updateHiveRSVPdocsAtIndex(int index, Function(UsersRecord) updateFn) =>
      hiveRSVPdocs[index] = updateFn(hiveRSVPdocs[index]);

  ///  State fields for stateful widgets in this component.

  // Stores action output result for [Backend Call - Read Document] action in hiveCard widget.
  HivesRecord? readDoc;
  // State field(s) for Carousel widget.
  CarouselSliderController? carouselController;
  int carouselCurrentIndex = 0;

  // Stores action output result for [Firestore Query - Query a collection] action in Row widget.
  List<UsersRecord>? initialRSVPUsers;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
