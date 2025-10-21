import '/flutter_flow/flutter_flow_util.dart';
import 'feed_carousel_widget.dart' show FeedCarouselWidget;
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';

class FeedCarouselModel extends FlutterFlowModel<FeedCarouselWidget> {
  ///  Local state fields for this component.

  int currentIndex = 0;

  ///  State fields for stateful widgets in this component.

  // State field(s) for Carousel widget.
  CarouselSliderController? carouselController;
  int carouselCurrentIndex = 0;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
