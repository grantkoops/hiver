import '/flutter_flow/flutter_flow_util.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'feed_carousel_model.dart';
export 'feed_carousel_model.dart';

class FeedCarouselWidget extends StatefulWidget {
  const FeedCarouselWidget({
    super.key,
    required this.imageList,
  });

  final List<String>? imageList;

  @override
  State<FeedCarouselWidget> createState() => _FeedCarouselWidgetState();
}

class _FeedCarouselWidgetState extends State<FeedCarouselWidget> {
  late FeedCarouselModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => FeedCarouselModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: MediaQuery.sizeOf(context).width * 1.0,
      height: 500.0,
      decoration: BoxDecoration(
        color: Colors.transparent,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.max,
        children: [
          Expanded(
            child: Builder(
              builder: (context) {
                final image = widget.imageList!.toList();

                return CarouselSlider.builder(
                  itemCount: image.length,
                  itemBuilder: (context, imageIndex, _) {
                    final imageItem = image[imageIndex];
                    return Image.network(
                      imageItem,
                      fit: BoxFit.cover,
                    );
                  },
                  carouselController: _model.carouselController ??=
                      CarouselSliderController(),
                  options: CarouselOptions(
                    initialPage: max(0, min(0, image.length - 1)),
                    viewportFraction: 1.0,
                    disableCenter: true,
                    enlargeCenterPage: false,
                    enlargeFactor: 0.0,
                    enableInfiniteScroll: false,
                    scrollDirection: Axis.horizontal,
                    autoPlay: false,
                    onPageChanged: (index, _) async {
                      _model.carouselCurrentIndex = index;
                      logFirebaseEvent(
                          'FEED_CAROUSEL_Carousel_8qrhifjz_ON_WIDGE');
                      logFirebaseEvent('Carousel_update_component_state');
                      _model.currentIndex = _model.carouselCurrentIndex;
                      safeSetState(() {});
                    },
                  ),
                );
              },
            ),
          ),
          if (widget.imageList!.length > 1)
            Builder(
              builder: (context) {
                final currentPhoto = widget.imageList!.toList();

                return Row(
                  mainAxisSize: MainAxisSize.max,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children:
                      List.generate(currentPhoto.length, (currentPhotoIndex) {
                    final currentPhotoItem = currentPhoto[currentPhotoIndex];
                    return Container(
                      width: 6.0,
                      height: 6.0,
                      decoration: BoxDecoration(
                        color: _model.currentIndex == currentPhotoIndex
                            ? FlutterFlowTheme.of(context).primary
                            : FlutterFlowTheme.of(context).accent1,
                        shape: BoxShape.circle,
                      ),
                    );
                  }).divide(SizedBox(width: 4.0)),
                );
              },
            ),
        ].divide(SizedBox(height: 5.0)).addToEnd(SizedBox(height: 5.0)),
      ),
    );
  }
}
