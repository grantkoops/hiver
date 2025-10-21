import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/backend/schema/enums/enums.dart';
import '/components/cards/hive_card/hive_card_widget.dart';
import '/components/reusable/filter_panel/filter_panel_widget.dart';
import '/components/reusable/nav_bar/nav_bar_widget.dart';
import '/components/reusable/no_hives_filtering/no_hives_filtering_widget.dart';
import '/components/reusable/no_hives_nearby/no_hives_nearby_widget.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/pages/admin/hiver_survey/hiver_survey_widget.dart';
import '/pages/main/connect/connect_widget.dart';
import '/custom_code/actions/index.dart' as actions;
import '/flutter_flow/custom_functions.dart' as functions;
import '/index.dart';
import 'package:badges/badges.dart' as badges;
import 'package:easy_debounce/easy_debounce.dart';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:lottie/lottie.dart';
import 'package:provider/provider.dart';
import 'package:text_search/text_search.dart';
import 'home_model.dart';
export 'home_model.dart';

class HomeWidget extends StatefulWidget {
  const HomeWidget({super.key});

  static String routeName = 'home';
  static String routePath = '/home';

  @override
  State<HomeWidget> createState() => _HomeWidgetState();
}

class _HomeWidgetState extends State<HomeWidget> {
  late HomeModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();
  LatLng? currentUserLocationValue;

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => HomeModel());

    logFirebaseEvent('screen_view', parameters: {'screen_name': 'home'});
    // On page load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      logFirebaseEvent('HOME_PAGE_home_ON_INIT_STATE');
      currentUserLocationValue =
          await getCurrentUserLocation(defaultLocation: LatLng(0.0, 0.0));
      if (valueOrDefault<bool>(
          currentUserDocument?.isOnboardingComplete, false)) {
        if (currentUserLocationValue != FFAppState().defaultLocation) {
          if (FFAppState().cachedTime != null) {
            if (functions.tTL10Min(FFAppState().cachedTime!)! ||
                !(_model.loadedHivesInRadius.isNotEmpty)) {
              logFirebaseEvent('home_custom_action');
              _model.hivesInRadius2 = await actions.getHivesInRadius(
                currentUserLocationValue!,
                FFAppState().searchRadiusMiles,
              );
              logFirebaseEvent('home_update_page_state');
              _model.loadedHivesInRadius =
                  _model.hivesInRadius2!.toList().cast<HivesRecord>();
              _model.isLoading = false;
              safeSetState(() {});
              logFirebaseEvent('home_update_app_state');
              FFAppState().cachedTime = getCurrentTimestamp;
              safeSetState(() {});
            }
          } else {
            logFirebaseEvent('home_custom_action');
            _model.hivesInRadius1 = await actions.getHivesInRadius(
              currentUserLocationValue!,
              FFAppState().searchRadiusMiles,
            );
            logFirebaseEvent('home_update_page_state');
            _model.loadedHivesInRadius =
                _model.hivesInRadius1!.toList().cast<HivesRecord>();
            _model.isLoading = false;
            safeSetState(() {});
            logFirebaseEvent('home_update_app_state');
            FFAppState().cachedTime = getCurrentTimestamp;
            safeSetState(() {});
          }

          logFirebaseEvent('home_rebuild_page');
          safeSetState(() {});
        }
      } else {
        if (valueOrDefault<bool>(
            currentUserDocument?.isBusinessAccount, false)) {
          logFirebaseEvent('home_navigate_to');

          context.pushNamed(A1CreateBusinessAccountWidget.routeName);
        } else {
          logFirebaseEvent('home_navigate_to');

          context.pushNamed(CreateAccountWidget.routeName);
        }
      }
    });

    getCurrentUserLocation(defaultLocation: LatLng(0.0, 0.0), cached: true)
        .then((loc) => safeSetState(() => currentUserLocationValue = loc));
    _model.textController1 ??= TextEditingController();
    _model.textFieldFocusNode1 ??= FocusNode();

    _model.textController2 ??= TextEditingController();
    _model.textFieldFocusNode2 ??= FocusNode();

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    context.watch<FFAppState>();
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
        backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
        body: NestedScrollView(
          floatHeaderSlivers: true,
          headerSliverBuilder: (context, _) => [
            SliverAppBar(
              pinned: false,
              floating: true,
              snap: true,
              backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
              automaticallyImplyLeading: false,
              leading: Padding(
                padding: EdgeInsetsDirectional.fromSTEB(10.0, 5.0, 5.0, 5.0),
                child: InkWell(
                  splashColor: Colors.transparent,
                  focusColor: Colors.transparent,
                  hoverColor: Colors.transparent,
                  highlightColor: Colors.transparent,
                  onTap: () async {
                    logFirebaseEvent('HOME_PAGE_Image_ww1sbybs_ON_TAP');
                    logFirebaseEvent('Image_navigate_to');

                    context.pushNamed(CalendarWidget.routeName);
                  },
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(0.0),
                    child: SvgPicture.asset(
                      'assets/images/calendar_(1).svg',
                      width: 30.0,
                      fit: BoxFit.contain,
                    ),
                  ),
                ),
              ),
              title: ClipRRect(
                borderRadius: BorderRadius.circular(0.0),
                child: Image.asset(
                  'assets/images/Hiver_Logo.png',
                  width: 105.0,
                  fit: BoxFit.cover,
                ),
              ),
              actions: [
                Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 10.0, 0.0),
                  child: AuthUserStreamWidget(
                    builder: (context) => InkWell(
                      splashColor: Colors.transparent,
                      focusColor: Colors.transparent,
                      hoverColor: Colors.transparent,
                      highlightColor: Colors.transparent,
                      onTap: () async {
                        logFirebaseEvent('HOME_PAGE_Badge_qg2hqsoh_ON_TAP');
                        logFirebaseEvent('Badge_backend_call');

                        await currentUserReference!
                            .update(createUsersRecordData(
                          numberUnseenNotifications: 0,
                        ));
                        logFirebaseEvent('Badge_bottom_sheet');
                        await showModalBottomSheet(
                          isScrollControlled: true,
                          backgroundColor: Colors.transparent,
                          enableDrag: false,
                          context: context,
                          builder: (context) {
                            return GestureDetector(
                              onTap: () {
                                FocusScope.of(context).unfocus();
                                FocusManager.instance.primaryFocus?.unfocus();
                              },
                              child: Padding(
                                padding: MediaQuery.viewInsetsOf(context),
                                child: ConnectWidget(),
                              ),
                            );
                          },
                        ).then((value) => safeSetState(() {}));
                      },
                      child: badges.Badge(
                        badgeContent: Text(
                          valueOrDefault(
                                  currentUserDocument
                                      ?.numberUnseenNotifications,
                                  0)
                              .toString(),
                          style:
                              FlutterFlowTheme.of(context).titleSmall.override(
                                    font: GoogleFonts.arimo(
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .titleSmall
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .titleSmall
                                          .fontStyle,
                                    ),
                                    color: Colors.white,
                                    fontSize: 12.0,
                                    letterSpacing: 0.0,
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .titleSmall
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .titleSmall
                                        .fontStyle,
                                  ),
                        ),
                        showBadge: valueOrDefault(
                                currentUserDocument?.numberUnseenNotifications,
                                0) >
                            0,
                        shape: badges.BadgeShape.circle,
                        badgeColor: FlutterFlowTheme.of(context).primary,
                        elevation: 4.0,
                        padding: EdgeInsets.all(6.0),
                        position: badges.BadgePosition.topEnd(),
                        animationType: badges.BadgeAnimationType.scale,
                        toAnimate: true,
                        child: InkWell(
                          splashColor: Colors.transparent,
                          focusColor: Colors.transparent,
                          hoverColor: Colors.transparent,
                          highlightColor: Colors.transparent,
                          onTap: () async {
                            logFirebaseEvent('HOME_PAGE_Image_3p62kdkh_ON_TAP');
                            logFirebaseEvent('Image_backend_call');

                            await currentUserReference!
                                .update(createUsersRecordData(
                              numberUnseenNotifications: 0,
                            ));
                            logFirebaseEvent('Image_bottom_sheet');
                            await showModalBottomSheet(
                              isScrollControlled: true,
                              backgroundColor: Colors.transparent,
                              enableDrag: false,
                              context: context,
                              builder: (context) {
                                return GestureDetector(
                                  onTap: () {
                                    FocusScope.of(context).unfocus();
                                    FocusManager.instance.primaryFocus
                                        ?.unfocus();
                                  },
                                  child: Padding(
                                    padding: MediaQuery.viewInsetsOf(context),
                                    child: ConnectWidget(),
                                  ),
                                );
                              },
                            ).then((value) => safeSetState(() {}));
                          },
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(0.0),
                            child: SvgPicture.asset(
                              'assets/images/user-add.svg',
                              width: 30.0,
                              fit: BoxFit.contain,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 15.0, 0.0),
                  child: AuthUserStreamWidget(
                    builder: (context) => InkWell(
                      splashColor: Colors.transparent,
                      focusColor: Colors.transparent,
                      hoverColor: Colors.transparent,
                      highlightColor: Colors.transparent,
                      onTap: () async {
                        logFirebaseEvent('HOME_PAGE_Badge_b8arst2w_ON_TAP');
                        logFirebaseEvent('Badge_backend_call');

                        await currentUserReference!
                            .update(createUsersRecordData(
                          numberUnseenMessages: 0,
                        ));
                        logFirebaseEvent('Badge_navigate_to');

                        context.pushNamed(MessagesWidget.routeName);
                      },
                      child: badges.Badge(
                        badgeContent: Text(
                          valueOrDefault(
                                  currentUserDocument?.numberUnseenMessages, 0)
                              .toString(),
                          style:
                              FlutterFlowTheme.of(context).titleSmall.override(
                                    font: GoogleFonts.arimo(
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .titleSmall
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .titleSmall
                                          .fontStyle,
                                    ),
                                    color: Colors.white,
                                    fontSize: 12.0,
                                    letterSpacing: 0.0,
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .titleSmall
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .titleSmall
                                        .fontStyle,
                                  ),
                        ),
                        showBadge: valueOrDefault(
                                currentUserDocument?.numberUnseenMessages, 0) >
                            0,
                        shape: badges.BadgeShape.circle,
                        badgeColor: FlutterFlowTheme.of(context).primary,
                        elevation: 4.0,
                        padding: EdgeInsets.all(6.0),
                        position: badges.BadgePosition.topEnd(),
                        animationType: badges.BadgeAnimationType.scale,
                        toAnimate: true,
                        child: InkWell(
                          splashColor: Colors.transparent,
                          focusColor: Colors.transparent,
                          hoverColor: Colors.transparent,
                          highlightColor: Colors.transparent,
                          onTap: () async {
                            logFirebaseEvent('HOME_PAGE_Image_n3ix7prt_ON_TAP');
                            logFirebaseEvent('Image_backend_call');

                            await currentUserReference!
                                .update(createUsersRecordData(
                              numberUnseenMessages: 0,
                            ));
                            logFirebaseEvent('Image_navigate_to');

                            context.pushNamed(MessagesWidget.routeName);
                          },
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(0.0),
                            child: SvgPicture.asset(
                              'assets/images/message.svg',
                              width: 30.0,
                              fit: BoxFit.contain,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
              flexibleSpace: FlexibleSpaceBar(
                background: Container(
                  width: MediaQuery.sizeOf(context).width * 1.0,
                  decoration: BoxDecoration(
                    color: FlutterFlowTheme.of(context).secondaryBackground,
                  ),
                ),
              ),
              bottom: PreferredSize(
                preferredSize: Size.fromHeight(50.0),
                child: Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(0.0, 5.0, 0.0, 10.0),
                  child: Row(
                    mainAxisSize: MainAxisSize.max,
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Expanded(
                        child: Builder(
                          builder: (context) {
                            if (currentUserLocationValue ==
                                FFAppState().defaultLocation) {
                              return Container(
                                height: 40.0,
                                decoration: BoxDecoration(),
                                child: TextFormField(
                                  controller: _model.textController1,
                                  focusNode: _model.textFieldFocusNode1,
                                  onChanged: (_) => EasyDebounce.debounce(
                                    '_model.textController1',
                                    Duration(milliseconds: 2000),
                                    () => safeSetState(() {}),
                                  ),
                                  onFieldSubmitted: (_) async {
                                    logFirebaseEvent(
                                        'HOME_TextField_lsu1cvos_ON_TEXTFIELD_SUB');
                                    // Search All Hives
                                    logFirebaseEvent('TextField_simple_search');
                                    await queryHivesRecordOnce()
                                        .then(
                                          (records) =>
                                              _model.simpleSearchResults1 =
                                                  TextSearch(
                                            records
                                                .map(
                                                  (record) =>
                                                      TextSearchItem.fromTerms(
                                                          record, [
                                                    record.postTitle,
                                                    record.customLocation,
                                                    record.city,
                                                    record.postDescription,
                                                    record.hiveType,
                                                    record.state,
                                                    record.formattedAddress,
                                                    record.hostName
                                                  ]),
                                                )
                                                .toList(),
                                          )
                                                      .search(_model
                                                          .textController1.text)
                                                      .map((r) => r.object)
                                                      .take(150)
                                                      .toList(),
                                        )
                                        .onError((_, __) =>
                                            _model.simpleSearchResults1 = [])
                                        .whenComplete(
                                            () => safeSetState(() {}));

                                    logFirebaseEvent(
                                        'TextField_update_page_state');
                                    _model.isSearching = true;
                                    safeSetState(() {});
                                  },
                                  autofocus: false,
                                  textInputAction: TextInputAction.search,
                                  obscureText: false,
                                  decoration: InputDecoration(
                                    isDense: false,
                                    hintText: 'Search Hives',
                                    hintStyle: FlutterFlowTheme.of(context)
                                        .labelSmall
                                        .override(
                                          font: GoogleFonts.inter(
                                            fontWeight:
                                                FlutterFlowTheme.of(context)
                                                    .labelSmall
                                                    .fontWeight,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .labelSmall
                                                    .fontStyle,
                                          ),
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
                                    enabledBorder: OutlineInputBorder(
                                      borderSide: BorderSide(
                                        color: Color(0xFFD9D9D9),
                                        width: 1.0,
                                      ),
                                      borderRadius: BorderRadius.circular(10.0),
                                    ),
                                    focusedBorder: OutlineInputBorder(
                                      borderSide: BorderSide(
                                        color: FlutterFlowTheme.of(context)
                                            .primary,
                                        width: 1.0,
                                      ),
                                      borderRadius: BorderRadius.circular(10.0),
                                    ),
                                    errorBorder: OutlineInputBorder(
                                      borderSide: BorderSide(
                                        color:
                                            FlutterFlowTheme.of(context).error,
                                        width: 1.0,
                                      ),
                                      borderRadius: BorderRadius.circular(10.0),
                                    ),
                                    focusedErrorBorder: OutlineInputBorder(
                                      borderSide: BorderSide(
                                        color:
                                            FlutterFlowTheme.of(context).error,
                                        width: 1.0,
                                      ),
                                      borderRadius: BorderRadius.circular(10.0),
                                    ),
                                    filled: true,
                                    fillColor: FlutterFlowTheme.of(context)
                                        .secondaryBackground,
                                    prefixIcon: Icon(
                                      Icons.search,
                                    ),
                                    suffixIcon: _model
                                            .textController1!.text.isNotEmpty
                                        ? InkWell(
                                            onTap: () async {
                                              _model.textController1?.clear();
                                              safeSetState(() {});
                                            },
                                            child: Icon(
                                              Icons.clear,
                                              size: 22,
                                            ),
                                          )
                                        : null,
                                  ),
                                  style: FlutterFlowTheme.of(context)
                                      .bodySmall
                                      .override(
                                        font: GoogleFonts.inter(
                                          fontWeight:
                                              FlutterFlowTheme.of(context)
                                                  .bodySmall
                                                  .fontWeight,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .bodySmall
                                                  .fontStyle,
                                        ),
                                        letterSpacing: 0.0,
                                        fontWeight: FlutterFlowTheme.of(context)
                                            .bodySmall
                                            .fontWeight,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .bodySmall
                                            .fontStyle,
                                      ),
                                  cursorColor:
                                      FlutterFlowTheme.of(context).primaryText,
                                  validator: _model.textController1Validator
                                      .asValidator(context),
                                ),
                              );
                            } else {
                              return TextFormField(
                                controller: _model.textController2,
                                focusNode: _model.textFieldFocusNode2,
                                onChanged: (_) => EasyDebounce.debounce(
                                  '_model.textController2',
                                  Duration(milliseconds: 2000),
                                  () => safeSetState(() {}),
                                ),
                                onFieldSubmitted: (_) async {
                                  logFirebaseEvent(
                                      'HOME_TextField_76weu1r8_ON_TEXTFIELD_SUB');
                                  // Search HIves in Radius
                                  //
                                  logFirebaseEvent('TextField_simple_search');
                                  safeSetState(() {
                                    _model.simpleSearchResults2 = TextSearch(
                                      _model.loadedHivesInRadius
                                          .map(
                                            (record) =>
                                                TextSearchItem.fromTerms(
                                                    record, [
                                              record.postTitle,
                                              record.postDescription,
                                              record.formattedAddress,
                                              record.customLocation,
                                              record.city,
                                              record.hostName
                                            ]),
                                          )
                                          .toList(),
                                    )
                                        .search(_model.textController2.text)
                                        .map((r) => r.object)
                                        .take(150)
                                        .toList();
                                    ;
                                  });
                                  logFirebaseEvent(
                                      'TextField_update_page_state');
                                  _model.isSearching = true;
                                  safeSetState(() {});
                                },
                                autofocus: false,
                                textInputAction: TextInputAction.search,
                                obscureText: false,
                                decoration: InputDecoration(
                                  isDense: true,
                                  hintText: 'Search Nearby Hives',
                                  hintStyle: FlutterFlowTheme.of(context)
                                      .labelSmall
                                      .override(
                                        font: GoogleFonts.inter(
                                          fontWeight:
                                              FlutterFlowTheme.of(context)
                                                  .labelSmall
                                                  .fontWeight,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .labelSmall
                                                  .fontStyle,
                                        ),
                                        letterSpacing: 0.0,
                                        fontWeight: FlutterFlowTheme.of(context)
                                            .labelSmall
                                            .fontWeight,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .labelSmall
                                            .fontStyle,
                                      ),
                                  enabledBorder: OutlineInputBorder(
                                    borderSide: BorderSide(
                                      color: FlutterFlowTheme.of(context)
                                          .alternate,
                                      width: 1.0,
                                    ),
                                    borderRadius: BorderRadius.circular(14.0),
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                    borderSide: BorderSide(
                                      color:
                                          FlutterFlowTheme.of(context).primary,
                                      width: 1.0,
                                    ),
                                    borderRadius: BorderRadius.circular(14.0),
                                  ),
                                  errorBorder: OutlineInputBorder(
                                    borderSide: BorderSide(
                                      color: FlutterFlowTheme.of(context).error,
                                      width: 1.0,
                                    ),
                                    borderRadius: BorderRadius.circular(14.0),
                                  ),
                                  focusedErrorBorder: OutlineInputBorder(
                                    borderSide: BorderSide(
                                      color: FlutterFlowTheme.of(context).error,
                                      width: 1.0,
                                    ),
                                    borderRadius: BorderRadius.circular(14.0),
                                  ),
                                  filled: true,
                                  fillColor: FlutterFlowTheme.of(context)
                                      .secondaryBackground,
                                  prefixIcon: Icon(
                                    Icons.search,
                                  ),
                                  suffixIcon:
                                      _model.textController2!.text.isNotEmpty
                                          ? InkWell(
                                              onTap: () async {
                                                _model.textController2?.clear();
                                                safeSetState(() {});
                                              },
                                              child: Icon(
                                                Icons.clear,
                                                size: 22,
                                              ),
                                            )
                                          : null,
                                ),
                                style: FlutterFlowTheme.of(context)
                                    .bodySmall
                                    .override(
                                      font: GoogleFonts.inter(
                                        fontWeight: FlutterFlowTheme.of(context)
                                            .bodySmall
                                            .fontWeight,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .bodySmall
                                            .fontStyle,
                                      ),
                                      letterSpacing: 0.0,
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .bodySmall
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .bodySmall
                                          .fontStyle,
                                    ),
                                cursorColor:
                                    FlutterFlowTheme.of(context).primaryText,
                                validator: _model.textController2Validator
                                    .asValidator(context),
                              );
                            }
                          },
                        ),
                      ),
                      Builder(
                        builder: (context) {
                          if (_model.isSearching) {
                            return InkWell(
                              splashColor: Colors.transparent,
                              focusColor: Colors.transparent,
                              hoverColor: Colors.transparent,
                              highlightColor: Colors.transparent,
                              onTap: () async {
                                logFirebaseEvent(
                                    'HOME_PAGE_Text_1tzoab4x_ON_TAP');
                                logFirebaseEvent('Text_update_page_state');
                                _model.isSearching = false;
                                safeSetState(() {});
                              },
                              child: Text(
                                'Cancel',
                                style: FlutterFlowTheme.of(context)
                                    .bodyMedium
                                    .override(
                                      font: GoogleFonts.inter(
                                        fontWeight: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .fontWeight,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .fontStyle,
                                      ),
                                      letterSpacing: 0.0,
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontStyle,
                                    ),
                              ),
                            );
                          } else {
                            return FlutterFlowIconButton(
                              borderColor: Color(0xFFD9D9D9),
                              borderRadius: 8.0,
                              buttonSize: 40.0,
                              icon: Icon(
                                Icons.filter_list,
                                color: Colors.black,
                                size: 24.0,
                              ),
                              onPressed: () async {
                                logFirebaseEvent(
                                    'HOME_PAGE_filter_list_ICN_ON_TAP');
                                logFirebaseEvent('IconButton_bottom_sheet');
                                await showModalBottomSheet(
                                  isScrollControlled: true,
                                  backgroundColor: Colors.transparent,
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
                                        child: FilterPanelWidget(),
                                      ),
                                    );
                                  },
                                ).then((value) => safeSetState(() {}));
                              },
                            );
                          }
                        },
                      ),
                    ]
                        .divide(SizedBox(width: 10.0))
                        .addToStart(SizedBox(width: 15.0))
                        .addToEnd(SizedBox(width: 15.0)),
                  ),
                ),
              ),
              centerTitle: true,
              elevation: 0.0,
            )
          ],
          body: Builder(
            builder: (context) {
              return Stack(
                children: [
                  Builder(
                    builder: (context) {
                      if (!_model.isLoading) {
                        return RefreshIndicator(
                          key: Key('RefreshIndicator_4ddih0xu'),
                          color: FlutterFlowTheme.of(context).primary,
                          onRefresh: () async {
                            logFirebaseEvent(
                                'HOME_Column_yinjuaf1_ON_PULL_TO_REFRESH');
                            currentUserLocationValue =
                                await getCurrentUserLocation(
                                    defaultLocation: LatLng(0.0, 0.0));
                            logFirebaseEvent('Column_wait__delay');
                            await Future.delayed(
                              Duration(
                                milliseconds: 300,
                              ),
                            );
                            if (currentUserLocationValue !=
                                FFAppState().defaultLocation) {
                              logFirebaseEvent('Column_custom_action');
                              _model.hivesInRadiusRefresh =
                                  await actions.getHivesInRadius(
                                currentUserLocationValue!,
                                FFAppState().searchRadiusMiles,
                              );
                              logFirebaseEvent('Column_update_page_state');
                              _model.loadedHivesInRadius = _model
                                  .hivesInRadiusRefresh!
                                  .toList()
                                  .cast<HivesRecord>();
                              _model.isLoading = false;
                              safeSetState(() {});
                            }
                          },
                          child: SingleChildScrollView(
                            physics: const AlwaysScrollableScrollPhysics(),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Align(
                                  alignment: AlignmentDirectional(-1.0, 0.0),
                                  child: Padding(
                                    padding: EdgeInsetsDirectional.fromSTEB(
                                        10.0, 0.0, 0.0, 0.0),
                                    child: Builder(
                                      builder: (context) {
                                        final hiveType =
                                            HiveTypes.values.toList();

                                        return SingleChildScrollView(
                                          scrollDirection: Axis.horizontal,
                                          child: Row(
                                            mainAxisSize: MainAxisSize.max,
                                            children:
                                                List.generate(hiveType.length,
                                                    (hiveTypeIndex) {
                                              final hiveTypeItem =
                                                  hiveType[hiveTypeIndex];
                                              return InkWell(
                                                splashColor: Colors.transparent,
                                                focusColor: Colors.transparent,
                                                hoverColor: Colors.transparent,
                                                highlightColor:
                                                    Colors.transparent,
                                                onTap: () async {
                                                  logFirebaseEvent(
                                                      'HOME_PAGE_Container_qjza9myu_ON_TAP');
                                                  logFirebaseEvent(
                                                      'Container_update_app_state');
                                                  FFAppState()
                                                          .filteredHiveType =
                                                      hiveTypeItem.name;
                                                  safeSetState(() {});
                                                },
                                                child: Container(
                                                  height: 30.0,
                                                  constraints: BoxConstraints(
                                                    minWidth: 50.0,
                                                  ),
                                                  decoration: BoxDecoration(
                                                    color:
                                                        valueOrDefault<Color>(
                                                      FFAppState().filteredHiveType ==
                                                              hiveTypeItem.name
                                                          ? FlutterFlowTheme.of(
                                                                  context)
                                                              .primary
                                                          : FlutterFlowTheme.of(
                                                                  context)
                                                              .primaryBackground,
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .primary,
                                                    ),
                                                    boxShadow: [
                                                      BoxShadow(
                                                        blurRadius: 4.0,
                                                        color: valueOrDefault<
                                                            Color>(
                                                          FFAppState().filteredHiveType ==
                                                                  hiveTypeItem
                                                                      .name
                                                              ? Color(
                                                                  0x3F000040)
                                                              : FlutterFlowTheme
                                                                      .of(context)
                                                                  .primaryBackground,
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .primary,
                                                        ),
                                                        offset: Offset(
                                                          0.0,
                                                          1.0,
                                                        ),
                                                      )
                                                    ],
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            8.0),
                                                    border: Border.all(
                                                      color: Color(0xFFD9D9D9),
                                                      width: 1.0,
                                                    ),
                                                  ),
                                                  child: Align(
                                                    alignment:
                                                        AlignmentDirectional(
                                                            0.0, 0.0),
                                                    child: Padding(
                                                      padding:
                                                          EdgeInsetsDirectional
                                                              .fromSTEB(
                                                                  20.0,
                                                                  0.0,
                                                                  20.0,
                                                                  0.0),
                                                      child: Text(
                                                        hiveTypeItem.name,
                                                        style:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .override(
                                                                  font:
                                                                      GoogleFonts
                                                                          .inter(
                                                                    fontWeight: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodyMedium
                                                                        .fontWeight,
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodyMedium
                                                                        .fontStyle,
                                                                  ),
                                                                  color:
                                                                      valueOrDefault<
                                                                          Color>(
                                                                    FFAppState().filteredHiveType ==
                                                                            hiveTypeItem
                                                                                .name
                                                                        ? FlutterFlowTheme.of(context)
                                                                            .primaryBackground
                                                                        : Color(
                                                                            0xFF989898),
                                                                    FlutterFlowTheme.of(
                                                                            context)
                                                                        .primary,
                                                                  ),
                                                                  fontSize:
                                                                      14.0,
                                                                  letterSpacing:
                                                                      0.0,
                                                                  fontWeight: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .fontWeight,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .fontStyle,
                                                                ),
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              );
                                            }).divide(SizedBox(width: 10.0)),
                                          ),
                                        );
                                      },
                                    ),
                                  ),
                                ),
                                Builder(
                                  builder: (context) {
                                    if (_model.isSearching) {
                                      return Builder(
                                        builder: (context) {
                                          if (currentUserLocationValue ==
                                              FFAppState().defaultLocation) {
                                            return Builder(
                                              builder: (context) {
                                                final searchedHives = _model
                                                    .simpleSearchResults1
                                                    .where((e) =>
                                                        e.hiveType ==
                                                        (FFAppState()
                                                                    .filteredHiveType ==
                                                                'All'
                                                            ? e.hiveType
                                                            : FFAppState()
                                                                .filteredHiveType))
                                                    .toList();
                                                if (searchedHives.isEmpty) {
                                                  return Container(
                                                    height: MediaQuery.sizeOf(
                                                                context)
                                                            .height *
                                                        0.5,
                                                    child:
                                                        NoHivesFilteringWidget(),
                                                  );
                                                }

                                                return ListView.builder(
                                                  padding: EdgeInsets.fromLTRB(
                                                    0,
                                                    0,
                                                    0,
                                                    125.0,
                                                  ),
                                                  primary: false,
                                                  shrinkWrap: true,
                                                  scrollDirection:
                                                      Axis.vertical,
                                                  itemCount:
                                                      searchedHives.length,
                                                  itemBuilder: (context,
                                                      searchedHivesIndex) {
                                                    final searchedHivesItem =
                                                        searchedHives[
                                                            searchedHivesIndex];
                                                    return HiveCardWidget(
                                                      key: Key(
                                                          'Keyyib_${searchedHivesIndex}_of_${searchedHives.length}'),
                                                      hiveTitle:
                                                          searchedHivesItem
                                                              .postTitle,
                                                      hiveType:
                                                          searchedHivesItem
                                                              .hiveType,
                                                      hiveDescription:
                                                          searchedHivesItem
                                                              .postDescription,
                                                      hiveAddress:
                                                          searchedHivesItem
                                                              .formattedAddress,
                                                      startDateTime:
                                                          searchedHivesItem
                                                              .startDateTime!,
                                                      hiveImages:
                                                          searchedHivesItem
                                                              .postPhotos,
                                                      hostReference:
                                                          searchedHivesItem
                                                              .postUser!,
                                                      hiveReference:
                                                          searchedHivesItem
                                                              .reference,
                                                      hiveLatLng:
                                                          searchedHivesItem
                                                              .location,
                                                      hiveRSVP:
                                                          searchedHivesItem
                                                              .usersThatRSVP,
                                                      endDateTime:
                                                          searchedHivesItem
                                                              .endDateTime!,
                                                    );
                                                  },
                                                );
                                              },
                                            );
                                          } else {
                                            return Builder(
                                              builder: (context) {
                                                final searchedHives = _model
                                                    .simpleSearchResults2
                                                    .where((e) =>
                                                        e.hiveType ==
                                                        (FFAppState()
                                                                    .filteredHiveType ==
                                                                'All'
                                                            ? e.hiveType
                                                            : FFAppState()
                                                                .filteredHiveType))
                                                    .toList();
                                                if (searchedHives.isEmpty) {
                                                  return Container(
                                                    height: MediaQuery.sizeOf(
                                                                context)
                                                            .height *
                                                        0.5,
                                                    child:
                                                        NoHivesFilteringWidget(),
                                                  );
                                                }

                                                return ListView.builder(
                                                  padding: EdgeInsets.fromLTRB(
                                                    0,
                                                    0,
                                                    0,
                                                    125.0,
                                                  ),
                                                  primary: false,
                                                  shrinkWrap: true,
                                                  scrollDirection:
                                                      Axis.vertical,
                                                  itemCount:
                                                      searchedHives.length,
                                                  itemBuilder: (context,
                                                      searchedHivesIndex) {
                                                    final searchedHivesItem =
                                                        searchedHives[
                                                            searchedHivesIndex];
                                                    return HiveCardWidget(
                                                      key: Key(
                                                          'Key5gh_${searchedHivesIndex}_of_${searchedHives.length}'),
                                                      hiveTitle:
                                                          searchedHivesItem
                                                              .postTitle,
                                                      hiveType:
                                                          searchedHivesItem
                                                              .hiveType,
                                                      hiveDescription:
                                                          searchedHivesItem
                                                              .postDescription,
                                                      hiveAddress:
                                                          searchedHivesItem
                                                              .formattedAddress,
                                                      startDateTime:
                                                          searchedHivesItem
                                                              .startDateTime!,
                                                      hiveImages:
                                                          searchedHivesItem
                                                              .postPhotos,
                                                      hostReference:
                                                          searchedHivesItem
                                                              .postUser!,
                                                      hiveReference:
                                                          searchedHivesItem
                                                              .reference,
                                                      hiveLatLng:
                                                          searchedHivesItem
                                                              .location,
                                                      hiveRSVP:
                                                          searchedHivesItem
                                                              .usersThatRSVP,
                                                      endDateTime:
                                                          searchedHivesItem
                                                              .endDateTime!,
                                                    );
                                                  },
                                                );
                                              },
                                            );
                                          }
                                        },
                                      );
                                    } else {
                                      return Builder(
                                        builder: (context) {
                                          if (FFAppState().filteredDateBefore) {
                                            return Builder(
                                              builder: (context) {
                                                if (currentUserLocationValue !=
                                                    FFAppState()
                                                        .defaultLocation) {
                                                  return Builder(
                                                    builder: (context) {
                                                      final nearbyHivesBeforeDate = _model
                                                          .loadedHivesInRadius
                                                          .where((e) =>
                                                              (e.hiveType ==
                                                                  (FFAppState()
                                                                              .filteredHiveType ==
                                                                          'All'
                                                                      ? e
                                                                          .hiveType
                                                                      : FFAppState()
                                                                          .filteredHiveType)) &&
                                                              (e.endDateTime! <=
                                                                  (FFAppState()
                                                                              .filteredDate !=
                                                                          null
                                                                      ? FFAppState()
                                                                          .filteredDate!
                                                                      : getCurrentTimestamp)) &&
                                                              (e.hiveSize ==
                                                                  (FFAppState().filteredHiveSize !=
                                                                              ''
                                                                      ? FFAppState()
                                                                          .filteredHiveSize
                                                                      : e.hiveSize)))
                                                          .toList();
                                                      if (nearbyHivesBeforeDate
                                                          .isEmpty) {
                                                        return Container(
                                                          height:
                                                              MediaQuery.sizeOf(
                                                                          context)
                                                                      .height *
                                                                  0.5,
                                                          child:
                                                              NoHivesNearbyWidget(),
                                                        );
                                                      }

                                                      return ListView.builder(
                                                        padding:
                                                            EdgeInsets.fromLTRB(
                                                          0,
                                                          0,
                                                          0,
                                                          125.0,
                                                        ),
                                                        primary: false,
                                                        shrinkWrap: true,
                                                        scrollDirection:
                                                            Axis.vertical,
                                                        itemCount:
                                                            nearbyHivesBeforeDate
                                                                .length,
                                                        itemBuilder: (context,
                                                            nearbyHivesBeforeDateIndex) {
                                                          final nearbyHivesBeforeDateItem =
                                                              nearbyHivesBeforeDate[
                                                                  nearbyHivesBeforeDateIndex];
                                                          return HiveCardWidget(
                                                            key: Key(
                                                                'Key12l_${nearbyHivesBeforeDateIndex}_of_${nearbyHivesBeforeDate.length}'),
                                                            hiveTitle:
                                                                nearbyHivesBeforeDateItem
                                                                    .postTitle,
                                                            hiveType:
                                                                nearbyHivesBeforeDateItem
                                                                    .hiveType,
                                                            hiveDescription:
                                                                nearbyHivesBeforeDateItem
                                                                    .postDescription,
                                                            hiveAddress:
                                                                nearbyHivesBeforeDateItem
                                                                    .formattedAddress,
                                                            startDateTime:
                                                                nearbyHivesBeforeDateItem
                                                                    .startDateTime!,
                                                            hiveImages:
                                                                nearbyHivesBeforeDateItem
                                                                    .postPhotos,
                                                            hostReference:
                                                                nearbyHivesBeforeDateItem
                                                                    .postUser!,
                                                            hiveReference:
                                                                nearbyHivesBeforeDateItem
                                                                    .reference,
                                                            hiveLatLng:
                                                                nearbyHivesBeforeDateItem
                                                                    .location,
                                                            hiveRSVP:
                                                                nearbyHivesBeforeDateItem
                                                                    .usersThatRSVP,
                                                            endDateTime:
                                                                nearbyHivesBeforeDateItem
                                                                    .endDateTime!,
                                                          );
                                                        },
                                                      );
                                                    },
                                                  );
                                                } else {
                                                  return PagedListView<
                                                      DocumentSnapshot<
                                                          Object?>?,
                                                      HivesRecord>(
                                                    pagingController: _model
                                                        .setListViewController4(
                                                      HivesRecord.collection
                                                          .where(
                                                            'hiveType',
                                                            isEqualTo: FFAppState()
                                                                        .filteredHiveType ==
                                                                    'All'
                                                                ? null
                                                                : FFAppState()
                                                                    .filteredHiveType,
                                                          )
                                                          .where(
                                                            'startDateTime',
                                                            isLessThanOrEqualTo: FFAppState()
                                                                        .filteredDate !=
                                                                    null
                                                                ? FFAppState()
                                                                    .filteredDate
                                                                : getCurrentTimestamp,
                                                          )
                                                          .where(
                                                            'hiveSize',
                                                            isEqualTo: FFAppState()
                                                                            .filteredHiveSize !=
                                                                        ''
                                                                ? FFAppState()
                                                                    .filteredHiveSize
                                                                : null,
                                                          )
                                                          .where(
                                                            'private',
                                                            isEqualTo: false,
                                                          )
                                                          .orderBy(
                                                              'startDateTime')
                                                          .orderBy(
                                                              'numberAttendees',
                                                              descending: true),
                                                    ),
                                                    padding:
                                                        EdgeInsets.fromLTRB(
                                                      0,
                                                      0,
                                                      0,
                                                      125.0,
                                                    ),
                                                    primary: false,
                                                    reverse: false,
                                                    scrollDirection:
                                                        Axis.vertical,
                                                    builderDelegate:
                                                        PagedChildBuilderDelegate<
                                                            HivesRecord>(
                                                      // Customize what your widget looks like when it's loading the first page.
                                                      firstPageProgressIndicatorBuilder:
                                                          (_) => Center(
                                                        child: SizedBox(
                                                          width: 100.0,
                                                          height: 100.0,
                                                          child: SpinKitCircle(
                                                            color: FlutterFlowTheme
                                                                    .of(context)
                                                                .primary,
                                                            size: 100.0,
                                                          ),
                                                        ),
                                                      ),
                                                      // Customize what your widget looks like when it's loading another page.
                                                      newPageProgressIndicatorBuilder:
                                                          (_) => Center(
                                                        child: SizedBox(
                                                          width: 100.0,
                                                          height: 100.0,
                                                          child: SpinKitCircle(
                                                            color: FlutterFlowTheme
                                                                    .of(context)
                                                                .primary,
                                                            size: 100.0,
                                                          ),
                                                        ),
                                                      ),
                                                      noItemsFoundIndicatorBuilder:
                                                          (_) => Container(
                                                        height:
                                                            MediaQuery.sizeOf(
                                                                        context)
                                                                    .height *
                                                                0.5,
                                                        child:
                                                            NoHivesFilteringWidget(),
                                                      ),
                                                      itemBuilder: (context, _,
                                                          listViewIndex) {
                                                        final listViewHivesRecord =
                                                            _model.listViewPagingController4!
                                                                    .itemList![
                                                                listViewIndex];
                                                        return HiveCardWidget(
                                                          key: Key(
                                                              'Key5ts_${listViewIndex}_of_${_model.listViewPagingController4!.itemList!.length}'),
                                                          hiveTitle:
                                                              listViewHivesRecord
                                                                  .postTitle,
                                                          hiveType:
                                                              listViewHivesRecord
                                                                  .hiveType,
                                                          hiveDescription:
                                                              listViewHivesRecord
                                                                  .postDescription,
                                                          hiveAddress:
                                                              listViewHivesRecord
                                                                  .formattedAddress,
                                                          startDateTime:
                                                              listViewHivesRecord
                                                                  .startDateTime!,
                                                          hiveImages:
                                                              listViewHivesRecord
                                                                  .postPhotos,
                                                          hostReference:
                                                              listViewHivesRecord
                                                                  .postUser!,
                                                          hiveReference:
                                                              listViewHivesRecord
                                                                  .reference,
                                                          hiveLatLng:
                                                              listViewHivesRecord
                                                                  .location,
                                                          hiveRSVP:
                                                              listViewHivesRecord
                                                                  .usersThatRSVP,
                                                          endDateTime:
                                                              listViewHivesRecord
                                                                  .endDateTime!,
                                                        );
                                                      },
                                                    ),
                                                  );
                                                }
                                              },
                                            );
                                          } else {
                                            return Builder(
                                              builder: (context) {
                                                if (currentUserLocationValue !=
                                                    FFAppState()
                                                        .defaultLocation) {
                                                  return Visibility(
                                                    visible: !_model.isLoading,
                                                    child: Builder(
                                                      builder: (context) {
                                                        final nearbyHivesAfterDate = _model
                                                            .loadedHivesInRadius
                                                            .where((e) =>
                                                                (e.hiveType ==
                                                                    (FFAppState().filteredHiveType ==
                                                                            'All'
                                                                        ? e
                                                                            .hiveType
                                                                        : FFAppState()
                                                                            .filteredHiveType)) &&
                                                                (e.endDateTime! >=
                                                                    (FFAppState().filteredDate !=
                                                                            null
                                                                        ? FFAppState()
                                                                            .filteredDate!
                                                                        : getCurrentTimestamp)) &&
                                                                (e.hiveSize ==
                                                                    (FFAppState().filteredHiveSize !=
                                                                                ''
                                                                        ? FFAppState()
                                                                            .filteredHiveSize
                                                                        : e.hiveSize)))
                                                            .toList();
                                                        if (nearbyHivesAfterDate
                                                            .isEmpty) {
                                                          return Container(
                                                            height: MediaQuery
                                                                        .sizeOf(
                                                                            context)
                                                                    .height *
                                                                0.5,
                                                            child:
                                                                NoHivesNearbyWidget(),
                                                          );
                                                        }

                                                        return ListView.builder(
                                                          padding: EdgeInsets
                                                              .fromLTRB(
                                                            0,
                                                            0,
                                                            0,
                                                            125.0,
                                                          ),
                                                          primary: false,
                                                          shrinkWrap: true,
                                                          scrollDirection:
                                                              Axis.vertical,
                                                          itemCount:
                                                              nearbyHivesAfterDate
                                                                  .length,
                                                          itemBuilder: (context,
                                                              nearbyHivesAfterDateIndex) {
                                                            final nearbyHivesAfterDateItem =
                                                                nearbyHivesAfterDate[
                                                                    nearbyHivesAfterDateIndex];
                                                            return HiveCardWidget(
                                                              key: Key(
                                                                  'Keyt0r_${nearbyHivesAfterDateIndex}_of_${nearbyHivesAfterDate.length}'),
                                                              hiveTitle:
                                                                  nearbyHivesAfterDateItem
                                                                      .postTitle,
                                                              hiveType:
                                                                  nearbyHivesAfterDateItem
                                                                      .hiveType,
                                                              hiveDescription:
                                                                  nearbyHivesAfterDateItem
                                                                      .postDescription,
                                                              hiveAddress:
                                                                  nearbyHivesAfterDateItem
                                                                      .formattedAddress,
                                                              startDateTime:
                                                                  nearbyHivesAfterDateItem
                                                                      .startDateTime!,
                                                              hiveImages:
                                                                  nearbyHivesAfterDateItem
                                                                      .postPhotos,
                                                              hostReference:
                                                                  nearbyHivesAfterDateItem
                                                                      .postUser!,
                                                              hiveReference:
                                                                  nearbyHivesAfterDateItem
                                                                      .reference,
                                                              hiveLatLng:
                                                                  nearbyHivesAfterDateItem
                                                                      .location,
                                                              hiveRSVP:
                                                                  nearbyHivesAfterDateItem
                                                                      .usersThatRSVP,
                                                              endDateTime:
                                                                  nearbyHivesAfterDateItem
                                                                      .endDateTime!,
                                                            );
                                                          },
                                                        );
                                                      },
                                                    ),
                                                  );
                                                } else {
                                                  return PagedListView<
                                                      DocumentSnapshot<
                                                          Object?>?,
                                                      HivesRecord>(
                                                    pagingController: _model
                                                        .setListViewController6(
                                                      HivesRecord.collection
                                                          .where(
                                                            'hiveType',
                                                            isEqualTo: FFAppState()
                                                                        .filteredHiveType ==
                                                                    'All'
                                                                ? null
                                                                : FFAppState()
                                                                    .filteredHiveType,
                                                          )
                                                          .where(
                                                            'endDateTime',
                                                            isGreaterThanOrEqualTo: FFAppState()
                                                                        .filteredDate !=
                                                                    null
                                                                ? FFAppState()
                                                                    .filteredDate
                                                                : getCurrentTimestamp,
                                                          )
                                                          .where(
                                                            'hiveSize',
                                                            isEqualTo: FFAppState()
                                                                            .filteredHiveSize !=
                                                                        ''
                                                                ? FFAppState()
                                                                    .filteredHiveSize
                                                                : null,
                                                          )
                                                          .where(
                                                            'private',
                                                            isEqualTo: false,
                                                          )
                                                          .orderBy(
                                                              'endDateTime')
                                                          .orderBy(
                                                              'numberAttendees',
                                                              descending: true),
                                                    ),
                                                    padding:
                                                        EdgeInsets.fromLTRB(
                                                      0,
                                                      0,
                                                      0,
                                                      125.0,
                                                    ),
                                                    primary: false,
                                                    shrinkWrap: true,
                                                    reverse: false,
                                                    scrollDirection:
                                                        Axis.vertical,
                                                    builderDelegate:
                                                        PagedChildBuilderDelegate<
                                                            HivesRecord>(
                                                      // Customize what your widget looks like when it's loading the first page.
                                                      firstPageProgressIndicatorBuilder:
                                                          (_) => Center(
                                                        child: SizedBox(
                                                          width: 100.0,
                                                          height: 100.0,
                                                          child: SpinKitCircle(
                                                            color: FlutterFlowTheme
                                                                    .of(context)
                                                                .primary,
                                                            size: 100.0,
                                                          ),
                                                        ),
                                                      ),
                                                      // Customize what your widget looks like when it's loading another page.
                                                      newPageProgressIndicatorBuilder:
                                                          (_) => Center(
                                                        child: SizedBox(
                                                          width: 100.0,
                                                          height: 100.0,
                                                          child: SpinKitCircle(
                                                            color: FlutterFlowTheme
                                                                    .of(context)
                                                                .primary,
                                                            size: 100.0,
                                                          ),
                                                        ),
                                                      ),
                                                      noItemsFoundIndicatorBuilder:
                                                          (_) => Container(
                                                        height:
                                                            MediaQuery.sizeOf(
                                                                        context)
                                                                    .height *
                                                                0.5,
                                                        child:
                                                            NoHivesFilteringWidget(),
                                                      ),
                                                      itemBuilder: (context, _,
                                                          listViewIndex) {
                                                        final listViewHivesRecord =
                                                            _model.listViewPagingController6!
                                                                    .itemList![
                                                                listViewIndex];
                                                        return HiveCardWidget(
                                                          key: Key(
                                                              'Keya6e_${listViewIndex}_of_${_model.listViewPagingController6!.itemList!.length}'),
                                                          hiveTitle:
                                                              listViewHivesRecord
                                                                  .postTitle,
                                                          hiveType:
                                                              listViewHivesRecord
                                                                  .hiveType,
                                                          hiveDescription:
                                                              listViewHivesRecord
                                                                  .postDescription,
                                                          hiveAddress:
                                                              listViewHivesRecord
                                                                  .formattedAddress,
                                                          startDateTime:
                                                              listViewHivesRecord
                                                                  .startDateTime!,
                                                          hiveImages:
                                                              listViewHivesRecord
                                                                  .postPhotos,
                                                          hostReference:
                                                              listViewHivesRecord
                                                                  .postUser!,
                                                          hiveReference:
                                                              listViewHivesRecord
                                                                  .reference,
                                                          hiveLatLng:
                                                              listViewHivesRecord
                                                                  .location,
                                                          hiveRSVP:
                                                              listViewHivesRecord
                                                                  .usersThatRSVP,
                                                          endDateTime:
                                                              listViewHivesRecord
                                                                  .endDateTime!,
                                                        );
                                                      },
                                                    ),
                                                  );
                                                }
                                              },
                                            );
                                          }
                                        },
                                      );
                                    }
                                  },
                                ),
                              ].divide(SizedBox(height: 8.0)),
                            ),
                          ),
                        );
                      } else {
                        return RefreshIndicator(
                          key: Key('RefreshIndicator_e6r2xtmi'),
                          color: FlutterFlowTheme.of(context).primary,
                          onRefresh: () async {
                            logFirebaseEvent(
                                'HOME_Column_2xaj5lco_ON_PULL_TO_REFRESH');
                            logFirebaseEvent('Column_rebuild_page');
                            safeSetState(() {});
                          },
                          child: SingleChildScrollView(
                            physics: const AlwaysScrollableScrollPhysics(),
                            child: Column(
                              mainAxisSize: MainAxisSize.max,
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Align(
                                  alignment: AlignmentDirectional(0.0, 0.0),
                                  child: Lottie.asset(
                                    'assets/jsons/Animation_-_1749575284799.json',
                                    width: 150.0,
                                    height: 150.0,
                                    fit: BoxFit.contain,
                                    animate: true,
                                  ),
                                ),
                              ]
                                  .addToStart(SizedBox(height: 200.0))
                                  .addToEnd(SizedBox(height: 100.0)),
                            ),
                          ),
                        );
                      }
                    },
                  ),
                  if (!(_model.textFieldFocusNode1?.hasFocus ?? false))
                    Align(
                      alignment: AlignmentDirectional(0.0, 1.0),
                      child: wrapWithModel(
                        model: _model.navBarModel,
                        updateCallback: () => safeSetState(() {}),
                        child: NavBarWidget(),
                      ),
                    ),
                  Align(
                    alignment: AlignmentDirectional(1.0, 1.0),
                    child: Padding(
                      padding:
                          EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 10.0, 120.0),
                      child: InkWell(
                        splashColor: Colors.transparent,
                        focusColor: Colors.transparent,
                        hoverColor: Colors.transparent,
                        highlightColor: Colors.transparent,
                        onTap: () async {
                          logFirebaseEvent(
                              'HOME_PAGE_Container_slst1zez_ON_TAP');
                          if (FFDevEnvironmentValues()
                                  .isDevelopmentEnvironment ||
                              valueOrDefault<bool>(
                                  currentUserDocument?.isAdmin, false)) {
                            logFirebaseEvent('Container_navigate_to');

                            context.pushNamed(SettingsWidget.routeName);
                          } else {
                            logFirebaseEvent('Container_bottom_sheet');
                            await showModalBottomSheet(
                              isScrollControlled: true,
                              backgroundColor: Colors.transparent,
                              enableDrag: false,
                              context: context,
                              builder: (context) {
                                return GestureDetector(
                                  onTap: () {
                                    FocusScope.of(context).unfocus();
                                    FocusManager.instance.primaryFocus
                                        ?.unfocus();
                                  },
                                  child: Padding(
                                    padding: MediaQuery.viewInsetsOf(context),
                                    child: HiverSurveyWidget(),
                                  ),
                                );
                              },
                            ).then((value) => safeSetState(() {}));
                          }
                        },
                        child: Container(
                          width: 65.0,
                          height: 65.0,
                          decoration: BoxDecoration(
                            color: FlutterFlowTheme.of(context).primary,
                            boxShadow: [
                              BoxShadow(
                                blurRadius: 4.0,
                                color: Color(0x33000000),
                                offset: Offset(
                                  0.0,
                                  2.0,
                                ),
                              )
                            ],
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            Icons.feedback_rounded,
                            color:
                                FlutterFlowTheme.of(context).primaryBackground,
                            size: 35.0,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
