import '/auth/firebase_auth/auth_util.dart';
import '/components/show_create_options_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'nav_bar_model.dart';
export 'nav_bar_model.dart';

class NavBarWidget extends StatefulWidget {
  const NavBarWidget({super.key});

  @override
  State<NavBarWidget> createState() => _NavBarWidgetState();
}

class _NavBarWidgetState extends State<NavBarWidget> {
  late NavBarModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => NavBarModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    context.watch<FFAppState>();

    return Align(
      alignment: AlignmentDirectional(0.0, 1.0),
      child: Container(
        height: 100.0,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(0.0),
        ),
        child: Align(
          alignment: AlignmentDirectional(0.0, 1.0),
          child: Column(
            mainAxisSize: MainAxisSize.max,
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Align(
                alignment: AlignmentDirectional(0.0, 1.0),
                child: Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(12.0, 0.0, 12.0, 0.0),
                  child: Container(
                    width: double.infinity,
                    height: 80.0,
                    decoration: BoxDecoration(
                      color: FlutterFlowTheme.of(context).primaryBackground,
                      boxShadow: [
                        BoxShadow(
                          blurRadius: 10.0,
                          color: Color(0x33000000),
                          offset: Offset(
                            0.0,
                            -2.0,
                          ),
                          spreadRadius: 0.0,
                        )
                      ],
                      borderRadius: BorderRadius.circular(30.0),
                      border: Border.all(
                        color: FlutterFlowTheme.of(context).primary,
                        width: 1.0,
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.max,
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        InkWell(
                          splashColor: Colors.transparent,
                          focusColor: Colors.transparent,
                          hoverColor: Colors.transparent,
                          highlightColor: Colors.transparent,
                          onTap: () async {
                            logFirebaseEvent('NAV_BAR_COMP_HomePage_ON_TAP');
                            logFirebaseEvent('HomePage_update_app_state');
                            FFAppState().navBarBoldTracker = 'home';
                            safeSetState(() {});
                            if (FFAppState().currentPage == 'home') {
                              logFirebaseEvent('HomePage_navigate_to');

                              context.pushNamed(HomeCopyWidget.routeName);
                            } else {
                              if ((FFAppState().previousPage == 'home') &&
                                  FFAppState().allowedToNavigateBack) {
                                logFirebaseEvent('HomePage_update_app_state');
                                FFAppState().allowedToNavigateBack = false;
                                FFAppState().previousPage =
                                    FFAppState().currentPage;
                                safeSetState(() {});
                                logFirebaseEvent('HomePage_update_app_state');
                                FFAppState().currentPage = 'home';
                                safeSetState(() {});
                                logFirebaseEvent('HomePage_navigate_back');
                                context.safePop();
                              } else {
                                logFirebaseEvent('HomePage_update_app_state');
                                FFAppState().previousPage =
                                    FFAppState().currentPage;
                                safeSetState(() {});
                                logFirebaseEvent('HomePage_update_app_state');
                                FFAppState().currentPage = 'home';
                                FFAppState().allowedToNavigateBack = true;
                                safeSetState(() {});
                                logFirebaseEvent('HomePage_navigate_to');

                                context.pushNamed(HomeCopyWidget.routeName);
                              }
                            }
                          },
                          child: Column(
                            mainAxisSize: MainAxisSize.max,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Row(
                                mainAxisSize: MainAxisSize.max,
                                children: [
                                  if (FFAppState().navBarBoldTracker != 'home')
                                    Column(
                                      mainAxisSize: MainAxisSize.max,
                                      children: [
                                        Icon(
                                          Icons.home_outlined,
                                          color: FlutterFlowTheme.of(context)
                                              .primary,
                                          size: 24.0,
                                        ),
                                        Text(
                                          'Home',
                                          style: FlutterFlowTheme.of(context)
                                              .labelSmall
                                              .override(
                                                font: GoogleFonts.poppins(
                                                  fontWeight:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .labelSmall
                                                          .fontWeight,
                                                  fontStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .labelSmall
                                                          .fontStyle,
                                                ),
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .primary,
                                                letterSpacing: 0.0,
                                                fontWeight:
                                                    FlutterFlowTheme.of(context)
                                                        .labelSmall
                                                        .fontWeight,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .labelSmall
                                                        .fontStyle,
                                              ),
                                        ),
                                      ].divide(SizedBox(height: 5.0)),
                                    ),
                                  if (FFAppState().navBarBoldTracker == 'home')
                                    Column(
                                      mainAxisSize: MainAxisSize.max,
                                      children: [
                                        Icon(
                                          Icons.home_sharp,
                                          color: FlutterFlowTheme.of(context)
                                              .primary,
                                          size: 25.0,
                                        ),
                                        Text(
                                          'Home',
                                          style: FlutterFlowTheme.of(context)
                                              .labelSmall
                                              .override(
                                                font: GoogleFonts.poppins(
                                                  fontWeight: FontWeight.bold,
                                                  fontStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .labelSmall
                                                          .fontStyle,
                                                ),
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .primary,
                                                letterSpacing: 0.0,
                                                fontWeight: FontWeight.bold,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .labelSmall
                                                        .fontStyle,
                                              ),
                                        ),
                                      ].divide(SizedBox(height: 5.0)),
                                    ),
                                ],
                              ),
                            ].divide(SizedBox(height: 4.0)),
                          ),
                        ),
                        InkWell(
                          splashColor: Colors.transparent,
                          focusColor: Colors.transparent,
                          hoverColor: Colors.transparent,
                          highlightColor: Colors.transparent,
                          onTap: () async {
                            logFirebaseEvent('NAV_BAR_COMP_FeedPage_ON_TAP');
                            logFirebaseEvent('FeedPage_update_app_state');
                            FFAppState().navBarBoldTracker = 'feed';
                            safeSetState(() {});
                            if (FFAppState().currentPage == 'feed') {
                              logFirebaseEvent('FeedPage_navigate_to');

                              context.pushNamed(FeedWidget.routeName);
                            } else {
                              if ((FFAppState().previousPage == 'feed') &&
                                  FFAppState().allowedToNavigateBack) {
                                logFirebaseEvent('FeedPage_update_app_state');
                                FFAppState().allowedToNavigateBack = false;
                                FFAppState().previousPage =
                                    FFAppState().currentPage;
                                safeSetState(() {});
                                logFirebaseEvent('FeedPage_update_app_state');
                                FFAppState().currentPage = 'feed';
                                safeSetState(() {});
                                logFirebaseEvent('FeedPage_navigate_back');
                                context.safePop();
                              } else {
                                logFirebaseEvent('FeedPage_update_app_state');
                                FFAppState().previousPage =
                                    FFAppState().currentPage;
                                safeSetState(() {});
                                logFirebaseEvent('FeedPage_update_app_state');
                                FFAppState().currentPage = 'feed';
                                FFAppState().allowedToNavigateBack = true;
                                safeSetState(() {});
                                logFirebaseEvent('FeedPage_navigate_to');

                                context.pushNamed(FeedWidget.routeName);
                              }
                            }
                          },
                          child: Column(
                            mainAxisSize: MainAxisSize.max,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Row(
                                mainAxisSize: MainAxisSize.max,
                                children: [
                                  if (FFAppState().navBarBoldTracker != 'feed')
                                    Column(
                                      mainAxisSize: MainAxisSize.max,
                                      children: [
                                        ClipRRect(
                                          borderRadius:
                                              BorderRadius.circular(0.0),
                                          child: SvgPicture.asset(
                                            'assets/images/search_(1).svg',
                                            height: 24.0,
                                            fit: BoxFit.contain,
                                          ),
                                        ),
                                        Text(
                                          'Feed',
                                          style: FlutterFlowTheme.of(context)
                                              .labelSmall
                                              .override(
                                                font: GoogleFonts.poppins(
                                                  fontWeight:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .labelSmall
                                                          .fontWeight,
                                                  fontStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .labelSmall
                                                          .fontStyle,
                                                ),
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .primary,
                                                letterSpacing: 0.0,
                                                fontWeight:
                                                    FlutterFlowTheme.of(context)
                                                        .labelSmall
                                                        .fontWeight,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .labelSmall
                                                        .fontStyle,
                                              ),
                                        ),
                                      ].divide(SizedBox(height: 5.0)),
                                    ),
                                  if (FFAppState().navBarBoldTracker == 'feed')
                                    Column(
                                      mainAxisSize: MainAxisSize.max,
                                      children: [
                                        Icon(
                                          FFIcons.ksearchglass,
                                          color: FlutterFlowTheme.of(context)
                                              .primary,
                                          size: 25.0,
                                        ),
                                        Text(
                                          'Feed',
                                          style: FlutterFlowTheme.of(context)
                                              .labelSmall
                                              .override(
                                                font: GoogleFonts.poppins(
                                                  fontWeight: FontWeight.bold,
                                                  fontStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .labelSmall
                                                          .fontStyle,
                                                ),
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .primary,
                                                letterSpacing: 0.0,
                                                fontWeight: FontWeight.bold,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .labelSmall
                                                        .fontStyle,
                                              ),
                                        ),
                                      ].divide(SizedBox(height: 5.0)),
                                    ),
                                ],
                              ),
                            ].divide(SizedBox(height: 4.0)),
                          ),
                        ),
                        InkWell(
                          splashColor: Colors.transparent,
                          focusColor: Colors.transparent,
                          hoverColor: Colors.transparent,
                          highlightColor: Colors.transparent,
                          onTap: () async {
                            logFirebaseEvent('NAV_BAR_COMP_CreatePage_ON_TAP');
                            logFirebaseEvent('CreatePage_bottom_sheet');
                            await showModalBottomSheet(
                              isScrollControlled: true,
                              backgroundColor: Colors.transparent,
                              enableDrag: false,
                              context: context,
                              builder: (context) {
                                return Padding(
                                  padding: MediaQuery.viewInsetsOf(context),
                                  child: ShowCreateOptionsWidget(
                                    isNavBar: true,
                                  ),
                                );
                              },
                            ).then((value) => safeSetState(() {}));
                          },
                          child: Column(
                            mainAxisSize: MainAxisSize.max,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Container(
                                width: 75.0,
                                height: 75.0,
                                decoration: BoxDecoration(
                                  color: Color(0xFFFDDFA2),
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color: FlutterFlowTheme.of(context).primary,
                                    width: 5.0,
                                  ),
                                ),
                                alignment: AlignmentDirectional(0.0, 0.0),
                                child: Align(
                                  alignment: AlignmentDirectional(0.0, 0.0),
                                  child: Icon(
                                    Icons.add,
                                    color: FlutterFlowTheme.of(context)
                                        .secondaryBackground,
                                    size: 30.0,
                                  ),
                                ),
                              ),
                            ].divide(SizedBox(height: 4.0)),
                          ),
                        ),
                        InkWell(
                          splashColor: Colors.transparent,
                          focusColor: Colors.transparent,
                          hoverColor: Colors.transparent,
                          highlightColor: Colors.transparent,
                          onTap: () async {
                            logFirebaseEvent('NAV_BAR_COMP_ExplorePage_ON_TAP');
                            logFirebaseEvent('ExplorePage_update_app_state');
                            FFAppState().navBarBoldTracker = 'explore';
                            safeSetState(() {});
                            if (FFAppState().currentPage == 'explore') {
                              logFirebaseEvent('ExplorePage_navigate_to');

                              context.pushNamed(ExploreWidget.routeName);
                            } else {
                              if ((FFAppState().previousPage == 'explore') &&
                                  FFAppState().allowedToNavigateBack) {
                                logFirebaseEvent(
                                    'ExplorePage_update_app_state');
                                FFAppState().allowedToNavigateBack = false;
                                FFAppState().previousPage =
                                    FFAppState().currentPage;
                                safeSetState(() {});
                                logFirebaseEvent(
                                    'ExplorePage_update_app_state');
                                FFAppState().currentPage = 'explore';
                                safeSetState(() {});
                                logFirebaseEvent('ExplorePage_navigate_back');
                                context.safePop();
                              } else {
                                logFirebaseEvent(
                                    'ExplorePage_update_app_state');
                                FFAppState().previousPage =
                                    FFAppState().currentPage;
                                safeSetState(() {});
                                logFirebaseEvent(
                                    'ExplorePage_update_app_state');
                                FFAppState().currentPage = 'explore';
                                FFAppState().allowedToNavigateBack = true;
                                safeSetState(() {});
                                logFirebaseEvent('ExplorePage_navigate_to');

                                context.pushNamed(ExploreWidget.routeName);
                              }
                            }
                          },
                          child: Column(
                            mainAxisSize: MainAxisSize.max,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Row(
                                mainAxisSize: MainAxisSize.max,
                                children: [
                                  if (FFAppState().navBarBoldTracker !=
                                      'explore')
                                    Column(
                                      mainAxisSize: MainAxisSize.max,
                                      children: [
                                        Icon(
                                          Icons.blur_circular,
                                          color: FlutterFlowTheme.of(context)
                                              .primary,
                                          size: 24.0,
                                        ),
                                        Text(
                                          'Explore',
                                          style: FlutterFlowTheme.of(context)
                                              .labelSmall
                                              .override(
                                                font: GoogleFonts.poppins(
                                                  fontWeight:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .labelSmall
                                                          .fontWeight,
                                                  fontStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .labelSmall
                                                          .fontStyle,
                                                ),
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .primary,
                                                letterSpacing: 0.0,
                                                fontWeight:
                                                    FlutterFlowTheme.of(context)
                                                        .labelSmall
                                                        .fontWeight,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .labelSmall
                                                        .fontStyle,
                                              ),
                                        ),
                                      ].divide(SizedBox(height: 5.0)),
                                    ),
                                  if (FFAppState().navBarBoldTracker ==
                                      'explore')
                                    Column(
                                      mainAxisSize: MainAxisSize.max,
                                      children: [
                                        FaIcon(
                                          FontAwesomeIcons.globe,
                                          color: FlutterFlowTheme.of(context)
                                              .primary,
                                          size: 20.0,
                                        ),
                                        Text(
                                          'Explore',
                                          style: FlutterFlowTheme.of(context)
                                              .labelSmall
                                              .override(
                                                font: GoogleFonts.poppins(
                                                  fontWeight: FontWeight.bold,
                                                  fontStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .labelSmall
                                                          .fontStyle,
                                                ),
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .primary,
                                                letterSpacing: 0.0,
                                                fontWeight: FontWeight.bold,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .labelSmall
                                                        .fontStyle,
                                              ),
                                        ),
                                      ].divide(SizedBox(height: 5.0)),
                                    ),
                                ],
                              ),
                            ].divide(SizedBox(height: 4.0)),
                          ),
                        ),
                        InkWell(
                          splashColor: Colors.transparent,
                          focusColor: Colors.transparent,
                          hoverColor: Colors.transparent,
                          highlightColor: Colors.transparent,
                          onTap: () async {
                            logFirebaseEvent('NAV_BAR_COMP_ProfilePage_ON_TAP');
                            if (valueOrDefault<bool>(
                                currentUserDocument?.isBusinessAccount,
                                false)) {
                              logFirebaseEvent('ProfilePage_update_app_state');
                              FFAppState().navBarBoldTracker = 'profile';
                              FFAppState().previousPage =
                                  FFAppState().currentPage;
                              FFAppState().currentPage = 'profile';
                              safeSetState(() {});
                              logFirebaseEvent('ProfilePage_navigate_to');

                              context.pushNamed(
                                  AuthBusinessProfileWidget.routeName);
                            } else {
                              logFirebaseEvent('ProfilePage_update_app_state');
                              FFAppState().navBarBoldTracker = 'profile';
                              safeSetState(() {});
                              if (FFAppState().currentPage == 'profile') {
                                logFirebaseEvent('ProfilePage_navigate_to');

                                context.pushNamed(
                                  ProfilePageWidget.routeName,
                                  queryParameters: {
                                    'userRefPassed': serializeParam(
                                      currentUserReference,
                                      ParamType.DocumentReference,
                                    ),
                                  }.withoutNulls,
                                );
                              } else {
                                if ((FFAppState().previousPage == 'profile') &&
                                    FFAppState().allowedToNavigateBack) {
                                  logFirebaseEvent(
                                      'ProfilePage_update_app_state');
                                  FFAppState().allowedToNavigateBack = false;
                                  FFAppState().previousPage =
                                      FFAppState().currentPage;
                                  safeSetState(() {});
                                  logFirebaseEvent(
                                      'ProfilePage_update_app_state');
                                  FFAppState().currentPage = 'profile';
                                  safeSetState(() {});
                                  logFirebaseEvent('ProfilePage_navigate_back');
                                  context.safePop();
                                } else {
                                  logFirebaseEvent(
                                      'ProfilePage_update_app_state');
                                  FFAppState().previousPage =
                                      FFAppState().currentPage;
                                  safeSetState(() {});
                                  logFirebaseEvent(
                                      'ProfilePage_update_app_state');
                                  FFAppState().currentPage = 'profile';
                                  FFAppState().allowedToNavigateBack = true;
                                  safeSetState(() {});
                                  logFirebaseEvent('ProfilePage_navigate_to');

                                  context.pushNamed(
                                    ProfilePageWidget.routeName,
                                    queryParameters: {
                                      'userRefPassed': serializeParam(
                                        currentUserReference,
                                        ParamType.DocumentReference,
                                      ),
                                    }.withoutNulls,
                                  );
                                }
                              }
                            }
                          },
                          child: Column(
                            mainAxisSize: MainAxisSize.max,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Row(
                                mainAxisSize: MainAxisSize.max,
                                children: [
                                  if (FFAppState().navBarBoldTracker !=
                                      'profile')
                                    Column(
                                      mainAxisSize: MainAxisSize.max,
                                      children: [
                                        Icon(
                                          Icons.person_outline,
                                          color: FlutterFlowTheme.of(context)
                                              .primary,
                                          size: 24.0,
                                        ),
                                        Text(
                                          'Profile',
                                          style: FlutterFlowTheme.of(context)
                                              .labelSmall
                                              .override(
                                                font: GoogleFonts.poppins(
                                                  fontWeight:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .labelSmall
                                                          .fontWeight,
                                                  fontStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .labelSmall
                                                          .fontStyle,
                                                ),
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .primary,
                                                letterSpacing: 0.0,
                                                fontWeight:
                                                    FlutterFlowTheme.of(context)
                                                        .labelSmall
                                                        .fontWeight,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .labelSmall
                                                        .fontStyle,
                                              ),
                                        ),
                                      ].divide(SizedBox(height: 5.0)),
                                    ),
                                  if (FFAppState().navBarBoldTracker ==
                                      'profile')
                                    Column(
                                      mainAxisSize: MainAxisSize.max,
                                      children: [
                                        Icon(
                                          Icons.person,
                                          color: FlutterFlowTheme.of(context)
                                              .primary,
                                          size: 25.0,
                                        ),
                                        Text(
                                          'Profile',
                                          style: FlutterFlowTheme.of(context)
                                              .labelSmall
                                              .override(
                                                font: GoogleFonts.poppins(
                                                  fontWeight: FontWeight.bold,
                                                  fontStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .labelSmall
                                                          .fontStyle,
                                                ),
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .primary,
                                                letterSpacing: 0.0,
                                                fontWeight: FontWeight.bold,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .labelSmall
                                                        .fontStyle,
                                              ),
                                        ),
                                      ].divide(SizedBox(height: 5.0)),
                                    ),
                                ],
                              ),
                            ].divide(SizedBox(height: 4.0)),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ].divide(SizedBox(height: 20.0)).addToEnd(SizedBox(height: 20.0)),
          ),
        ),
      ),
    );
  }
}
