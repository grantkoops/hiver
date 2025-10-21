import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/backend/firebase_storage/storage.dart';
import '/backend/push_notifications/push_notifications_util.dart';
import '/components/show_create_options_widget.dart';
import '/flutter_flow/flutter_flow_expanded_image_view.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/upload_data.dart';
import '/pages/chat/pin_message/pin_message_widget.dart';
import '/custom_code/actions/index.dart' as actions;
import '/flutter_flow/custom_functions.dart' as functions;
import '/index.dart';
import 'package:auto_size_text/auto_size_text.dart';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'hive_messenger_model.dart';
export 'hive_messenger_model.dart';

class HiveMessengerWidget extends StatefulWidget {
  const HiveMessengerWidget({
    super.key,
    required this.hiveRef,
  });

  final HiveChatRecord? hiveRef;

  static String routeName = 'hiveMessenger';
  static String routePath = '/AuthUserMessage';

  @override
  State<HiveMessengerWidget> createState() => _HiveMessengerWidgetState();
}

class _HiveMessengerWidgetState extends State<HiveMessengerWidget> {
  late HiveMessengerModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => HiveMessengerModel());

    logFirebaseEvent('screen_view',
        parameters: {'screen_name': 'hiveMessenger'});
    // On page load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      logFirebaseEvent('HIVE_MESSENGER_hiveMessenger_ON_INIT_STA');
      if (currentUserReference != widget.hiveRef?.userAuth) {
        logFirebaseEvent('hiveMessenger_update_page_state');
        _model.addToGroupMembers(widget.hiveRef!.userAuth!);
        safeSetState(() {});
      }
      for (int loop1Index = 0;
          loop1Index < widget.hiveRef!.userOther.length;
          loop1Index++) {
        final currentLoop1Item = widget.hiveRef!.userOther[loop1Index];
        if (currentUserReference != currentLoop1Item) {
          logFirebaseEvent('hiveMessenger_update_page_state');
          _model.addToGroupMembers(currentLoop1Item);
          safeSetState(() {});
        }
      }
    });

    _model.chatTextController ??= TextEditingController();
    _model.chatFocusNode ??= FocusNode();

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

    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        key: scaffoldKey,
        backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
        body: SafeArea(
          top: true,
          child: Column(
            mainAxisSize: MainAxisSize.max,
            children: [
              Column(
                mainAxisSize: MainAxisSize.max,
                children: [
                  StreamBuilder<HiveChatRecord>(
                    stream:
                        HiveChatRecord.getDocument(widget.hiveRef!.reference),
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

                      final rowHiveChatRecord = snapshot.data!;

                      return Row(
                        mainAxisSize: MainAxisSize.max,
                        children: [
                          Padding(
                            padding: EdgeInsetsDirectional.fromSTEB(
                                10.0, 0.0, 0.0, 0.0),
                            child: InkWell(
                              splashColor: Colors.transparent,
                              focusColor: Colors.transparent,
                              hoverColor: Colors.transparent,
                              highlightColor: Colors.transparent,
                              onTap: () async {
                                logFirebaseEvent(
                                    'HIVE_MESSENGER_PAGE_Icon_4x1a1cg1_ON_TAP');
                                if (FFAppState().previousPage == 'messages') {
                                  logFirebaseEvent('Icon_navigate_to');

                                  context.pushNamed(MessagesWidget.routeName);
                                } else {
                                  logFirebaseEvent('Icon_navigate_back');
                                  context.safePop();
                                }
                              },
                              child: Icon(
                                Icons.chevron_left,
                                color: FlutterFlowTheme.of(context).primary,
                                size: 24.0,
                              ),
                            ),
                          ),
                          Align(
                            alignment: AlignmentDirectional(0.0, 1.0),
                            child: Container(
                              width: MediaQuery.sizeOf(context).width * 0.15,
                              height: MediaQuery.sizeOf(context).width * 0.15,
                              decoration: BoxDecoration(
                                color: FlutterFlowTheme.of(context).primary,
                                boxShadow: [
                                  BoxShadow(
                                    blurRadius: 6.0,
                                    color: Color(0x33000000),
                                    offset: Offset(
                                      0.0,
                                      2.0,
                                    ),
                                  )
                                ],
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: FlutterFlowTheme.of(context).primary,
                                  width: 1.0,
                                ),
                              ),
                              child: InkWell(
                                splashColor: Colors.transparent,
                                focusColor: Colors.transparent,
                                hoverColor: Colors.transparent,
                                highlightColor: Colors.transparent,
                                onTap: () async {
                                  logFirebaseEvent(
                                      'HIVE_MESSENGER_CircleImage_8b9kjmn0_ON_T');
                                  if (rowHiveChatRecord.isAssociatedToHive) {
                                    logFirebaseEvent('CircleImage_navigate_to');

                                    context.pushNamed(
                                      DetailHiveWidget.routeName,
                                      queryParameters: {
                                        'hiveRef': serializeParam(
                                          rowHiveChatRecord.associatedHive,
                                          ParamType.DocumentReference,
                                        ),
                                      }.withoutNulls,
                                    );
                                  }
                                },
                                child: Container(
                                  width:
                                      MediaQuery.sizeOf(context).width * 0.15,
                                  height:
                                      MediaQuery.sizeOf(context).width * 0.15,
                                  clipBehavior: Clip.antiAlias,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                  ),
                                  child: Image.network(
                                    rowHiveChatRecord.chatImage != ''
                                        ? rowHiveChatRecord.chatImage
                                        : FFAppConstants.defaultProfilePic,
                                    fit: BoxFit.cover,
                                    errorBuilder:
                                        (context, error, stackTrace) =>
                                            Image.asset(
                                      'assets/images/error_image.png',
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                          Padding(
                            padding: EdgeInsetsDirectional.fromSTEB(
                                15.0, 0.0, 0.0, 0.0),
                            child: Column(
                              mainAxisSize: MainAxisSize.max,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                InkWell(
                                  splashColor: Colors.transparent,
                                  focusColor: Colors.transparent,
                                  hoverColor: Colors.transparent,
                                  highlightColor: Colors.transparent,
                                  onTap: () async {
                                    logFirebaseEvent(
                                        'HIVE_MESSENGER_PAGE_Text_nenvykza_ON_TAP');
                                    if (rowHiveChatRecord.isAssociatedToHive) {
                                      logFirebaseEvent('Text_navigate_to');

                                      context.pushNamed(
                                        DetailHiveWidget.routeName,
                                        queryParameters: {
                                          'hiveRef': serializeParam(
                                            rowHiveChatRecord.associatedHive,
                                            ParamType.DocumentReference,
                                          ),
                                        }.withoutNulls,
                                      );
                                    }
                                  },
                                  child: Text(
                                    rowHiveChatRecord.chatName,
                                    style: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .override(
                                          font: GoogleFonts.poppins(
                                            fontWeight: FontWeight.bold,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .bodyMedium
                                                    .fontStyle,
                                          ),
                                          color: FlutterFlowTheme.of(context)
                                              .primaryText,
                                          letterSpacing: 0.0,
                                          fontWeight: FontWeight.bold,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .bodyMedium
                                                  .fontStyle,
                                        ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Flexible(
                            child: Align(
                              alignment: AlignmentDirectional(1.0, 0.0),
                              child: Padding(
                                padding: EdgeInsetsDirectional.fromSTEB(
                                    0.0, 0.0, 15.0, 0.0),
                                child: FlutterFlowIconButton(
                                  borderColor:
                                      FlutterFlowTheme.of(context).primary,
                                  borderRadius: 10.0,
                                  borderWidth: 2.0,
                                  buttonSize: 40.0,
                                  fillColor:
                                      FlutterFlowTheme.of(context).accent1,
                                  icon: Icon(
                                    Icons.add,
                                    color: FlutterFlowTheme.of(context)
                                        .secondaryBackground,
                                    size: 24.0,
                                  ),
                                  onPressed: () async {
                                    logFirebaseEvent(
                                        'HIVE_MESSENGER_PAGE_add_ICN_ON_TAP');
                                    logFirebaseEvent('IconButton_bottom_sheet');
                                    await showModalBottomSheet(
                                      isScrollControlled: true,
                                      backgroundColor: Colors.transparent,
                                      enableDrag: false,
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
                                            padding: MediaQuery.viewInsetsOf(
                                                context),
                                            child: ShowCreateOptionsWidget(
                                              isNavBar: false,
                                              groupRef:
                                                  rowHiveChatRecord.reference,
                                              membersList: _model.groupMembers,
                                            ),
                                          ),
                                        );
                                      },
                                    ).then((value) => safeSetState(() {}));
                                  },
                                ),
                              ),
                            ),
                          ),
                          Padding(
                            padding: EdgeInsetsDirectional.fromSTEB(
                                0.0, 0.0, 10.0, 0.0),
                            child: FlutterFlowIconButton(
                              borderRadius: 8.0,
                              buttonSize: 40.0,
                              fillColor: FlutterFlowTheme.of(context)
                                  .primaryBackground,
                              icon: Icon(
                                Icons.keyboard_control_rounded,
                                color: FlutterFlowTheme.of(context).primary,
                                size: 24.0,
                              ),
                              onPressed: () async {
                                logFirebaseEvent(
                                    'HIVE_MESSENGER_keyboard_control_rounded_');
                                logFirebaseEvent('IconButton_navigate_to');

                                context.pushNamed(
                                  HiveChatDetailsWidget.routeName,
                                  queryParameters: {
                                    'groupRef': serializeParam(
                                      widget.hiveRef,
                                      ParamType.Document,
                                    ),
                                    'chatImage': serializeParam(
                                      rowHiveChatRecord.chatImage,
                                      ParamType.String,
                                    ),
                                  }.withoutNulls,
                                  extra: <String, dynamic>{
                                    'groupRef': widget.hiveRef,
                                  },
                                );
                              },
                            ),
                          ),
                        ],
                      );
                    },
                  ),
                  Divider(
                    thickness: 1.0,
                    color: Color(0xFFD9D9D9),
                  ),
                ],
              ),
              Expanded(
                child: Container(
                  height: 82.0,
                  child: Stack(
                    children: [
                      Opacity(
                        opacity: 0.2,
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(2.0),
                          child: Image.asset(
                            'assets/images/backgroundLogoNew.png',
                            width: 500.0,
                            height: 700.0,
                            fit: BoxFit.fitWidth,
                            alignment: Alignment(0.0, 0.0),
                          ),
                        ),
                      ),
                      Padding(
                        padding:
                            EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 15.0),
                        child: SingleChildScrollView(
                          child: Column(
                            mainAxisSize: MainAxisSize.max,
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              Container(
                                height: MediaQuery.sizeOf(context).height * 0.8,
                                decoration: BoxDecoration(),
                                child: StreamBuilder<List<MessageRecord>>(
                                  stream: queryMessageRecord(
                                    queryBuilder: (messageRecord) =>
                                        messageRecord
                                            .where(
                                              'hiveRef',
                                              isEqualTo:
                                                  widget.hiveRef?.reference,
                                            )
                                            .orderBy('msgTime',
                                                descending: true),
                                  ),
                                  builder: (context, snapshot) {
                                    // Customize what your widget looks like when it's loading.
                                    if (!snapshot.hasData) {
                                      return Center(
                                        child: SizedBox(
                                          width: 100.0,
                                          height: 100.0,
                                          child: SpinKitCircle(
                                            color: FlutterFlowTheme.of(context)
                                                .primary,
                                            size: 100.0,
                                          ),
                                        ),
                                      );
                                    }
                                    List<MessageRecord>
                                        regularMessagesMessageRecordList =
                                        snapshot.data!;

                                    return ListView.builder(
                                      padding: EdgeInsets.fromLTRB(
                                        0,
                                        0,
                                        0,
                                        20.0,
                                      ),
                                      reverse: true,
                                      primary: false,
                                      scrollDirection: Axis.vertical,
                                      itemCount:
                                          regularMessagesMessageRecordList
                                              .length,
                                      itemBuilder:
                                          (context, regularMessagesIndex) {
                                        final regularMessagesMessageRecord =
                                            regularMessagesMessageRecordList[
                                                regularMessagesIndex];
                                        return Column(
                                          mainAxisSize: MainAxisSize.max,
                                          children: [
                                            if (regularMessagesMessageRecord
                                                    .msgOwner !=
                                                currentUserReference)
                                              Padding(
                                                padding: EdgeInsetsDirectional
                                                    .fromSTEB(
                                                        0.0, 0.0, 0.0, 15.0),
                                                child: Row(
                                                  mainAxisSize:
                                                      MainAxisSize.max,
                                                  mainAxisAlignment:
                                                      MainAxisAlignment.start,
                                                  children: [
                                                    Column(
                                                      mainAxisSize:
                                                          MainAxisSize.max,
                                                      mainAxisAlignment:
                                                          MainAxisAlignment.end,
                                                      children: [
                                                        Align(
                                                          alignment:
                                                              AlignmentDirectional(
                                                                  0.0, 1.0),
                                                          child: Padding(
                                                            padding:
                                                                EdgeInsetsDirectional
                                                                    .fromSTEB(
                                                                        15.0,
                                                                        0.0,
                                                                        0.0,
                                                                        0.0),
                                                            child: Container(
                                                              width: MediaQuery
                                                                          .sizeOf(
                                                                              context)
                                                                      .width *
                                                                  0.15,
                                                              height: MediaQuery
                                                                          .sizeOf(
                                                                              context)
                                                                      .width *
                                                                  0.15,
                                                              decoration:
                                                                  BoxDecoration(
                                                                color: FlutterFlowTheme.of(
                                                                        context)
                                                                    .primary,
                                                                boxShadow: [
                                                                  BoxShadow(
                                                                    blurRadius:
                                                                        6.0,
                                                                    color: Color(
                                                                        0x33000000),
                                                                    offset:
                                                                        Offset(
                                                                      0.0,
                                                                      2.0,
                                                                    ),
                                                                  )
                                                                ],
                                                                shape: BoxShape
                                                                    .circle,
                                                              ),
                                                              child: Padding(
                                                                padding:
                                                                    EdgeInsets
                                                                        .all(
                                                                            2.0),
                                                                child: StreamBuilder<
                                                                    UsersRecord>(
                                                                  stream: UsersRecord
                                                                      .getDocument(
                                                                          regularMessagesMessageRecord
                                                                              .msgOwner!),
                                                                  builder: (context,
                                                                      snapshot) {
                                                                    // Customize what your widget looks like when it's loading.
                                                                    if (!snapshot
                                                                        .hasData) {
                                                                      return Center(
                                                                        child:
                                                                            SizedBox(
                                                                          width:
                                                                              100.0,
                                                                          height:
                                                                              100.0,
                                                                          child:
                                                                              SpinKitCircle(
                                                                            color:
                                                                                FlutterFlowTheme.of(context).primary,
                                                                            size:
                                                                                100.0,
                                                                          ),
                                                                        ),
                                                                      );
                                                                    }

                                                                    final circleImageUsersRecord =
                                                                        snapshot
                                                                            .data!;

                                                                    return InkWell(
                                                                      splashColor:
                                                                          Colors
                                                                              .transparent,
                                                                      focusColor:
                                                                          Colors
                                                                              .transparent,
                                                                      hoverColor:
                                                                          Colors
                                                                              .transparent,
                                                                      highlightColor:
                                                                          Colors
                                                                              .transparent,
                                                                      onTap:
                                                                          () async {
                                                                        logFirebaseEvent(
                                                                            'HIVE_MESSENGER_CircleImage_6u3jotzf_ON_T');
                                                                        logFirebaseEvent(
                                                                            'CircleImage_navigate_to');

                                                                        context
                                                                            .pushNamed(
                                                                          ProfilePageWidget
                                                                              .routeName,
                                                                          queryParameters:
                                                                              {
                                                                            'userRefPassed':
                                                                                serializeParam(
                                                                              circleImageUsersRecord.reference,
                                                                              ParamType.DocumentReference,
                                                                            ),
                                                                          }.withoutNulls,
                                                                          extra: <String,
                                                                              dynamic>{
                                                                            kTransitionInfoKey:
                                                                                TransitionInfo(
                                                                              hasTransition: true,
                                                                              transitionType: PageTransitionType.fade,
                                                                              duration: Duration(milliseconds: 0),
                                                                            ),
                                                                          },
                                                                        );
                                                                      },
                                                                      child:
                                                                          Container(
                                                                        width:
                                                                            200.0,
                                                                        height:
                                                                            200.0,
                                                                        clipBehavior:
                                                                            Clip.antiAlias,
                                                                        decoration:
                                                                            BoxDecoration(
                                                                          shape:
                                                                              BoxShape.circle,
                                                                        ),
                                                                        child: Image
                                                                            .network(
                                                                          circleImageUsersRecord.photoUrl != ''
                                                                              ? circleImageUsersRecord.photoUrl
                                                                              : FFAppConstants.defaultProfilePic,
                                                                          fit: BoxFit
                                                                              .cover,
                                                                        ),
                                                                      ),
                                                                    );
                                                                  },
                                                                ),
                                                              ),
                                                            ),
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                    Column(
                                                      mainAxisSize:
                                                          MainAxisSize.max,
                                                      children: [
                                                        if (regularMessagesMessageRecord
                                                                    .message !=
                                                                '')
                                                          Padding(
                                                            padding:
                                                                EdgeInsetsDirectional
                                                                    .fromSTEB(
                                                                        15.0,
                                                                        0.0,
                                                                        10.0,
                                                                        0.0),
                                                            child: InkWell(
                                                              splashColor: Colors
                                                                  .transparent,
                                                              focusColor: Colors
                                                                  .transparent,
                                                              hoverColor: Colors
                                                                  .transparent,
                                                              highlightColor:
                                                                  Colors
                                                                      .transparent,
                                                              onTap: () async {
                                                                logFirebaseEvent(
                                                                    'HIVE_MESSENGER_Container_vyxoqzsi_ON_TAP');
                                                                logFirebaseEvent(
                                                                    'Container_bottom_sheet');
                                                                await showModalBottomSheet(
                                                                  isScrollControlled:
                                                                      true,
                                                                  backgroundColor:
                                                                      Color(
                                                                          0x27000000),
                                                                  enableDrag:
                                                                      false,
                                                                  context:
                                                                      context,
                                                                  builder:
                                                                      (context) {
                                                                    return GestureDetector(
                                                                      onTap:
                                                                          () {
                                                                        FocusScope.of(context)
                                                                            .unfocus();
                                                                        FocusManager
                                                                            .instance
                                                                            .primaryFocus
                                                                            ?.unfocus();
                                                                      },
                                                                      child:
                                                                          Padding(
                                                                        padding:
                                                                            MediaQuery.viewInsetsOf(context),
                                                                        child:
                                                                            Container(
                                                                          height:
                                                                              MediaQuery.sizeOf(context).height * 0.5,
                                                                          child:
                                                                              PinMessageWidget(
                                                                            message:
                                                                                regularMessagesMessageRecord.reference,
                                                                          ),
                                                                        ),
                                                                      ),
                                                                    );
                                                                  },
                                                                ).then((value) =>
                                                                    safeSetState(
                                                                        () {}));
                                                              },
                                                              child: Container(
                                                                constraints:
                                                                    BoxConstraints(
                                                                  maxWidth:
                                                                      MediaQuery.sizeOf(context)
                                                                              .width *
                                                                          0.6,
                                                                ),
                                                                decoration:
                                                                    BoxDecoration(
                                                                  color: Color(
                                                                      0xFFD9D9D9),
                                                                  borderRadius:
                                                                      BorderRadius
                                                                          .only(
                                                                    bottomLeft:
                                                                        Radius.circular(
                                                                            0.0),
                                                                    bottomRight:
                                                                        Radius.circular(
                                                                            15.0),
                                                                    topLeft: Radius
                                                                        .circular(
                                                                            15.0),
                                                                    topRight: Radius
                                                                        .circular(
                                                                            15.0),
                                                                  ),
                                                                ),
                                                                child: Column(
                                                                  mainAxisSize:
                                                                      MainAxisSize
                                                                          .min,
                                                                  mainAxisAlignment:
                                                                      MainAxisAlignment
                                                                          .spaceEvenly,
                                                                  crossAxisAlignment:
                                                                      CrossAxisAlignment
                                                                          .end,
                                                                  children: [
                                                                    Align(
                                                                      alignment:
                                                                          AlignmentDirectional(
                                                                              -1.0,
                                                                              0.0),
                                                                      child:
                                                                          Padding(
                                                                        padding: EdgeInsetsDirectional.fromSTEB(
                                                                            5.0,
                                                                            5.0,
                                                                            5.0,
                                                                            5.0),
                                                                        child:
                                                                            Text(
                                                                          regularMessagesMessageRecord
                                                                              .message,
                                                                          style: FlutterFlowTheme.of(context)
                                                                              .bodyMedium
                                                                              .override(
                                                                                font: GoogleFonts.poppins(
                                                                                  fontWeight: FontWeight.normal,
                                                                                  fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                ),
                                                                                color: FlutterFlowTheme.of(context).primaryText,
                                                                                fontSize: 16.0,
                                                                                letterSpacing: 0.0,
                                                                                fontWeight: FontWeight.normal,
                                                                                fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                              ),
                                                                        ),
                                                                      ),
                                                                    ),
                                                                    Align(
                                                                      alignment:
                                                                          AlignmentDirectional(
                                                                              1.0,
                                                                              1.0),
                                                                      child:
                                                                          Padding(
                                                                        padding: EdgeInsetsDirectional.fromSTEB(
                                                                            5.0,
                                                                            5.0,
                                                                            5.0,
                                                                            5.0),
                                                                        child:
                                                                            Text(
                                                                          dateTimeFormat(
                                                                            "relative",
                                                                            regularMessagesMessageRecord.msgTime!,
                                                                            locale:
                                                                                FFLocalizations.of(context).languageCode,
                                                                          ),
                                                                          style: FlutterFlowTheme.of(context)
                                                                              .bodyMedium
                                                                              .override(
                                                                                font: GoogleFonts.poppins(
                                                                                  fontWeight: FontWeight.w500,
                                                                                  fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                ),
                                                                                color: FlutterFlowTheme.of(context).primaryText,
                                                                                fontSize: 12.0,
                                                                                letterSpacing: 0.0,
                                                                                fontWeight: FontWeight.w500,
                                                                                fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                              ),
                                                                        ),
                                                                      ),
                                                                    ),
                                                                  ],
                                                                ),
                                                              ),
                                                            ),
                                                          ),
                                                        if (regularMessagesMessageRecord
                                                                    .image !=
                                                                '')
                                                          Padding(
                                                            padding:
                                                                EdgeInsets.all(
                                                                    15.0),
                                                            child: InkWell(
                                                              splashColor: Colors
                                                                  .transparent,
                                                              focusColor: Colors
                                                                  .transparent,
                                                              hoverColor: Colors
                                                                  .transparent,
                                                              highlightColor:
                                                                  Colors
                                                                      .transparent,
                                                              onTap: () async {
                                                                logFirebaseEvent(
                                                                    'HIVE_MESSENGER_Image_hsamurqw_ON_TAP');
                                                                logFirebaseEvent(
                                                                    'Image_expand_image');
                                                                await Navigator
                                                                    .push(
                                                                  context,
                                                                  PageTransition(
                                                                    type: PageTransitionType
                                                                        .fade,
                                                                    child:
                                                                        FlutterFlowExpandedImageView(
                                                                      image: Image
                                                                          .network(
                                                                        regularMessagesMessageRecord
                                                                            .image,
                                                                        fit: BoxFit
                                                                            .contain,
                                                                      ),
                                                                      allowRotation:
                                                                          false,
                                                                      tag: regularMessagesMessageRecord
                                                                          .image,
                                                                      useHeroAnimation:
                                                                          true,
                                                                    ),
                                                                  ),
                                                                );
                                                              },
                                                              child: Hero(
                                                                tag:
                                                                    regularMessagesMessageRecord
                                                                        .image,
                                                                transitionOnUserGestures:
                                                                    true,
                                                                child:
                                                                    ClipRRect(
                                                                  borderRadius:
                                                                      BorderRadius
                                                                          .circular(
                                                                              8.0),
                                                                  child: Image
                                                                      .network(
                                                                    regularMessagesMessageRecord
                                                                        .image,
                                                                    width:
                                                                        259.8,
                                                                    height:
                                                                        200.0,
                                                                    fit: BoxFit
                                                                        .cover,
                                                                  ),
                                                                ),
                                                              ),
                                                            ),
                                                          ),
                                                      ],
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            if (regularMessagesMessageRecord
                                                    .msgOwner ==
                                                currentUserReference)
                                              Padding(
                                                padding: EdgeInsetsDirectional
                                                    .fromSTEB(
                                                        0.0, 0.0, 0.0, 15.0),
                                                child: Row(
                                                  mainAxisSize:
                                                      MainAxisSize.max,
                                                  mainAxisAlignment:
                                                      MainAxisAlignment.end,
                                                  children: [
                                                    Column(
                                                      mainAxisSize:
                                                          MainAxisSize.max,
                                                      children: [
                                                        if (regularMessagesMessageRecord
                                                                    .message !=
                                                                '')
                                                          Align(
                                                            alignment:
                                                                AlignmentDirectional(
                                                                    0.0, 0.0),
                                                            child: Padding(
                                                              padding:
                                                                  EdgeInsetsDirectional
                                                                      .fromSTEB(
                                                                          15.0,
                                                                          0.0,
                                                                          10.0,
                                                                          0.0),
                                                              child: InkWell(
                                                                splashColor: Colors
                                                                    .transparent,
                                                                focusColor: Colors
                                                                    .transparent,
                                                                hoverColor: Colors
                                                                    .transparent,
                                                                highlightColor:
                                                                    Colors
                                                                        .transparent,
                                                                onTap:
                                                                    () async {
                                                                  logFirebaseEvent(
                                                                      'HIVE_MESSENGER_Container_h9uymtj7_ON_TAP');
                                                                  logFirebaseEvent(
                                                                      'Container_bottom_sheet');
                                                                  await showModalBottomSheet(
                                                                    isScrollControlled:
                                                                        true,
                                                                    backgroundColor:
                                                                        Colors
                                                                            .transparent,
                                                                    enableDrag:
                                                                        false,
                                                                    context:
                                                                        context,
                                                                    builder:
                                                                        (context) {
                                                                      return GestureDetector(
                                                                        onTap:
                                                                            () {
                                                                          FocusScope.of(context)
                                                                              .unfocus();
                                                                          FocusManager
                                                                              .instance
                                                                              .primaryFocus
                                                                              ?.unfocus();
                                                                        },
                                                                        child:
                                                                            Padding(
                                                                          padding:
                                                                              MediaQuery.viewInsetsOf(context),
                                                                          child:
                                                                              PinMessageWidget(
                                                                            message:
                                                                                regularMessagesMessageRecord.reference,
                                                                          ),
                                                                        ),
                                                                      );
                                                                    },
                                                                  ).then((value) =>
                                                                      safeSetState(
                                                                          () {}));
                                                                },
                                                                child:
                                                                    Container(
                                                                  constraints:
                                                                      BoxConstraints(
                                                                    maxWidth:
                                                                        MediaQuery.sizeOf(context).width *
                                                                            0.6,
                                                                  ),
                                                                  decoration:
                                                                      BoxDecoration(
                                                                    color: FlutterFlowTheme.of(
                                                                            context)
                                                                        .primary,
                                                                    borderRadius:
                                                                        BorderRadius
                                                                            .only(
                                                                      bottomLeft:
                                                                          Radius.circular(
                                                                              15.0),
                                                                      bottomRight:
                                                                          Radius.circular(
                                                                              0.0),
                                                                      topLeft: Radius
                                                                          .circular(
                                                                              15.0),
                                                                      topRight:
                                                                          Radius.circular(
                                                                              15.0),
                                                                    ),
                                                                  ),
                                                                  child: Column(
                                                                    mainAxisSize:
                                                                        MainAxisSize
                                                                            .min,
                                                                    mainAxisAlignment:
                                                                        MainAxisAlignment
                                                                            .spaceEvenly,
                                                                    crossAxisAlignment:
                                                                        CrossAxisAlignment
                                                                            .end,
                                                                    children: [
                                                                      Align(
                                                                        alignment: AlignmentDirectional(
                                                                            -1.0,
                                                                            0.0),
                                                                        child:
                                                                            Padding(
                                                                          padding: EdgeInsetsDirectional.fromSTEB(
                                                                              5.0,
                                                                              5.0,
                                                                              5.0,
                                                                              5.0),
                                                                          child:
                                                                              AutoSizeText(
                                                                            regularMessagesMessageRecord.message,
                                                                            style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                  font: GoogleFonts.poppins(
                                                                                    fontWeight: FontWeight.normal,
                                                                                    fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                  ),
                                                                                  color: FlutterFlowTheme.of(context).primaryBackground,
                                                                                  fontSize: 16.0,
                                                                                  letterSpacing: 0.0,
                                                                                  fontWeight: FontWeight.normal,
                                                                                  fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                ),
                                                                          ),
                                                                        ),
                                                                      ),
                                                                      Align(
                                                                        alignment: AlignmentDirectional(
                                                                            1.0,
                                                                            1.0),
                                                                        child:
                                                                            Padding(
                                                                          padding: EdgeInsetsDirectional.fromSTEB(
                                                                              5.0,
                                                                              5.0,
                                                                              5.0,
                                                                              5.0),
                                                                          child:
                                                                              Text(
                                                                            dateTimeFormat(
                                                                              "relative",
                                                                              regularMessagesMessageRecord.msgTime!,
                                                                              locale: FFLocalizations.of(context).languageCode,
                                                                            ),
                                                                            style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                  font: GoogleFonts.poppins(
                                                                                    fontWeight: FontWeight.w500,
                                                                                    fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                  ),
                                                                                  color: FlutterFlowTheme.of(context).primaryBackground,
                                                                                  fontSize: 12.0,
                                                                                  letterSpacing: 0.0,
                                                                                  fontWeight: FontWeight.w500,
                                                                                  fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                ),
                                                                          ),
                                                                        ),
                                                                      ),
                                                                    ],
                                                                  ),
                                                                ),
                                                              ),
                                                            ),
                                                          ),
                                                        if (regularMessagesMessageRecord
                                                                    .image !=
                                                                '')
                                                          Padding(
                                                            padding:
                                                                EdgeInsets.all(
                                                                    15.0),
                                                            child: InkWell(
                                                              splashColor: Colors
                                                                  .transparent,
                                                              focusColor: Colors
                                                                  .transparent,
                                                              hoverColor: Colors
                                                                  .transparent,
                                                              highlightColor:
                                                                  Colors
                                                                      .transparent,
                                                              onTap: () async {
                                                                logFirebaseEvent(
                                                                    'HIVE_MESSENGER_Image_n2piy3wh_ON_TAP');
                                                                logFirebaseEvent(
                                                                    'Image_expand_image');
                                                                await Navigator
                                                                    .push(
                                                                  context,
                                                                  PageTransition(
                                                                    type: PageTransitionType
                                                                        .fade,
                                                                    child:
                                                                        FlutterFlowExpandedImageView(
                                                                      image: Image
                                                                          .network(
                                                                        regularMessagesMessageRecord
                                                                            .image,
                                                                        fit: BoxFit
                                                                            .contain,
                                                                      ),
                                                                      allowRotation:
                                                                          false,
                                                                      tag: regularMessagesMessageRecord
                                                                          .image,
                                                                      useHeroAnimation:
                                                                          true,
                                                                    ),
                                                                  ),
                                                                );
                                                              },
                                                              child: Hero(
                                                                tag:
                                                                    regularMessagesMessageRecord
                                                                        .image,
                                                                transitionOnUserGestures:
                                                                    true,
                                                                child:
                                                                    ClipRRect(
                                                                  borderRadius:
                                                                      BorderRadius
                                                                          .circular(
                                                                              8.0),
                                                                  child: Image
                                                                      .network(
                                                                    regularMessagesMessageRecord
                                                                        .image,
                                                                    width:
                                                                        265.4,
                                                                    height:
                                                                        200.0,
                                                                    fit: BoxFit
                                                                        .cover,
                                                                  ),
                                                                ),
                                                              ),
                                                            ),
                                                          ),
                                                      ],
                                                    ),
                                                  ],
                                                ),
                                              ),
                                          ],
                                        );
                                      },
                                    );
                                  },
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsetsDirectional.fromSTEB(20.0, 0.0, 20.0, 20.0),
                child: Container(
                  height: 48.0,
                  decoration: BoxDecoration(
                    color: FlutterFlowTheme.of(context).secondaryBackground,
                    borderRadius: BorderRadius.circular(10.0),
                    border: Border.all(
                      color: Color(0xFF989898),
                    ),
                  ),
                  child: Padding(
                    padding:
                        EdgeInsetsDirectional.fromSTEB(10.0, 0.0, 10.0, 0.0),
                    child: Row(
                      mainAxisSize: MainAxisSize.max,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Expanded(
                          child: Align(
                            alignment: AlignmentDirectional(0.0, 0.0),
                            child: TextFormField(
                              controller: _model.chatTextController,
                              focusNode: _model.chatFocusNode,
                              onFieldSubmitted: (_) async {
                                logFirebaseEvent(
                                    'HIVE_MESSENGER_Chat_ON_TEXTFIELD_SUBMIT');
                                if (functions.countChars(
                                        _model.chatTextController.text) >=
                                    1) {
                                  logFirebaseEvent('Chat_custom_action');
                                  _model.msgTxt = await actions.checkSpace(
                                    _model.chatTextController.text,
                                  );
                                  if (_model.msgTxt != null &&
                                      _model.msgTxt != '') {
                                    logFirebaseEvent('Chat_backend_call');

                                    var messageRecordReference =
                                        MessageRecord.collection.doc();
                                    await messageRecordReference
                                        .set(createMessageRecordData(
                                      msgOwner: currentUserReference,
                                      message: _model.msgTxt,
                                      msgTime: getCurrentTimestamp,
                                      image: _model.image,
                                      hiveRef: widget.hiveRef?.reference,
                                    ));
                                    _model.currentMsg =
                                        MessageRecord.getDocumentFromData(
                                            createMessageRecordData(
                                              msgOwner: currentUserReference,
                                              message: _model.msgTxt,
                                              msgTime: getCurrentTimestamp,
                                              image: _model.image,
                                              hiveRef:
                                                  widget.hiveRef?.reference,
                                            ),
                                            messageRecordReference);
                                    logFirebaseEvent('Chat_backend_call');

                                    await widget.hiveRef!.reference
                                        .update(createHiveChatRecordData(
                                      lastMessage: _model.msgTxt,
                                      messageTime: getCurrentTimestamp,
                                      seenAuth: currentUserReference,
                                      seenBol: true,
                                    ));
                                    logFirebaseEvent('Chat_backend_call');
                                    _model.hiveChatDoc =
                                        await HiveChatRecord.getDocumentOnce(
                                            widget.hiveRef!.reference);
                                    for (int loop1Index = 0;
                                        loop1Index <
                                            _model
                                                .hiveChatDoc!.userOther.length;
                                        loop1Index++) {
                                      final currentLoop1Item = _model
                                          .hiveChatDoc!.userOther[loop1Index];
                                      logFirebaseEvent('Chat_backend_call');

                                      await currentLoop1Item.update({
                                        ...mapToFirestore(
                                          {
                                            'numberUnseenMessages':
                                                FieldValue.increment(1),
                                          },
                                        ),
                                      });
                                    }
                                    logFirebaseEvent(
                                        'Chat_clear_text_fields_pin_codes');
                                    safeSetState(() {
                                      _model.chatTextController?.clear();
                                    });
                                    logFirebaseEvent('Chat_update_page_state');
                                    _model.image = '';
                                    safeSetState(() {});
                                    logFirebaseEvent('Chat_update_app_state');
                                    FFAppState().shouldRefreshChats = true;
                                    safeSetState(() {});
                                    logFirebaseEvent('Chat_backend_call');
                                    _model.msgOwnerDoc =
                                        await UsersRecord.getDocumentOnce(
                                            _model.currentMsg!.msgOwner!);
                                    if (_model.hiveChatDoc?.userAuth ==
                                        currentUserReference) {
                                      logFirebaseEvent(
                                          'Chat_trigger_push_notification');
                                      triggerPushNotification(
                                        notificationTitle: 'Hive Group Message',
                                        notificationText:
                                            '${_model.hiveChatDoc?.chatName}: ${_model.msgOwnerDoc?.name} sent a chat.',
                                        notificationSound: 'default',
                                        userRefs: _model.hiveChatDoc!.userOther
                                            .toList(),
                                        initialPageName: 'hiveMessenger',
                                        parameterData: {
                                          'hiveRef': _model.hiveChatDoc,
                                        },
                                      );
                                    } else {
                                      if (_model.hiveChatDoc!.userOther
                                          .contains(currentUserReference)) {
                                        logFirebaseEvent(
                                            'Chat_trigger_push_notification');
                                        triggerPushNotification(
                                          notificationTitle:
                                              'Hive Group Message',
                                          notificationText:
                                              '${_model.hiveChatDoc?.chatName}: ${_model.msgOwnerDoc?.name} sent a chat.',
                                          notificationSound: 'default',
                                          userRefs: _model
                                              .hiveChatDoc!.userOther
                                              .where((e) =>
                                                  e != currentUserReference)
                                              .toList(),
                                          initialPageName: 'hiveMessenger',
                                          parameterData: {
                                            'hiveRef': _model.hiveChatDoc,
                                          },
                                        );
                                      } else {
                                        logFirebaseEvent(
                                            'Chat_trigger_push_notification');
                                        triggerPushNotification(
                                          notificationTitle:
                                              'Hive Group Message',
                                          notificationText:
                                              '${_model.hiveChatDoc?.chatName}: ${_model.msgOwnerDoc?.name} sent a chat.',
                                          notificationSound: 'default',
                                          userRefs: _model
                                              .hiveChatDoc!.userOther
                                              .toList(),
                                          initialPageName: 'hiveMessenger',
                                          parameterData: {
                                            'hiveRef': _model.hiveChatDoc,
                                          },
                                        );
                                      }
                                    }
                                  } else {
                                    logFirebaseEvent(
                                        'Chat_clear_text_fields_pin_codes');
                                    safeSetState(() {
                                      _model.chatTextController?.clear();
                                    });
                                  }
                                }

                                safeSetState(() {});
                              },
                              autofocus: false,
                              textInputAction: TextInputAction.send,
                              obscureText: false,
                              decoration: InputDecoration(
                                isDense: false,
                                labelStyle: FlutterFlowTheme.of(context)
                                    .labelMedium
                                    .override(
                                      font: GoogleFonts.poppins(
                                        fontWeight: FlutterFlowTheme.of(context)
                                            .labelMedium
                                            .fontWeight,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .labelMedium
                                            .fontStyle,
                                      ),
                                      color: Color(0xFF989898),
                                      fontSize: 16.0,
                                      letterSpacing: 0.0,
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .labelMedium
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .labelMedium
                                          .fontStyle,
                                    ),
                                hintText: 'Text Message',
                                hintStyle: FlutterFlowTheme.of(context)
                                    .labelMedium
                                    .override(
                                      font: GoogleFonts.poppins(
                                        fontWeight: FlutterFlowTheme.of(context)
                                            .labelMedium
                                            .fontWeight,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .labelMedium
                                            .fontStyle,
                                      ),
                                      color: Color(0xFF989898),
                                      fontSize: 16.0,
                                      letterSpacing: 0.0,
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .labelMedium
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .labelMedium
                                          .fontStyle,
                                    ),
                                enabledBorder: InputBorder.none,
                                focusedBorder: InputBorder.none,
                                errorBorder: InputBorder.none,
                                focusedErrorBorder: InputBorder.none,
                              ),
                              style: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .override(
                                    font: GoogleFonts.poppins(
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontStyle,
                                    ),
                                    color: Color(0xFF989898),
                                    fontSize: 16.0,
                                    letterSpacing: 0.0,
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontStyle,
                                  ),
                              maxLines: 5,
                              minLines: 1,
                              keyboardType: TextInputType.multiline,
                              cursorColor:
                                  FlutterFlowTheme.of(context).primaryText,
                              validator: _model.chatTextControllerValidator
                                  .asValidator(context),
                            ),
                          ),
                        ),
                        InkWell(
                          splashColor: Colors.transparent,
                          focusColor: Colors.transparent,
                          hoverColor: Colors.transparent,
                          highlightColor: Colors.transparent,
                          onTap: () async {
                            logFirebaseEvent(
                                'HIVE_MESSENGER_PAGE_Icon_nj3u5f07_ON_TAP');
                            logFirebaseEvent('Icon_upload_media_to_firebase');
                            final selectedMedia = await selectMedia(
                              mediaSource: MediaSource.photoGallery,
                              multiImage: false,
                            );
                            if (selectedMedia != null &&
                                selectedMedia.every((m) => validateFileFormat(
                                    m.storagePath, context))) {
                              safeSetState(() =>
                                  _model.isDataUploading_uploadData04i = true);
                              var selectedUploadedFiles = <FFUploadedFile>[];

                              var downloadUrls = <String>[];
                              try {
                                selectedUploadedFiles = selectedMedia
                                    .map((m) => FFUploadedFile(
                                          name: m.storagePath.split('/').last,
                                          bytes: m.bytes,
                                          height: m.dimensions?.height,
                                          width: m.dimensions?.width,
                                          blurHash: m.blurHash,
                                        ))
                                    .toList();

                                downloadUrls = (await Future.wait(
                                  selectedMedia.map(
                                    (m) async => await uploadData(
                                        m.storagePath, m.bytes),
                                  ),
                                ))
                                    .where((u) => u != null)
                                    .map((u) => u!)
                                    .toList();
                              } finally {
                                _model.isDataUploading_uploadData04i = false;
                              }
                              if (selectedUploadedFiles.length ==
                                      selectedMedia.length &&
                                  downloadUrls.length == selectedMedia.length) {
                                safeSetState(() {
                                  _model.uploadedLocalFile_uploadData04i =
                                      selectedUploadedFiles.first;
                                  _model.uploadedFileUrl_uploadData04i =
                                      downloadUrls.first;
                                });
                              } else {
                                safeSetState(() {});
                                return;
                              }
                            }

                            logFirebaseEvent('Icon_update_page_state');
                            _model.image = _model.uploadedFileUrl_uploadData04i;
                            safeSetState(() {});
                            logFirebaseEvent('Icon_backend_call');

                            await MessageRecord.collection
                                .doc()
                                .set(createMessageRecordData(
                                  msgOwner: currentUserReference,
                                  msgTime: getCurrentTimestamp,
                                  image: _model.image,
                                  hiveRef: widget.hiveRef?.reference,
                                ));
                            logFirebaseEvent('Icon_backend_call');

                            await widget.hiveRef!.reference
                                .update(createHiveChatRecordData(
                              lastMessage: 'image',
                              messageTime: getCurrentTimestamp,
                              seenAuth: currentUserReference,
                              seenBol: true,
                            ));
                            for (int loop1Index = 0;
                                loop1Index < widget.hiveRef!.userOther.length;
                                loop1Index++) {
                              final currentLoop1Item =
                                  widget.hiveRef!.userOther[loop1Index];
                              logFirebaseEvent('Icon_backend_call');

                              await widget.hiveRef!.userOther
                                  .elementAtOrNull(loop1Index)!
                                  .update({
                                ...mapToFirestore(
                                  {
                                    'numberUnseenMessages':
                                        FieldValue.increment(1),
                                  },
                                ),
                              });
                            }
                            logFirebaseEvent('Icon_update_page_state');
                            _model.image = '';
                            safeSetState(() {});
                          },
                          child: Icon(
                            Icons.image_search,
                            color: Color(0xFF989898),
                            size: 20.0,
                          ),
                        ),
                      ].divide(SizedBox(width: 10.0)),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
