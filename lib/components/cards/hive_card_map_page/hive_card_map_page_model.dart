import '/flutter_flow/flutter_flow_util.dart';
import 'hive_card_map_page_widget.dart' show HiveCardMapPageWidget;
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';

class HiveCardMapPageModel extends FlutterFlowModel<HiveCardMapPageWidget> {
  ///  Local state fields for this component.

  int? currentImageIndex = 0;

  int? hiveDistance;

  ///  State fields for stateful widgets in this component.

  // Stores action output result for [Custom Action - calculateDistance] action in hiveCardMapPage widget.
  int? distance;
  // State field(s) for Carousel widget.
  CarouselSliderController? carouselController;
  int carouselCurrentIndex = 0;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
