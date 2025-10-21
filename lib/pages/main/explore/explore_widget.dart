import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/components/cards/hive_card_map_page/hive_card_map_page_widget.dart';
import '/components/reusable/nav_bar/nav_bar_widget.dart';
import '/flutter_flow/flutter_flow_google_map.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'explore_model.dart';
export 'explore_model.dart';

class ExploreWidget extends StatefulWidget {
  const ExploreWidget({super.key});

  static String routeName = 'explore';
  static String routePath = '/explore';

  @override
  State<ExploreWidget> createState() => _ExploreWidgetState();
}

class _ExploreWidgetState extends State<ExploreWidget> {
  late ExploreModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();
  LatLng? currentUserLocationValue;

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ExploreModel());

    logFirebaseEvent('screen_view', parameters: {'screen_name': 'explore'});
    // On page load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      logFirebaseEvent('EXPLORE_PAGE_explore_ON_INIT_STATE');
      logFirebaseEvent('explore_update_page_state');
      _model.allowedHives = [];
      _model.allowedActiveHives = [];
      safeSetState(() {});
      logFirebaseEvent('explore_firestore_query');
      _model.pageQueryHives = await queryHivesRecordOnce(
        queryBuilder: (hivesRecord) => hivesRecord
            .where(
              'formattedAddress',
              isGreaterThanOrEqualTo: _model.emptyString,
            )
            .where(
              'private',
              isEqualTo: false,
            )
            .where(
              'isProtected',
              isEqualTo: false,
            ),
      );
      for (int loop1Index = 0;
          loop1Index < _model.pageQueryHives!.length;
          loop1Index++) {
        final currentLoop1Item = _model.pageQueryHives![loop1Index];
        if ((currentLoop1Item.visibility == 'Everyone') ||
            ((currentLoop1Item.visibility == 'Friends') &&
                (currentUserDocument?.connections.toList() ?? [])
                    .contains(currentLoop1Item.postUser)) ||
            ((currentLoop1Item.visibility == 'Private') &&
                currentLoop1Item.privateList.contains(currentUserReference))) {
          logFirebaseEvent('explore_update_page_state');
          _model.addToAllowedHives(currentLoop1Item);
          safeSetState(() {});
          if (currentLoop1Item.endDateTime! >= getCurrentTimestamp) {
            logFirebaseEvent('explore_update_page_state');
            _model.addToAllowedActiveHives(currentLoop1Item);
            safeSetState(() {});
          }
        }
      }
    });

    getCurrentUserLocation(defaultLocation: LatLng(0.0, 0.0), cached: true)
        .then((loc) => safeSetState(() => currentUserLocationValue = loc));
    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (currentUserLocationValue == null) {
      return Container(
        color: FlutterFlowTheme.of(context).primaryBackground,
        child: Center(
          child: SizedBox(
            width: 100.0,
            height: 100.0,
            child: SpinKitCircle(
              color: FlutterFlowTheme.of(context).primary,
              size: 100.0,
            ),
          ),
        ),
      );
    }

    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        key: scaffoldKey,
        resizeToAvoidBottomInset: false,
        backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
        body: Align(
          alignment: AlignmentDirectional(0.0, 0.0),
          child: Container(
            width: MediaQuery.sizeOf(context).width * 1.0,
            height: MediaQuery.sizeOf(context).height * 1.0,
            constraints: BoxConstraints(
              maxWidth: 430.0,
            ),
            decoration: BoxDecoration(
              color: FlutterFlowTheme.of(context).secondaryBackground,
            ),
            child: Stack(
              children: [
                Align(
                  alignment: AlignmentDirectional(0.0, 0.0),
                  child: Container(
                    decoration: BoxDecoration(),
                    child: Visibility(
                      visible: currentUserLocationValue != null,
                      child: FlutterFlowGoogleMap(
                        controller: _model.googleMapsController,
                        onCameraIdle: (latLng) => safeSetState(
                            () => _model.googleMapsCenter = latLng),
                        initialLocation: _model.googleMapsCenter ??=
                            currentUserLocationValue!,
                        markers: _model.allowedActiveHives
                            .map(
                              (marker) => FlutterFlowMarker(
                                marker.reference.path,
                                marker.location!,
                                () async {
                                  logFirebaseEvent(
                                      'EXPLORE_GoogleMap_7bjnvpro_ON_MARKER_TAP');
                                  logFirebaseEvent('GoogleMap_bottom_sheet');
                                  await showModalBottomSheet(
                                    isScrollControlled: true,
                                    backgroundColor: Colors.transparent,
                                    useSafeArea: true,
                                    context: context,
                                    builder: (context) {
                                      return GestureDetector(
                                        onTap: () {
                                          FocusScope.of(context).unfocus();
                                          FocusManager.instance.primaryFocus
                                              ?.unfocus();
                                        },
                                        child: Padding(
                                          padding:
                                              MediaQuery.viewInsetsOf(context),
                                          child: HiveCardMapPageWidget(
                                            hiveTitle: marker.postTitle,
                                            hiveDate: marker.startDateTime!,
                                            hiveType: marker.hiveType,
                                            hiveImages: marker.postPhotos,
                                            hiveDescription:
                                                marker.postDescription,
                                            hiveLocation:
                                                marker.formattedAddress,
                                            hostReference: marker.postUser!,
                                            hiveReference: marker.reference,
                                            hiveLatLng: marker.location!,
                                          ),
                                        ),
                                      );
                                    },
                                  ).then((value) => safeSetState(() {}));
                                },
                              ),
                            )
                            .toList(),
                        markerColor: GoogleMarkerColor.violet,
                        markerImage: MarkerImage(
                          imagePath: 'assets/images/Hiver_Map_Pin.png',
                          isAssetImage: true,
                          size: 30.0 ?? 20,
                        ),
                        mapType: MapType.normal,
                        style: GoogleMapStyle.dark,
                        initialZoom: 14.0,
                        allowInteraction: true,
                        allowZoom: true,
                        showZoomControls: false,
                        showLocation: currentUserLocationValue != null,
                        showCompass: false,
                        showMapToolbar: false,
                        showTraffic: false,
                        centerMapOnMarkerTap: true,
                      ),
                    ),
                  ),
                ),
                Align(
                  alignment: AlignmentDirectional(0.0, 1.0),
                  child: wrapWithModel(
                    model: _model.navBarModel,
                    updateCallback: () => safeSetState(() {}),
                    child: NavBarWidget(),
                  ),
                ),
                Align(
                  alignment: AlignmentDirectional(1.0, 0.0),
                  child: InkWell(
                    splashColor: Colors.transparent,
                    focusColor: Colors.transparent,
                    hoverColor: Colors.transparent,
                    highlightColor: Colors.transparent,
                    onTap: () async {
                      logFirebaseEvent(
                          'EXPLORE_PAGE_Container_a0gok9kc_ON_TAP');
                      logFirebaseEvent('Container_navigate_to');

                      context.pushNamed(HiverMapSearchPageWidget.routeName);
                    },
                    child: Container(
                      width: 20.0,
                      height: 70.0,
                      decoration: BoxDecoration(
                        color: Color(0x8BFBAE17),
                        borderRadius: BorderRadius.only(
                          bottomLeft: Radius.circular(15.0),
                          bottomRight: Radius.circular(0.0),
                          topLeft: Radius.circular(15.0),
                          topRight: Radius.circular(0.0),
                        ),
                      ),
                      child: GestureDetector(
                        onTap: () async {
                          logFirebaseEvent('EXPLORE_PAGE_Icon_e1vz3hs2_ON_TAP');
                          logFirebaseEvent('Icon_navigate_to');

                          context.pushNamed(
                            HiverMapSearchPageWidget.routeName,
                            extra: <String, dynamic>{
                              kTransitionInfoKey: TransitionInfo(
                                hasTransition: true,
                                transitionType: PageTransitionType.rightToLeft,
                              ),
                            },
                          );
                        },
                        onHorizontalDragStart: (details) async {
                          logFirebaseEvent(
                              'EXPLORE_Icon_e1vz3hs2_ON_HORIZONTAL_DRAG');
                          logFirebaseEvent('Icon_navigate_to');

                          context.pushNamed(
                            HiverMapSearchPageWidget.routeName,
                            extra: <String, dynamic>{
                              kTransitionInfoKey: TransitionInfo(
                                hasTransition: true,
                                transitionType: PageTransitionType.rightToLeft,
                              ),
                            },
                          );
                        },
                        child: Icon(
                          Icons.arrow_back_ios_new,
                          color: FlutterFlowTheme.of(context).primary,
                          size: 18.0,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
