import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/backend/push_notifications/push_notifications_util.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/custom_code/actions/index.dart' as actions;
import '/flutter_flow/custom_functions.dart' as functions;
import '/index.dart';
import 'package:collection/collection.dart';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'detail_hive_preview_model.dart';
export 'detail_hive_preview_model.dart';

class DetailHivePreviewWidget extends StatefulWidget {
  const DetailHivePreviewWidget({
    super.key,
    String? hiveTitle,
    required this.hiveDescription,
    this.city,
    required this.isProtected,
    this.hiveLocation,
    this.isPrivate,
    this.customLocation,
    this.isCustomLocation,
    this.privateHiveList,
    String? visibility,
    this.hivePhotos,
    this.formattedAddress,
    this.state,
    this.startDateTime,
    this.endDateTime,
    required this.isMultiDay,
    required this.hiveType,
    this.linkInfo,
    required this.isRecurring,
    required this.recurs,
    this.recursOn,
    required this.durationHours,
    required this.durationMinutes,
    bool? isGroupChat,
    this.groupRef,
    this.privateGroupList,
  })  : this.hiveTitle = hiveTitle ?? 'Title Unset',
        this.visibility = visibility ?? 'Public',
        this.isGroupChat = isGroupChat ?? false;

  final String hiveTitle;
  final String? hiveDescription;
  final String? city;
  final bool? isProtected;
  final LatLng? hiveLocation;
  final bool? isPrivate;
  final String? customLocation;
  final bool? isCustomLocation;
  final List<DocumentReference>? privateHiveList;
  final String visibility;
  final List<String>? hivePhotos;
  final String? formattedAddress;
  final String? state;
  final DateTime? startDateTime;
  final DateTime? endDateTime;
  final bool? isMultiDay;
  final String? hiveType;
  final List<String>? linkInfo;
  final bool? isRecurring;
  final String? recurs;
  final String? recursOn;
  final int? durationHours;
  final int? durationMinutes;
  final bool isGroupChat;
  final DocumentReference? groupRef;
  final List<DocumentReference>? privateGroupList;

  static String routeName = 'detailHivePreview';
  static String routePath = '/detailHivePreview';

  @override
  State<DetailHivePreviewWidget> createState() =>
      _DetailHivePreviewWidgetState();
}

class _DetailHivePreviewWidgetState extends State<DetailHivePreviewWidget> {
  late DetailHivePreviewModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => DetailHivePreviewModel());

    logFirebaseEvent('screen_view',
        parameters: {'screen_name': 'detailHivePreview'});
    // On page load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      logFirebaseEvent('DETAIL_HIVE_PREVIEW_detailHivePreview_ON');
      logFirebaseEvent('detailHivePreview_update_page_state');
      _model.selectedImage = widget.hivePhotos!.firstOrNull!;
      safeSetState(() {});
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
          child: Container(
            decoration: BoxDecoration(
              color: FlutterFlowTheme.of(context).secondaryBackground,
            ),
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.max,
                children: [
                  Padding(
                    padding:
                        EdgeInsetsDirectional.fromSTEB(15.0, 0.0, 0.0, 15.0),
                    child: Row(
                      mainAxisSize: MainAxisSize.max,
                      children: [
                        InkWell(
                          splashColor: Colors.transparent,
                          focusColor: Colors.transparent,
                          hoverColor: Colors.transparent,
                          highlightColor: Colors.transparent,
                          onTap: () async {
                            logFirebaseEvent(
                                'DETAIL_HIVE_PREVIEW_Icon_oehrrzce_ON_TAP');
                            logFirebaseEvent('Icon_navigate_back');
                            context.safePop();
                          },
                          child: Icon(
                            Icons.chevron_left,
                            color: FlutterFlowTheme.of(context).primary,
                            size: 24.0,
                          ),
                        ),
                        Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(
                              5.0, 0.0, 0.0, 0.0),
                          child: Text(
                            'Hive Details',
                            style: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .override(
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
                      ],
                    ),
                  ),
                  Padding(
                    padding: EdgeInsetsDirectional.fromSTEB(5.0, 0.0, 5.0, 0.0),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(8.0),
                      child: Image.network(
                        _model.selectedImage,
                        width: 430.0,
                        height: 330.0,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  Padding(
                    padding:
                        EdgeInsetsDirectional.fromSTEB(15.0, 10.0, 15.0, 0.0),
                    child: Builder(
                      builder: (context) {
                        final hivePhotosDisplay =
                            widget.hivePhotos?.toList() ?? [];

                        return SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          child: Row(
                            mainAxisSize: MainAxisSize.max,
                            children: List.generate(hivePhotosDisplay.length,
                                (hivePhotosDisplayIndex) {
                              final hivePhotosDisplayItem =
                                  hivePhotosDisplay[hivePhotosDisplayIndex];
                              return InkWell(
                                splashColor: Colors.transparent,
                                focusColor: Colors.transparent,
                                hoverColor: Colors.transparent,
                                highlightColor: Colors.transparent,
                                onTap: () async {
                                  logFirebaseEvent(
                                      'DETAIL_HIVE_PREVIEW_Image_4fmc10lp_ON_TA');
                                  logFirebaseEvent('Image_update_page_state');
                                  _model.selectedImage = hivePhotosDisplayItem;
                                  safeSetState(() {});
                                },
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(5.0),
                                  child: Image.network(
                                    hivePhotosDisplayItem,
                                    width: 75.0,
                                    height: 75.0,
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              );
                            }).divide(SizedBox(width: 10.0)),
                          ),
                        );
                      },
                    ),
                  ),
                  Padding(
                    padding:
                        EdgeInsetsDirectional.fromSTEB(15.0, 10.0, 15.0, 0.0),
                    child: Column(
                      mainAxisSize: MainAxisSize.max,
                      children: [
                        Align(
                          alignment: AlignmentDirectional(-1.0, 1.0),
                          child: Text(
                            widget.hiveTitle,
                            style: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .override(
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
                        Row(
                          mainAxisSize: MainAxisSize.max,
                          children: [
                            Column(
                              mainAxisSize: MainAxisSize.max,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                if (!widget.isProtected! &&
                                    !widget.isCustomLocation!)
                                  Text(
                                    widget.formattedAddress!,
                                    style: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .override(
                                          font: GoogleFonts.inter(
                                            fontWeight:
                                                FlutterFlowTheme.of(context)
                                                    .bodyMedium
                                                    .fontWeight,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .bodyMedium
                                                    .fontStyle,
                                          ),
                                          color: Color(0xFF555555),
                                          fontSize: 10.0,
                                          letterSpacing: 0.0,
                                          fontWeight:
                                              FlutterFlowTheme.of(context)
                                                  .bodyMedium
                                                  .fontWeight,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .bodyMedium
                                                  .fontStyle,
                                        ),
                                  ),
                                if (widget.isCustomLocation ?? true)
                                  Text(
                                    widget.customLocation!,
                                    style: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .override(
                                          font: GoogleFonts.inter(
                                            fontWeight:
                                                FlutterFlowTheme.of(context)
                                                    .bodyMedium
                                                    .fontWeight,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .bodyMedium
                                                    .fontStyle,
                                          ),
                                          color: Color(0xFF555555),
                                          fontSize: 10.0,
                                          letterSpacing: 0.0,
                                          fontWeight:
                                              FlutterFlowTheme.of(context)
                                                  .bodyMedium
                                                  .fontWeight,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .bodyMedium
                                                  .fontStyle,
                                        ),
                                  ),
                                if (widget.isProtected! &&
                                    !widget.isCustomLocation!)
                                  RichText(
                                    textScaler:
                                        MediaQuery.of(context).textScaler,
                                    text: TextSpan(
                                      children: [
                                        TextSpan(
                                          text: widget.city!,
                                          style: FlutterFlowTheme.of(context)
                                              .bodyMedium
                                              .override(
                                                font: GoogleFonts.inter(
                                                  fontWeight:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodyMedium
                                                          .fontWeight,
                                                  fontStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodyMedium
                                                          .fontStyle,
                                                ),
                                                color: Color(0xFF555555),
                                                fontSize: 10.0,
                                                letterSpacing: 0.0,
                                                fontWeight:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyMedium
                                                        .fontWeight,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyMedium
                                                        .fontStyle,
                                              ),
                                        ),
                                        TextSpan(
                                          text: ',  ',
                                          style: FlutterFlowTheme.of(context)
                                              .bodyMedium
                                              .override(
                                                font: GoogleFonts.inter(
                                                  fontWeight:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodyMedium
                                                          .fontWeight,
                                                  fontStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodyMedium
                                                          .fontStyle,
                                                ),
                                                color: Color(0xFF555555),
                                                fontSize: 10.0,
                                                letterSpacing: 0.0,
                                                fontWeight:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyMedium
                                                        .fontWeight,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyMedium
                                                        .fontStyle,
                                              ),
                                        ),
                                        TextSpan(
                                          text: widget.state!,
                                          style: FlutterFlowTheme.of(context)
                                              .bodyMedium
                                              .override(
                                                font: GoogleFonts.inter(
                                                  fontWeight:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodyMedium
                                                          .fontWeight,
                                                  fontStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodyMedium
                                                          .fontStyle,
                                                ),
                                                color: Color(0xFF555555),
                                                fontSize: 10.0,
                                                letterSpacing: 0.0,
                                                fontWeight:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyMedium
                                                        .fontWeight,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyMedium
                                                        .fontStyle,
                                              ),
                                        )
                                      ],
                                      style: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .override(
                                            font: GoogleFonts.inter(
                                              fontWeight:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .fontWeight,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .fontStyle,
                                            ),
                                            color: Color(0xFF555555),
                                            fontSize: 10.0,
                                            letterSpacing: 0.0,
                                            fontWeight:
                                                FlutterFlowTheme.of(context)
                                                    .bodyMedium
                                                    .fontWeight,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .bodyMedium
                                                    .fontStyle,
                                          ),
                                    ),
                                  ),
                                if (!widget.isMultiDay!)
                                  RichText(
                                    textScaler:
                                        MediaQuery.of(context).textScaler,
                                    text: TextSpan(
                                      children: [
                                        TextSpan(
                                          text: dateTimeFormat(
                                            "MMMMEEEEd",
                                            widget.startDateTime,
                                            locale: FFLocalizations.of(context)
                                                .languageCode,
                                          ),
                                          style: FlutterFlowTheme.of(context)
                                              .bodyMedium
                                              .override(
                                                font: GoogleFonts.inter(
                                                  fontWeight: FontWeight.normal,
                                                  fontStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodyMedium
                                                          .fontStyle,
                                                ),
                                                color: Color(0xFF555555),
                                                fontSize: 10.0,
                                                letterSpacing: 0.0,
                                                fontWeight: FontWeight.normal,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyMedium
                                                        .fontStyle,
                                              ),
                                        ),
                                        TextSpan(
                                          text: ', ',
                                          style: TextStyle(
                                            color: Color(0xFF555555),
                                          ),
                                        ),
                                        TextSpan(
                                          text: dateTimeFormat(
                                            "jm",
                                            widget.startDateTime,
                                            locale: FFLocalizations.of(context)
                                                .languageCode,
                                          ),
                                          style: TextStyle(
                                            color: Color(0xFF555555),
                                          ),
                                        ),
                                        TextSpan(
                                          text: '-',
                                          style: TextStyle(),
                                        ),
                                        TextSpan(
                                          text: dateTimeFormat(
                                            "jm",
                                            widget.endDateTime,
                                            locale: FFLocalizations.of(context)
                                                .languageCode,
                                          ),
                                          style: TextStyle(),
                                        ),
                                        TextSpan(
                                          text: (widget.durationHours !=
                                                      null) ||
                                                  (widget.durationMinutes !=
                                                      null)
                                              ? ' • '
                                              : ' ',
                                          style: TextStyle(),
                                        ),
                                        TextSpan(
                                          text: widget.durationHours != 0
                                              ? widget.durationHours!
                                                  .toString()
                                              : ' ',
                                          style: TextStyle(),
                                        ),
                                        TextSpan(
                                          text: widget.durationHours != 0
                                              ? (widget.durationHours == 1
                                                  ? ' hour '
                                                  : ' hours ')
                                              : ' ',
                                          style: TextStyle(),
                                        ),
                                        TextSpan(
                                          text: widget.durationMinutes != 0
                                              ? widget.durationMinutes!
                                                  .toString()
                                              : ' ',
                                          style: TextStyle(),
                                        ),
                                        TextSpan(
                                          text: widget.durationMinutes != 0
                                              ? (widget.durationMinutes == 1
                                                  ? ' minute '
                                                  : ' minutes ')
                                              : ' ',
                                          style: TextStyle(),
                                        )
                                      ],
                                      style: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .override(
                                            font: GoogleFonts.poppins(
                                              fontWeight: FontWeight.normal,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .fontStyle,
                                            ),
                                            color: Color(0xFF555555),
                                            fontSize: 10.0,
                                            letterSpacing: 0.0,
                                            fontWeight: FontWeight.normal,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .bodyMedium
                                                    .fontStyle,
                                          ),
                                    ),
                                  ),
                                if (widget.isMultiDay ?? true)
                                  RichText(
                                    textScaler:
                                        MediaQuery.of(context).textScaler,
                                    text: TextSpan(
                                      children: [
                                        TextSpan(
                                          text: dateTimeFormat(
                                            "MMMMEEEEd",
                                            widget.startDateTime,
                                            locale: FFLocalizations.of(context)
                                                .languageCode,
                                          ),
                                          style: FlutterFlowTheme.of(context)
                                              .bodyMedium
                                              .override(
                                                font: GoogleFonts.inter(
                                                  fontWeight:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodyMedium
                                                          .fontWeight,
                                                  fontStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodyMedium
                                                          .fontStyle,
                                                ),
                                                color: Color(0xFF555555),
                                                fontSize: 10.0,
                                                letterSpacing: 0.0,
                                                fontWeight:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyMedium
                                                        .fontWeight,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyMedium
                                                        .fontStyle,
                                              ),
                                        ),
                                        TextSpan(
                                          text: ' - ',
                                          style: FlutterFlowTheme.of(context)
                                              .bodyMedium
                                              .override(
                                                font: GoogleFonts.inter(
                                                  fontWeight:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodyMedium
                                                          .fontWeight,
                                                  fontStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodyMedium
                                                          .fontStyle,
                                                ),
                                                color: Color(0xFF555555),
                                                fontSize: 10.0,
                                                letterSpacing: 0.0,
                                                fontWeight:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyMedium
                                                        .fontWeight,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyMedium
                                                        .fontStyle,
                                              ),
                                        ),
                                        TextSpan(
                                          text: dateTimeFormat(
                                            "MMMMEEEEd",
                                            widget.endDateTime,
                                            locale: FFLocalizations.of(context)
                                                .languageCode,
                                          ),
                                          style: FlutterFlowTheme.of(context)
                                              .bodyMedium
                                              .override(
                                                font: GoogleFonts.inter(
                                                  fontWeight:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodyMedium
                                                          .fontWeight,
                                                  fontStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodyMedium
                                                          .fontStyle,
                                                ),
                                                color: Color(0xFF555555),
                                                fontSize: 10.0,
                                                letterSpacing: 0.0,
                                                fontWeight:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyMedium
                                                        .fontWeight,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyMedium
                                                        .fontStyle,
                                              ),
                                        )
                                      ],
                                      style: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .override(
                                            font: GoogleFonts.inter(
                                              fontWeight:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .fontWeight,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .fontStyle,
                                            ),
                                            color: Color(0xFF555555),
                                            fontSize: 10.0,
                                            letterSpacing: 0.0,
                                            fontWeight:
                                                FlutterFlowTheme.of(context)
                                                    .bodyMedium
                                                    .fontWeight,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .bodyMedium
                                                    .fontStyle,
                                          ),
                                    ),
                                  ),
                                if (widget.isRecurring ?? true)
                                  Text(
                                    'Recurs ${widget.recurs}',
                                    style: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .override(
                                          font: GoogleFonts.inter(
                                            fontWeight: FontWeight.w600,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .bodyMedium
                                                    .fontStyle,
                                          ),
                                          color: Color(0xFF555555),
                                          fontSize: 10.0,
                                          letterSpacing: 0.0,
                                          fontWeight: FontWeight.w600,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .bodyMedium
                                                  .fontStyle,
                                        ),
                                  ),
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding:
                        EdgeInsetsDirectional.fromSTEB(15.0, 20.0, 15.0, 0.0),
                    child: Row(
                      mainAxisSize: MainAxisSize.max,
                      children: [
                        Column(
                          mainAxisSize: MainAxisSize.max,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'About the Hive',
                              style: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .override(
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
                            Container(
                              constraints: BoxConstraints(
                                maxWidth:
                                    MediaQuery.sizeOf(context).width * 0.9,
                              ),
                              decoration: BoxDecoration(),
                              child: Text(
                                valueOrDefault<String>(
                                  widget.hiveDescription,
                                  'This is everything you need to know about the hive! Making sure it goes to newline correctly!',
                                ),
                                style: FlutterFlowTheme.of(context)
                                    .bodyMedium
                                    .override(
                                      font: GoogleFonts.arimo(
                                        fontWeight: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .fontWeight,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .fontStyle,
                                      ),
                                      color: Color(0xFF555555),
                                      fontSize: 16.0,
                                      letterSpacing: 0.0,
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontStyle,
                                    ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  if (!widget.isCustomLocation!)
                    Padding(
                      padding:
                          EdgeInsetsDirectional.fromSTEB(15.0, 15.0, 0.0, 0.0),
                      child: Row(
                        mainAxisSize: MainAxisSize.max,
                        children: [
                          Column(
                            mainAxisSize: MainAxisSize.max,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Location',
                                style: FlutterFlowTheme.of(context)
                                    .bodyMedium
                                    .override(
                                      font: GoogleFonts.poppins(
                                        fontWeight: FontWeight.bold,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .fontStyle,
                                      ),
                                      color:
                                          FlutterFlowTheme.of(context).primary,
                                      fontSize: 18.0,
                                      letterSpacing: 0.0,
                                      fontWeight: FontWeight.bold,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontStyle,
                                    ),
                              ),
                              InkWell(
                                splashColor: Colors.transparent,
                                focusColor: Colors.transparent,
                                hoverColor: Colors.transparent,
                                highlightColor: Colors.transparent,
                                onTap: () async {
                                  logFirebaseEvent(
                                      'DETAIL_HIVE_PREVIEW_Text_b1moulxq_ON_TAP');
                                  logFirebaseEvent('Text_custom_action');
                                  await actions.launchAppleMaps(
                                    widget.hiveLocation!,
                                  );
                                },
                                child: Text(
                                  valueOrDefault<String>(
                                    widget.isProtected!
                                        ? widget.city
                                        : widget.formattedAddress,
                                    'No Location Provided',
                                  ),
                                  style: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .override(
                                        font: GoogleFonts.poppins(
                                          fontWeight:
                                              FlutterFlowTheme.of(context)
                                                  .bodyMedium
                                                  .fontWeight,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .bodyMedium
                                                  .fontStyle,
                                        ),
                                        color: Color(0xFF555555),
                                        letterSpacing: 0.0,
                                        fontWeight: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .fontWeight,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .fontStyle,
                                      ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  if (widget.isCustomLocation ?? true)
                    Padding(
                      padding:
                          EdgeInsetsDirectional.fromSTEB(15.0, 15.0, 0.0, 0.0),
                      child: Row(
                        mainAxisSize: MainAxisSize.max,
                        children: [
                          Column(
                            mainAxisSize: MainAxisSize.max,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Location',
                                style: FlutterFlowTheme.of(context)
                                    .bodyMedium
                                    .override(
                                      font: GoogleFonts.poppins(
                                        fontWeight: FontWeight.bold,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .fontStyle,
                                      ),
                                      color:
                                          FlutterFlowTheme.of(context).primary,
                                      fontSize: 18.0,
                                      letterSpacing: 0.0,
                                      fontWeight: FontWeight.bold,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontStyle,
                                    ),
                              ),
                              InkWell(
                                splashColor: Colors.transparent,
                                focusColor: Colors.transparent,
                                hoverColor: Colors.transparent,
                                highlightColor: Colors.transparent,
                                onTap: () async {
                                  logFirebaseEvent(
                                      'DETAIL_HIVE_PREVIEW_Text_zqx625en_ON_TAP');
                                  logFirebaseEvent('Text_custom_action');
                                  await actions.launchMapsDirections(
                                    widget.customLocation!,
                                  );
                                },
                                child: Text(
                                  valueOrDefault<String>(
                                    widget.customLocation,
                                    'Custom Name',
                                  ),
                                  style: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .override(
                                        font: GoogleFonts.poppins(
                                          fontWeight:
                                              FlutterFlowTheme.of(context)
                                                  .bodyMedium
                                                  .fontWeight,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .bodyMedium
                                                  .fontStyle,
                                        ),
                                        color: Color(0xFF555555),
                                        letterSpacing: 0.0,
                                        fontWeight: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .fontWeight,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .fontStyle,
                                      ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  if (widget.linkInfo != null &&
                      (widget.linkInfo)!.isNotEmpty)
                    Padding(
                      padding:
                          EdgeInsetsDirectional.fromSTEB(15.0, 15.0, 0.0, 0.0),
                      child: Row(
                        mainAxisSize: MainAxisSize.max,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            mainAxisSize: MainAxisSize.max,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Link',
                                style: FlutterFlowTheme.of(context)
                                    .bodyMedium
                                    .override(
                                      font: GoogleFonts.poppins(
                                        fontWeight: FontWeight.bold,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .fontStyle,
                                      ),
                                      color:
                                          FlutterFlowTheme.of(context).primary,
                                      fontSize: 18.0,
                                      letterSpacing: 0.0,
                                      fontWeight: FontWeight.bold,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontStyle,
                                    ),
                              ),
                              FFButtonWidget(
                                onPressed: () {
                                  print('Button pressed ...');
                                },
                                text: widget.linkInfo!.firstOrNull!,
                                options: FFButtonOptions(
                                  height: 40.0,
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      16.0, 0.0, 16.0, 0.0),
                                  iconPadding: EdgeInsetsDirectional.fromSTEB(
                                      0.0, 0.0, 0.0, 0.0),
                                  color: FlutterFlowTheme.of(context).primary,
                                  textStyle: FlutterFlowTheme.of(context)
                                      .titleSmall
                                      .override(
                                        font: GoogleFonts.arimo(
                                          fontWeight:
                                              FlutterFlowTheme.of(context)
                                                  .titleSmall
                                                  .fontWeight,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .titleSmall
                                                  .fontStyle,
                                        ),
                                        color: Colors.white,
                                        letterSpacing: 0.0,
                                        fontWeight: FlutterFlowTheme.of(context)
                                            .titleSmall
                                            .fontWeight,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .titleSmall
                                            .fontStyle,
                                      ),
                                  elevation: 0.0,
                                  borderRadius: BorderRadius.circular(8.0),
                                ),
                              ),
                            ].divide(SizedBox(height: 5.0)),
                          ),
                        ],
                      ),
                    ),
                  Padding(
                    padding:
                        EdgeInsetsDirectional.fromSTEB(15.0, 20.0, 0.0, 0.0),
                    child: Row(
                      mainAxisSize: MainAxisSize.max,
                      children: [
                        Container(
                          width: 55.0,
                          height: 55.0,
                          decoration: BoxDecoration(
                            color: FlutterFlowTheme.of(context).primary,
                            shape: BoxShape.circle,
                          ),
                          child: Padding(
                            padding: EdgeInsets.all(1.0),
                            child: AuthUserStreamWidget(
                              builder: (context) => Container(
                                width: 200.0,
                                height: 200.0,
                                clipBehavior: Clip.antiAlias,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                ),
                                child: Image.network(
                                  currentUserPhoto != ''
                                      ? currentUserPhoto
                                      : FFAppConstants.defaultProfilePic,
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                          ),
                        ),
                        Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(
                              10.0, 0.0, 0.0, 0.0),
                          child: Column(
                            mainAxisSize: MainAxisSize.max,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              AuthUserStreamWidget(
                                builder: (context) => Text(
                                  valueOrDefault<bool>(
                                          currentUserDocument
                                              ?.isBusinessAccount,
                                          false)
                                      ? valueOrDefault(
                                          currentUserDocument?.businessName, '')
                                      : valueOrDefault(
                                          currentUserDocument?.name, ''),
                                  style: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .override(
                                        font: GoogleFonts.poppins(
                                          fontWeight: FontWeight.w600,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .bodyMedium
                                                  .fontStyle,
                                        ),
                                        fontSize: 12.0,
                                        letterSpacing: 0.0,
                                        fontWeight: FontWeight.w600,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .fontStyle,
                                      ),
                                ),
                              ),
                              RichText(
                                textScaler: MediaQuery.of(context).textScaler,
                                text: TextSpan(
                                  children: [
                                    TextSpan(
                                      text: 'Hives Hosted - ',
                                      style: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .override(
                                            font: GoogleFonts.poppins(
                                              fontWeight: FontWeight.w500,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .fontStyle,
                                            ),
                                            color: Color(0xFF555555),
                                            fontSize: 12.0,
                                            letterSpacing: 0.0,
                                            fontWeight: FontWeight.w500,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .bodyMedium
                                                    .fontStyle,
                                          ),
                                    ),
                                    TextSpan(
                                      text: formatNumber(
                                        valueOrDefault(
                                            currentUserDocument?.numHives, 0),
                                        formatType: FormatType.compact,
                                      ),
                                      style: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .override(
                                            font: GoogleFonts.poppins(
                                              fontWeight: FontWeight.w500,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .fontStyle,
                                            ),
                                            color: Color(0xFF555555),
                                            fontSize: 12.0,
                                            letterSpacing: 0.0,
                                            fontWeight: FontWeight.w500,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .bodyMedium
                                                    .fontStyle,
                                          ),
                                    )
                                  ],
                                  style: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .override(
                                        font: GoogleFonts.poppins(
                                          fontWeight: FontWeight.w500,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .bodyMedium
                                                  .fontStyle,
                                        ),
                                        color: Color(0xFF555555),
                                        fontSize: 12.0,
                                        letterSpacing: 0.0,
                                        fontWeight: FontWeight.w500,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .fontStyle,
                                      ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding:
                        EdgeInsetsDirectional.fromSTEB(0.0, 20.0, 0.0, 15.0),
                    child: FFButtonWidget(
                      onPressed: () async {
                        logFirebaseEvent(
                            'DETAIL_HIVE_PREVIEW_CREATE_HIVE_BTN_ON_T');
                        // Generate GeoHash
                        logFirebaseEvent('Button_GenerateGeoHash');
                        _model.geohash = await actions.generateGeohash(
                          widget.hiveLocation != null
                              ? widget.hiveLocation!
                              : FFAppState().defaultLocation!,
                        );
                        // Create Hive - Geohash
                        logFirebaseEvent('Button_CreateHive-Geohash');

                        var hivesRecordReference = HivesRecord.collection.doc();
                        await hivesRecordReference.set({
                          ...createHivesRecordData(
                            postTitle: widget.hiveTitle,
                            postDescription: widget.hiveDescription,
                            postUser: currentUserReference,
                            visibility: widget.visibility,
                            location: widget.hiveLocation != null
                                ? widget.hiveLocation
                                : null,
                            private:
                                widget.visibility == 'Private' ? true : false,
                            formattedAddress: widget.formattedAddress,
                            customLocation: widget.isCustomLocation!
                                ? widget.customLocation
                                : null,
                            isProtected: widget.isProtected,
                            state: widget.state,
                            city: widget.city,
                            isCustomName: widget.isCustomLocation,
                            durationHour: functions
                                .getDurationFromDateTime(widget.startDateTime!,
                                    widget.endDateTime!)
                                .firstOrNull
                                .toString(),
                            durationMinute: functions
                                .getDurationFromDateTime(widget.startDateTime!,
                                    widget.endDateTime!)
                                .elementAtOrNull(1)
                                .toString(),
                            hiveType: widget.hiveType,
                            isMultiDay: functions.isMultiDay(
                                widget.startDateTime!, widget.endDateTime!),
                            hostName:
                                valueOrDefault(currentUserDocument?.name, ''),
                            numberAttendees: 1,
                            hiveSize: 'small',
                            isRecurring: widget.isRecurring,
                            recurrenceInfo: createRecurrenceInfoStruct(
                              recurs: widget.recurs,
                              recursOn: widget.recursOn,
                              clearUnsetFields: false,
                              create: true,
                            ),
                            startDateTime: widget.startDateTime,
                            endDateTime: widget.endDateTime,
                            geohash: _model.geohash,
                            point: createLocationDataStruct(
                              geohash: _model.geohash,
                              geopoint: widget.hiveLocation,
                              clearUnsetFields: false,
                              create: true,
                            ),
                          ),
                          ...mapToFirestore(
                            {
                              'time_posted': FieldValue.serverTimestamp(),
                              'post_photos': widget.hivePhotos,
                              'usersThatRSVP': [currentUserReference],
                              'privateList': widget.privateHiveList,
                              'linkInfo': widget.linkInfo,
                              'groupRefs': widget.privateGroupList,
                            },
                          ),
                        });
                        _model.hive = HivesRecord.getDocumentFromData({
                          ...createHivesRecordData(
                            postTitle: widget.hiveTitle,
                            postDescription: widget.hiveDescription,
                            postUser: currentUserReference,
                            visibility: widget.visibility,
                            location: widget.hiveLocation != null
                                ? widget.hiveLocation
                                : null,
                            private:
                                widget.visibility == 'Private' ? true : false,
                            formattedAddress: widget.formattedAddress,
                            customLocation: widget.isCustomLocation!
                                ? widget.customLocation
                                : null,
                            isProtected: widget.isProtected,
                            state: widget.state,
                            city: widget.city,
                            isCustomName: widget.isCustomLocation,
                            durationHour: functions
                                .getDurationFromDateTime(widget.startDateTime!,
                                    widget.endDateTime!)
                                .firstOrNull
                                .toString(),
                            durationMinute: functions
                                .getDurationFromDateTime(widget.startDateTime!,
                                    widget.endDateTime!)
                                .elementAtOrNull(1)
                                .toString(),
                            hiveType: widget.hiveType,
                            isMultiDay: functions.isMultiDay(
                                widget.startDateTime!, widget.endDateTime!),
                            hostName:
                                valueOrDefault(currentUserDocument?.name, ''),
                            numberAttendees: 1,
                            hiveSize: 'small',
                            isRecurring: widget.isRecurring,
                            recurrenceInfo: createRecurrenceInfoStruct(
                              recurs: widget.recurs,
                              recursOn: widget.recursOn,
                              clearUnsetFields: false,
                              create: true,
                            ),
                            startDateTime: widget.startDateTime,
                            endDateTime: widget.endDateTime,
                            geohash: _model.geohash,
                            point: createLocationDataStruct(
                              geohash: _model.geohash,
                              geopoint: widget.hiveLocation,
                              clearUnsetFields: false,
                              create: true,
                            ),
                          ),
                          ...mapToFirestore(
                            {
                              'time_posted': DateTime.now(),
                              'post_photos': widget.hivePhotos,
                              'usersThatRSVP': [currentUserReference],
                              'privateList': widget.privateHiveList,
                              'linkInfo': widget.linkInfo,
                              'groupRefs': widget.privateGroupList,
                            },
                          ),
                        }, hivesRecordReference);
                        if (widget.isGroupChat) {
                          logFirebaseEvent('Button_backend_call');

                          await _model.hive!.reference.update({
                            ...createHivesRecordData(
                              createdInGroupChat: true,
                            ),
                            ...mapToFirestore(
                              {
                                'groupRefs':
                                    FieldValue.arrayUnion([widget.groupRef]),
                              },
                            ),
                          });
                          logFirebaseEvent('Button_backend_call');

                          await widget.groupRef!.update({
                            ...mapToFirestore(
                              {
                                'hiveCount': FieldValue.increment(1),
                              },
                            ),
                          });
                        } else {
                          logFirebaseEvent('Button_backend_call');

                          await _model.hive!.reference
                              .update(createHivesRecordData(
                            createdInGroupChat: false,
                          ));
                        }

                        logFirebaseEvent('Button_backend_call');

                        await currentUserReference!.update({
                          ...mapToFirestore(
                            {
                              'hivesGoingTo': FieldValue.arrayUnion(
                                  [_model.hive?.reference]),
                              'numHives': FieldValue.increment(1),
                            },
                          ),
                        });
                        if (valueOrDefault<bool>(
                            currentUserDocument?.isBusinessAccount, false)) {
                          logFirebaseEvent('Button_backend_call');

                          await currentUserReference!.update({
                            ...mapToFirestore(
                              {
                                'business_upcoming_hives':
                                    FieldValue.arrayUnion(
                                        [_model.hive?.reference]),
                              },
                            ),
                          });
                        } else {
                          logFirebaseEvent('Button_backend_call');

                          await HiveChatRecord.collection.doc().set({
                            ...createHiveChatRecordData(
                              userAuth: currentUserReference,
                              seenAuth: currentUserReference,
                              seenBol: false,
                              chatName: widget.hiveTitle,
                              chatImage: widget.hivePhotos?.firstOrNull,
                              associatedHive: _model.hive?.reference,
                              isAssociatedToHive: true,
                            ),
                            ...mapToFirestore(
                              {
                                'userOther': widget.privateHiveList,
                              },
                            ),
                          });
                        }

                        logFirebaseEvent('Button_update_app_state');
                        FFAppState().previousPage = 'previewHive';
                        FFAppState().currentPage = 'home';
                        FFAppState().allowedToNavigateBack = false;
                        FFAppState().navBarBoldTracker = 'home';
                        safeSetState(() {});
                        if (widget.isPrivate! && !widget.isGroupChat) {
                          logFirebaseEvent('Button_trigger_push_notification');
                          triggerPushNotification(
                            notificationTitle: 'New Private Hive Alert!',
                            notificationText:
                                '${valueOrDefault<bool>(currentUserDocument?.isBusinessAccount, false) ? valueOrDefault(currentUserDocument?.businessName, '') : valueOrDefault(currentUserDocument?.name, '')} invited you to a private Hive. Check it out!',
                            notificationImageUrl:
                                _model.hive?.postPhotos.firstOrNull,
                            notificationSound: 'default',
                            userRefs: widget.privateHiveList!.toList(),
                            initialPageName: 'detailHive',
                            parameterData: {
                              'hiveRef': _model.hive?.reference,
                            },
                          );
                        } else if (widget.isPrivate! && widget.isGroupChat) {
                          logFirebaseEvent('Button_backend_call');
                          _model.readGroupDoc =
                              await HiveChatRecord.getDocumentOnce(
                                  widget.groupRef!);
                          logFirebaseEvent('Button_trigger_push_notification');
                          triggerPushNotification(
                            notificationTitle:
                                'New Hive in ${_model.readGroupDoc?.chatName}!',
                            notificationText:
                                ' created “${widget.hiveTitle}”. Tap to view & RSVP.',
                            notificationImageUrl:
                                _model.hive?.postPhotos.firstOrNull,
                            notificationSound: 'default',
                            userRefs: widget.privateHiveList!.toList(),
                            initialPageName: 'detailHive',
                            parameterData: {
                              'hiveRef': _model.hive?.reference,
                            },
                          );
                          logFirebaseEvent('Button_navigate_to');

                          context.pushNamed(
                            HiveMessengerWidget.routeName,
                            queryParameters: {
                              'hiveRef': serializeParam(
                                _model.readGroupDoc,
                                ParamType.Document,
                              ),
                            }.withoutNulls,
                            extra: <String, dynamic>{
                              'hiveRef': _model.readGroupDoc,
                            },
                          );
                        } else {
                          logFirebaseEvent('Button_firestore_query');
                          _model.postUserConnections =
                              await queryUsersRecordOnce(
                            queryBuilder: (usersRecord) => usersRecord.where(
                              'connections',
                              arrayContains: currentUserReference,
                            ),
                          );
                          logFirebaseEvent('Button_trigger_push_notification');
                          triggerPushNotification(
                            notificationTitle: 'New Hive Alert!',
                            notificationText:
                                '${valueOrDefault<bool>(currentUserDocument?.isBusinessAccount, false) ? valueOrDefault(currentUserDocument?.businessName, '') : valueOrDefault(currentUserDocument?.name, '')} just shared a Hive. Check it out!',
                            notificationImageUrl:
                                _model.hive?.postPhotos.firstOrNull,
                            notificationSound: 'default',
                            userRefs: _model.postUserConnections!
                                .map((e) => e.reference)
                                .toList(),
                            initialPageName: 'detailHive',
                            parameterData: {
                              'hiveRef': _model.hive?.reference,
                            },
                          );
                        }

                        logFirebaseEvent('Button_navigate_to');

                        context.goNamed(HomeCopyWidget.routeName);

                        safeSetState(() {});
                      },
                      text: 'Create Hive',
                      options: FFButtonOptions(
                        width: MediaQuery.sizeOf(context).width * 0.5,
                        height: 40.0,
                        padding: EdgeInsetsDirectional.fromSTEB(
                            16.0, 0.0, 16.0, 0.0),
                        iconPadding:
                            EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
                        color: FlutterFlowTheme.of(context).primary,
                        textStyle:
                            FlutterFlowTheme.of(context).titleSmall.override(
                                  font: GoogleFonts.poppins(
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .titleSmall
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .titleSmall
                                        .fontStyle,
                                  ),
                                  color: Colors.white,
                                  letterSpacing: 0.0,
                                  fontWeight: FlutterFlowTheme.of(context)
                                      .titleSmall
                                      .fontWeight,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .titleSmall
                                      .fontStyle,
                                ),
                        elevation: 0.0,
                        borderRadius: BorderRadius.circular(8.0),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
