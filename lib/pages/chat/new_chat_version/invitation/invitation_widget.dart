import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/backend/push_notifications/push_notifications_util.dart';
import '/components/reusable/no_accepted_hive_invites/no_accepted_hive_invites_widget.dart';
import '/components/reusable/no_hive_invites/no_hive_invites_widget.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/custom_code/actions/index.dart' as actions;
import '/index.dart';
import 'package:collection/collection.dart';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:google_fonts/google_fonts.dart';
import 'invitation_model.dart';
export 'invitation_model.dart';

class InvitationWidget extends StatefulWidget {
  const InvitationWidget({super.key});

  static String routeName = 'invitation';
  static String routePath = '/invitation';

  @override
  State<InvitationWidget> createState() => _InvitationWidgetState();
}

class _InvitationWidgetState extends State<InvitationWidget> {
  late InvitationModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => InvitationModel());

    logFirebaseEvent('screen_view', parameters: {'screen_name': 'invitation'});
    // On page load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      logFirebaseEvent('INVITATION_PAGE_invitation_ON_INIT_STATE');
      await Future.wait([
        Future(() async {
          logFirebaseEvent('invitation_firestore_query');
          _model.pendingInvites = await queryNotificationsRecordOnce(
            parent: currentUserReference,
            queryBuilder: (notificationsRecord) => notificationsRecord
                .where(
                  'notification_type',
                  isEqualTo: FFAppConstants.NotificationTypeHiveInvite,
                )
                .where(
                  'acceptanceStatus',
                  isEqualTo: 'Pending',
                )
                .orderBy('timestamp', descending: true),
          );
          logFirebaseEvent('invitation_custom_action');
          _model.filteredPendingDocs = await actions.filterPendingHives(
            _model.pendingInvites!.map((e) => e.reference).toList().toList(),
            getCurrentTimestamp,
          );
          logFirebaseEvent('invitation_update_page_state');
          _model.pendingHivesList =
              _model.filteredPendingDocs!.toList().cast<DocumentReference>();
          safeSetState(() {});
        }),
        Future(() async {
          logFirebaseEvent('invitation_firestore_query');
          _model.hivesWithRSVPList = await queryHivesRecordOnce(
            queryBuilder: (hivesRecord) => hivesRecord.where(Filter.or(
              Filter(
                'post_user',
                isEqualTo: currentUserReference,
              ),
              Filter(
                'usersThatRSVP',
                arrayContains: currentUserReference,
              ),
            )),
          );
          for (int loop1Index = 0;
              loop1Index < _model.hivesWithRSVPList!.length;
              loop1Index++) {
            final currentLoop1Item = _model.hivesWithRSVPList![loop1Index];
            if (getCurrentTimestamp < currentLoop1Item.endDateTime!) {
              logFirebaseEvent('invitation_update_page_state');
              _model.addToAllAcceptedHivesList(currentLoop1Item);
              safeSetState(() {});
            }
          }
          logFirebaseEvent('invitation_firestore_query');
          _model.acceptedInvites = await queryNotificationsRecordOnce(
            parent: currentUserReference,
            queryBuilder: (notificationsRecord) => notificationsRecord
                .where(
                  'notification_type',
                  isEqualTo: FFAppConstants.NotificationTypeHiveInvite,
                )
                .where(
                  'acceptanceStatus',
                  isEqualTo: 'Seen',
                )
                .orderBy('timestamp', descending: true),
          );
          logFirebaseEvent('invitation_custom_action');
          _model.filteredAcceptedDocs = await actions.filterAcceptedHives(
            _model.acceptedInvites!.map((e) => e.reference).toList().toList(),
            getCurrentTimestamp,
            currentUserReference!,
          );
          logFirebaseEvent('invitation_update_page_state');
          _model.acceptedHivesList =
              _model.filteredAcceptedDocs!.toList().cast<DocumentReference>();
          safeSetState(() {});
          if (_model.acceptedHivesList.isNotEmpty) {
            for (int loop2Index = 0;
                loop2Index < _model.acceptedHivesList.length;
                loop2Index++) {
              final currentLoop2Item = _model.acceptedHivesList[loop2Index];
              logFirebaseEvent('invitation_backend_call');
              _model.readNotfDoc1 =
                  await NotificationsRecord.getDocumentOnce(currentLoop2Item);
              logFirebaseEvent('invitation_backend_call');
              _model.readHiveRef1 = await HivesRecord.getDocumentOnce(
                  _model.readNotfDoc1!.hiveRef!);
              if (((_model.readHiveRef1?.postUser == currentUserReference) ||
                      _model.readHiveRef1!.usersThatRSVP
                          .contains(currentUserReference)) &&
                  (getCurrentTimestamp < _model.readHiveRef1!.endDateTime!)) {
                logFirebaseEvent('invitation_update_page_state');
                _model.addToAllAcceptedHivesList(_model.readHiveRef1!);
                safeSetState(() {});
              }
            }
          }
        }),
      ]);
    });

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        key: scaffoldKey,
        backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
        appBar: PreferredSize(
          preferredSize: Size.fromHeight(70.0),
          child: AppBar(
            backgroundColor: FlutterFlowTheme.of(context).secondaryBackground,
            automaticallyImplyLeading: false,
            leading: FlutterFlowIconButton(
              borderColor: Colors.transparent,
              borderRadius: 8.0,
              buttonSize: 40.0,
              icon: Icon(
                Icons.chevron_left,
                color: FlutterFlowTheme.of(context).primary,
                size: 24.0,
              ),
              onPressed: () async {
                logFirebaseEvent('INVITATION_PAGE_chevron_left_ICN_ON_TAP');
                logFirebaseEvent('IconButton_navigate_back');
                context.safePop();
              },
            ),
            title: Text(
              'Invitation',
              style: FlutterFlowTheme.of(context).bodyMedium.override(
                    font: GoogleFonts.poppins(
                      fontWeight: FontWeight.bold,
                      fontStyle:
                          FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                    ),
                    color: FlutterFlowTheme.of(context).primary,
                    fontSize: 28.0,
                    letterSpacing: 0.0,
                    fontWeight: FontWeight.bold,
                    fontStyle:
                        FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                  ),
            ),
            actions: [
              Padding(
                padding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 15.0, 0.0),
                child: InkWell(
                  splashColor: Colors.transparent,
                  focusColor: Colors.transparent,
                  hoverColor: Colors.transparent,
                  highlightColor: Colors.transparent,
                  onTap: () async {
                    logFirebaseEvent('INVITATION_PAGE_Icon_1ocdjea6_ON_TAP');
                    logFirebaseEvent('Icon_navigate_to');

                    context.pushNamed(HistoryWidget.routeName);
                  },
                  child: Icon(
                    Icons.history,
                    color: FlutterFlowTheme.of(context).primary,
                    size: 24.0,
                  ),
                ),
              ),
            ],
            centerTitle: false,
            elevation: 0.0,
          ),
        ),
        body: SafeArea(
          top: true,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.max,
              children: [
                Align(
                  alignment: AlignmentDirectional(-1.0, -1.0),
                  child: Padding(
                    padding:
                        EdgeInsetsDirectional.fromSTEB(15.0, 0.0, 0.0, 0.0),
                    child: Text(
                      'Pending Invitations (${_model.pendingHivesList.length.toString()})',
                      style: FlutterFlowTheme.of(context).bodyMedium.override(
                            font: GoogleFonts.poppins(
                              fontWeight: FontWeight.bold,
                              fontStyle: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .fontStyle,
                            ),
                            color: FlutterFlowTheme.of(context).primary,
                            fontSize: 18.0,
                            letterSpacing: 0.0,
                            fontWeight: FontWeight.bold,
                            fontStyle: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .fontStyle,
                          ),
                    ),
                  ),
                ),
                StreamBuilder<List<NotificationsRecord>>(
                  stream: queryNotificationsRecord(
                    parent: currentUserReference,
                    queryBuilder: (notificationsRecord) => notificationsRecord
                        .where(
                          'notification_type',
                          isEqualTo: FFAppConstants.NotificationTypeHiveInvite,
                        )
                        .where(
                          'acceptanceStatus',
                          isEqualTo: 'Pending',
                        )
                        .orderBy('timestamp', descending: true),
                  ),
                  builder: (context, snapshot) {
                    // Customize what your widget looks like when it's loading.
                    if (!snapshot.hasData) {
                      return Center(
                        child: SizedBox(
                          width: 100.0,
                          height: 100.0,
                          child: SpinKitCircle(
                            color: FlutterFlowTheme.of(context).primary,
                            size: 100.0,
                          ),
                        ),
                      );
                    }
                    List<NotificationsRecord>
                        pendingSectionNotificationsRecordList = snapshot.data!;

                    return Container(
                      decoration: BoxDecoration(
                        color: FlutterFlowTheme.of(context).secondaryBackground,
                      ),
                      child: Container(
                        decoration: BoxDecoration(
                          color:
                              FlutterFlowTheme.of(context).secondaryBackground,
                        ),
                        child: Column(
                          mainAxisSize: MainAxisSize.max,
                          children: [
                            if (pendingSectionNotificationsRecordList.length !=
                                0)
                              Builder(
                                builder: (context) {
                                  final allPendingHives =
                                      pendingSectionNotificationsRecordList
                                          .toList();

                                  return ListView.separated(
                                    padding: EdgeInsets.fromLTRB(
                                      0,
                                      15.0,
                                      0,
                                      0,
                                    ),
                                    shrinkWrap: true,
                                    scrollDirection: Axis.vertical,
                                    itemCount: allPendingHives.length,
                                    separatorBuilder: (_, __) =>
                                        SizedBox(height: 15.0),
                                    itemBuilder:
                                        (context, allPendingHivesIndex) {
                                      final allPendingHivesItem =
                                          allPendingHives[allPendingHivesIndex];
                                      return StreamBuilder<HivesRecord>(
                                        stream: HivesRecord.getDocument(
                                            allPendingHivesItem.hiveRef!),
                                        builder: (context, snapshot) {
                                          // Customize what your widget looks like when it's loading.
                                          if (!snapshot.hasData) {
                                            return Center(
                                              child: SizedBox(
                                                width: 100.0,
                                                height: 100.0,
                                                child: SpinKitCircle(
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .primary,
                                                  size: 100.0,
                                                ),
                                              ),
                                            );
                                          }

                                          final containerHivesRecord =
                                              snapshot.data!;

                                          return Container(
                                            decoration: BoxDecoration(),
                                            child: Visibility(
                                              visible: getCurrentTimestamp <
                                                  containerHivesRecord
                                                      .endDateTime!,
                                              child: Row(
                                                mainAxisSize: MainAxisSize.max,
                                                mainAxisAlignment:
                                                    MainAxisAlignment
                                                        .spaceBetween,
                                                children: [
                                                  InkWell(
                                                    splashColor:
                                                        Colors.transparent,
                                                    focusColor:
                                                        Colors.transparent,
                                                    hoverColor:
                                                        Colors.transparent,
                                                    highlightColor:
                                                        Colors.transparent,
                                                    onTap: () async {
                                                      logFirebaseEvent(
                                                          'INVITATION_PAGE_Row_4bz4svqe_ON_TAP');
                                                      logFirebaseEvent(
                                                          'Row_navigate_to');

                                                      context.pushNamed(
                                                        DetailHiveWidget
                                                            .routeName,
                                                        queryParameters: {
                                                          'hiveRef':
                                                              serializeParam(
                                                            containerHivesRecord
                                                                .reference,
                                                            ParamType
                                                                .DocumentReference,
                                                          ),
                                                        }.withoutNulls,
                                                      );
                                                    },
                                                    child: Row(
                                                      mainAxisSize:
                                                          MainAxisSize.max,
                                                      children: [
                                                        Padding(
                                                          padding:
                                                              EdgeInsetsDirectional
                                                                  .fromSTEB(
                                                                      15.0,
                                                                      0.0,
                                                                      0.0,
                                                                      0.0),
                                                          child: Column(
                                                            mainAxisSize:
                                                                MainAxisSize
                                                                    .max,
                                                            children: [
                                                              Container(
                                                                decoration:
                                                                    BoxDecoration(
                                                                  color: FlutterFlowTheme.of(
                                                                          context)
                                                                      .primary,
                                                                  borderRadius:
                                                                      BorderRadius
                                                                          .circular(
                                                                              8.0),
                                                                  border: Border
                                                                      .all(
                                                                    color: FlutterFlowTheme.of(
                                                                            context)
                                                                        .primary,
                                                                    width: 1.0,
                                                                  ),
                                                                ),
                                                                child:
                                                                    ClipRRect(
                                                                  borderRadius:
                                                                      BorderRadius
                                                                          .circular(
                                                                              8.0),
                                                                  child: Image
                                                                      .network(
                                                                    containerHivesRecord.postPhotos.firstOrNull !=
                                                                                null &&
                                                                            containerHivesRecord.postPhotos.firstOrNull !=
                                                                                ''
                                                                        ? containerHivesRecord
                                                                            .postPhotos
                                                                            .firstOrNull!
                                                                        : FFAppConstants
                                                                            .defaultProfilePic,
                                                                    width: 60.0,
                                                                    height:
                                                                        60.0,
                                                                    fit: BoxFit
                                                                        .cover,
                                                                  ),
                                                                ),
                                                              ),
                                                            ],
                                                          ),
                                                        ),
                                                        Padding(
                                                          padding:
                                                              EdgeInsetsDirectional
                                                                  .fromSTEB(
                                                                      10.0,
                                                                      0.0,
                                                                      0.0,
                                                                      0.0),
                                                          child: Container(
                                                            constraints:
                                                                BoxConstraints(
                                                              maxWidth: 140.0,
                                                            ),
                                                            decoration:
                                                                BoxDecoration(),
                                                            child: Column(
                                                              mainAxisSize:
                                                                  MainAxisSize
                                                                      .max,
                                                              crossAxisAlignment:
                                                                  CrossAxisAlignment
                                                                      .start,
                                                              children: [
                                                                Text(
                                                                  containerHivesRecord
                                                                      .postTitle,
                                                                  textAlign:
                                                                      TextAlign
                                                                          .start,
                                                                  style: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .override(
                                                                        font: GoogleFonts
                                                                            .poppins(
                                                                          fontWeight:
                                                                              FontWeight.bold,
                                                                          fontStyle: FlutterFlowTheme.of(context)
                                                                              .bodyMedium
                                                                              .fontStyle,
                                                                        ),
                                                                        color: FlutterFlowTheme.of(context)
                                                                            .primaryText,
                                                                        fontSize:
                                                                            16.0,
                                                                        letterSpacing:
                                                                            0.0,
                                                                        fontWeight:
                                                                            FontWeight.bold,
                                                                        fontStyle: FlutterFlowTheme.of(context)
                                                                            .bodyMedium
                                                                            .fontStyle,
                                                                      ),
                                                                ),
                                                                Text(
                                                                  'Hosted By ${containerHivesRecord.hostName}',
                                                                  textAlign:
                                                                      TextAlign
                                                                          .start,
                                                                  maxLines: 2,
                                                                  style: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .override(
                                                                        font: GoogleFonts
                                                                            .poppins(
                                                                          fontWeight:
                                                                              FontWeight.w500,
                                                                          fontStyle: FlutterFlowTheme.of(context)
                                                                              .bodyMedium
                                                                              .fontStyle,
                                                                        ),
                                                                        color: Color(
                                                                            0xFF989898),
                                                                        fontSize:
                                                                            12.0,
                                                                        letterSpacing:
                                                                            0.0,
                                                                        fontWeight:
                                                                            FontWeight.w500,
                                                                        fontStyle: FlutterFlowTheme.of(context)
                                                                            .bodyMedium
                                                                            .fontStyle,
                                                                      ),
                                                                ),
                                                                Text(
                                                                  valueOrDefault<
                                                                      String>(
                                                                    dateTimeFormat(
                                                                      "yMMMd",
                                                                      containerHivesRecord
                                                                          .startDateTime,
                                                                      locale: FFLocalizations.of(
                                                                              context)
                                                                          .languageCode,
                                                                    ),
                                                                    'June 7, 2025',
                                                                  ),
                                                                  textAlign:
                                                                      TextAlign
                                                                          .start,
                                                                  style: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .override(
                                                                        font: GoogleFonts
                                                                            .poppins(
                                                                          fontWeight:
                                                                              FontWeight.w500,
                                                                          fontStyle: FlutterFlowTheme.of(context)
                                                                              .bodyMedium
                                                                              .fontStyle,
                                                                        ),
                                                                        color: Color(
                                                                            0xFF989898),
                                                                        fontSize:
                                                                            12.0,
                                                                        letterSpacing:
                                                                            0.0,
                                                                        fontWeight:
                                                                            FontWeight.w500,
                                                                        fontStyle: FlutterFlowTheme.of(context)
                                                                            .bodyMedium
                                                                            .fontStyle,
                                                                      ),
                                                                ),
                                                              ],
                                                            ),
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                  Padding(
                                                    padding:
                                                        EdgeInsetsDirectional
                                                            .fromSTEB(0.0, 0.0,
                                                                15.0, 0.0),
                                                    child: Column(
                                                      mainAxisSize:
                                                          MainAxisSize.max,
                                                      children: [
                                                        Row(
                                                          mainAxisSize:
                                                              MainAxisSize.max,
                                                          mainAxisAlignment:
                                                              MainAxisAlignment
                                                                  .end,
                                                          children: [
                                                            FFButtonWidget(
                                                              onPressed:
                                                                  () async {
                                                                logFirebaseEvent(
                                                                    'INVITATION_PAGE_ACCEPT_BTN_ON_TAP');
                                                                logFirebaseEvent(
                                                                    'Button_backend_call');

                                                                await allPendingHivesItem
                                                                    .hiveRef!
                                                                    .update({
                                                                  ...mapToFirestore(
                                                                    {
                                                                      'usersThatRSVP':
                                                                          FieldValue
                                                                              .arrayUnion([
                                                                        currentUserReference
                                                                      ]),
                                                                    },
                                                                  ),
                                                                });
                                                                logFirebaseEvent(
                                                                    'Button_backend_call');

                                                                await allPendingHivesItem
                                                                    .reference
                                                                    .update(
                                                                        createNotificationsRecordData(
                                                                  acceptanceStatus:
                                                                      'Seen',
                                                                ));
                                                                logFirebaseEvent(
                                                                    'Button_trigger_push_notification');
                                                                triggerPushNotification(
                                                                  notificationTitle:
                                                                      'Attendee Joined',
                                                                  notificationText:
                                                                      '${valueOrDefault(currentUserDocument?.name, '')} just joined your hive!',
                                                                  notificationImageUrl:
                                                                      containerHivesRecord
                                                                          .postPhotos
                                                                          .firstOrNull,
                                                                  notificationSound:
                                                                      'default',
                                                                  userRefs: [
                                                                    containerHivesRecord
                                                                        .postUser!
                                                                  ],
                                                                  initialPageName:
                                                                      'detailHive',
                                                                  parameterData: {
                                                                    'hiveRef':
                                                                        containerHivesRecord
                                                                            .reference,
                                                                  },
                                                                );
                                                              },
                                                              text: 'Accept',
                                                              options:
                                                                  FFButtonOptions(
                                                                width: 70.0,
                                                                height: 25.0,
                                                                padding:
                                                                    EdgeInsetsDirectional
                                                                        .fromSTEB(
                                                                            0.0,
                                                                            0.0,
                                                                            0.0,
                                                                            0.0),
                                                                iconPadding:
                                                                    EdgeInsetsDirectional
                                                                        .fromSTEB(
                                                                            0.0,
                                                                            0.0,
                                                                            0.0,
                                                                            0.0),
                                                                color: FlutterFlowTheme.of(
                                                                        context)
                                                                    .primary,
                                                                textStyle: FlutterFlowTheme.of(
                                                                        context)
                                                                    .titleSmall
                                                                    .override(
                                                                      font: GoogleFonts
                                                                          .poppins(
                                                                        fontWeight:
                                                                            FontWeight.w500,
                                                                        fontStyle: FlutterFlowTheme.of(context)
                                                                            .titleSmall
                                                                            .fontStyle,
                                                                      ),
                                                                      color: Colors
                                                                          .white,
                                                                      fontSize:
                                                                          10.0,
                                                                      letterSpacing:
                                                                          0.0,
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .w500,
                                                                      fontStyle: FlutterFlowTheme.of(
                                                                              context)
                                                                          .titleSmall
                                                                          .fontStyle,
                                                                    ),
                                                                elevation: 0.0,
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                            25.0),
                                                              ),
                                                            ),
                                                            FFButtonWidget(
                                                              onPressed:
                                                                  () async {
                                                                logFirebaseEvent(
                                                                    'INVITATION_PAGE_DECLINE_BTN_ON_TAP');
                                                                logFirebaseEvent(
                                                                    'Button_backend_call');

                                                                await allPendingHivesItem
                                                                    .reference
                                                                    .update(
                                                                        createNotificationsRecordData(
                                                                  acceptanceStatus:
                                                                      'Seen',
                                                                ));
                                                              },
                                                              text: 'Decline',
                                                              options:
                                                                  FFButtonOptions(
                                                                width: 70.0,
                                                                height: 25.0,
                                                                padding:
                                                                    EdgeInsetsDirectional
                                                                        .fromSTEB(
                                                                            0.0,
                                                                            0.0,
                                                                            0.0,
                                                                            0.0),
                                                                iconPadding:
                                                                    EdgeInsetsDirectional
                                                                        .fromSTEB(
                                                                            0.0,
                                                                            0.0,
                                                                            0.0,
                                                                            0.0),
                                                                color: Color(
                                                                    0xFFDCD8D8),
                                                                textStyle: FlutterFlowTheme.of(
                                                                        context)
                                                                    .titleSmall
                                                                    .override(
                                                                      font: GoogleFonts
                                                                          .poppins(
                                                                        fontWeight:
                                                                            FontWeight.w500,
                                                                        fontStyle: FlutterFlowTheme.of(context)
                                                                            .titleSmall
                                                                            .fontStyle,
                                                                      ),
                                                                      color: FlutterFlowTheme.of(
                                                                              context)
                                                                          .primaryText,
                                                                      fontSize:
                                                                          10.0,
                                                                      letterSpacing:
                                                                          0.0,
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .w500,
                                                                      fontStyle: FlutterFlowTheme.of(
                                                                              context)
                                                                          .titleSmall
                                                                          .fontStyle,
                                                                    ),
                                                                elevation: 0.0,
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                            25.0),
                                                              ),
                                                            ),
                                                          ].divide(SizedBox(
                                                              width: 5.0)),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          );
                                        },
                                      );
                                    },
                                  );
                                },
                              ),
                            if ((pendingSectionNotificationsRecordList.length ==
                                    0) ||
                                (_model.pendingHivesList.length == 0))
                              Padding(
                                padding: EdgeInsetsDirectional.fromSTEB(
                                    0.0, 15.0, 0.0, 0.0),
                                child: Container(
                                  decoration: BoxDecoration(
                                    color: FlutterFlowTheme.of(context)
                                        .secondaryBackground,
                                  ),
                                  child: wrapWithModel(
                                    model: _model.noHiveInvitesModel,
                                    updateCallback: () => safeSetState(() {}),
                                    child: NoHiveInvitesWidget(),
                                  ),
                                ),
                              ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
                Align(
                  alignment: AlignmentDirectional(-1.0, -1.0),
                  child: Padding(
                    padding:
                        EdgeInsetsDirectional.fromSTEB(15.0, 30.0, 0.0, 0.0),
                    child: Text(
                      'Upcoming Hives (${_model.allAcceptedHivesList.length.toString()})',
                      style: FlutterFlowTheme.of(context).bodyMedium.override(
                            font: GoogleFonts.poppins(
                              fontWeight: FontWeight.bold,
                              fontStyle: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .fontStyle,
                            ),
                            color: FlutterFlowTheme.of(context).primary,
                            fontSize: 18.0,
                            letterSpacing: 0.0,
                            fontWeight: FontWeight.bold,
                            fontStyle: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .fontStyle,
                          ),
                    ),
                  ),
                ),
                Container(
                  decoration: BoxDecoration(
                    color: FlutterFlowTheme.of(context).secondaryBackground,
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.max,
                    children: [
                      if ((_model.allAcceptedHivesList.length != 0) ||
                          (_model.allAcceptedHivesList.isNotEmpty))
                        Builder(
                          builder: (context) {
                            final allAcceptedHives =
                                _model.allAcceptedHivesList.toList();

                            return ListView.separated(
                              padding: EdgeInsets.fromLTRB(
                                0,
                                15.0,
                                0,
                                0,
                              ),
                              shrinkWrap: true,
                              scrollDirection: Axis.vertical,
                              itemCount: allAcceptedHives.length,
                              separatorBuilder: (_, __) =>
                                  SizedBox(height: 15.0),
                              itemBuilder: (context, allAcceptedHivesIndex) {
                                final allAcceptedHivesItem =
                                    allAcceptedHives[allAcceptedHivesIndex];
                                return Container(
                                  decoration: BoxDecoration(),
                                  child: Visibility(
                                    visible: getCurrentTimestamp <
                                        allAcceptedHivesItem.endDateTime!,
                                    child: Row(
                                      mainAxisSize: MainAxisSize.max,
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        InkWell(
                                          splashColor: Colors.transparent,
                                          focusColor: Colors.transparent,
                                          hoverColor: Colors.transparent,
                                          highlightColor: Colors.transparent,
                                          onTap: () async {
                                            logFirebaseEvent(
                                                'INVITATION_PAGE_Row_cewcrp3i_ON_TAP');
                                            logFirebaseEvent('Row_navigate_to');

                                            context.pushNamed(
                                              DetailHiveWidget.routeName,
                                              queryParameters: {
                                                'hiveRef': serializeParam(
                                                  allAcceptedHivesItem
                                                      .reference,
                                                  ParamType.DocumentReference,
                                                ),
                                              }.withoutNulls,
                                            );
                                          },
                                          child: Row(
                                            mainAxisSize: MainAxisSize.max,
                                            children: [
                                              Padding(
                                                padding: EdgeInsetsDirectional
                                                    .fromSTEB(
                                                        15.0, 0.0, 0.0, 0.0),
                                                child: Column(
                                                  mainAxisSize:
                                                      MainAxisSize.max,
                                                  children: [
                                                    Container(
                                                      decoration: BoxDecoration(
                                                        color:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .primary,
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(8.0),
                                                        border: Border.all(
                                                          color: FlutterFlowTheme
                                                                  .of(context)
                                                              .primary,
                                                          width: 1.0,
                                                        ),
                                                      ),
                                                      child: ClipRRect(
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(8.0),
                                                        child: Image.network(
                                                          allAcceptedHivesItem
                                                                          .postPhotos
                                                                          .firstOrNull !=
                                                                      null &&
                                                                  allAcceptedHivesItem
                                                                          .postPhotos
                                                                          .firstOrNull !=
                                                                      ''
                                                              ? allAcceptedHivesItem
                                                                  .postPhotos
                                                                  .firstOrNull!
                                                              : FFAppConstants
                                                                  .defaultProfilePic,
                                                          width: 60.0,
                                                          height: 60.0,
                                                          fit: BoxFit.cover,
                                                        ),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                              Padding(
                                                padding: EdgeInsetsDirectional
                                                    .fromSTEB(
                                                        10.0, 0.0, 0.0, 0.0),
                                                child: Container(
                                                  decoration: BoxDecoration(),
                                                  child: Column(
                                                    mainAxisSize:
                                                        MainAxisSize.max,
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      Text(
                                                        allAcceptedHivesItem
                                                            .postTitle,
                                                        textAlign:
                                                            TextAlign.start,
                                                        style:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .override(
                                                                  font: GoogleFonts
                                                                      .poppins(
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .bold,
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodyMedium
                                                                        .fontStyle,
                                                                  ),
                                                                  color: FlutterFlowTheme.of(
                                                                          context)
                                                                      .primaryText,
                                                                  fontSize:
                                                                      16.0,
                                                                  letterSpacing:
                                                                      0.0,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .bold,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .fontStyle,
                                                                ),
                                                      ),
                                                      Text(
                                                        'Hosted By ${allAcceptedHivesItem.hostName}',
                                                        textAlign:
                                                            TextAlign.start,
                                                        maxLines: 2,
                                                        style: FlutterFlowTheme
                                                                .of(context)
                                                            .bodyMedium
                                                            .override(
                                                              font: GoogleFonts
                                                                  .poppins(
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w500,
                                                                fontStyle: FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .fontStyle,
                                                              ),
                                                              color: Color(
                                                                  0xFF989898),
                                                              fontSize: 12.0,
                                                              letterSpacing:
                                                                  0.0,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w500,
                                                              fontStyle:
                                                                  FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .fontStyle,
                                                            ),
                                                      ),
                                                      Text(
                                                        dateTimeFormat(
                                                          "yMMMd",
                                                          allAcceptedHivesItem
                                                              .startDateTime!,
                                                          locale:
                                                              FFLocalizations.of(
                                                                      context)
                                                                  .languageCode,
                                                        ),
                                                        textAlign:
                                                            TextAlign.start,
                                                        style: FlutterFlowTheme
                                                                .of(context)
                                                            .bodyMedium
                                                            .override(
                                                              font: GoogleFonts
                                                                  .poppins(
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w500,
                                                                fontStyle: FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .fontStyle,
                                                              ),
                                                              color: Color(
                                                                  0xFF989898),
                                                              fontSize: 12.0,
                                                              letterSpacing:
                                                                  0.0,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w500,
                                                              fontStyle:
                                                                  FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .fontStyle,
                                                            ),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                );
                              },
                            );
                          },
                        ),
                      if ((_model.allAcceptedHivesList.length == 0) ||
                          !(_model.allAcceptedHivesList.isNotEmpty))
                        Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(
                              0.0, 15.0, 0.0, 0.0),
                          child: Container(
                            decoration: BoxDecoration(
                              color: FlutterFlowTheme.of(context)
                                  .secondaryBackground,
                            ),
                            child: wrapWithModel(
                              model: _model.noAcceptedHiveInvitesModel,
                              updateCallback: () => safeSetState(() {}),
                              child: NoAcceptedHiveInvitesWidget(),
                            ),
                          ),
                        ),
                    ],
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
