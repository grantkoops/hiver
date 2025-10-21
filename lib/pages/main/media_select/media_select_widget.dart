import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/custom_functions.dart' as functions;
import '/index.dart';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'media_select_model.dart';
export 'media_select_model.dart';

class MediaSelectWidget extends StatefulWidget {
  const MediaSelectWidget({
    super.key,
    required this.images,
    bool? isGroupChat,
    this.groupRef,
    this.groupMembers,
  }) : this.isGroupChat = isGroupChat ?? false;

  final List<String>? images;
  final bool isGroupChat;
  final DocumentReference? groupRef;
  final List<DocumentReference>? groupMembers;

  static String routeName = 'mediaSelect';
  static String routePath = '/mediaSelect';

  @override
  State<MediaSelectWidget> createState() => _MediaSelectWidgetState();
}

class _MediaSelectWidgetState extends State<MediaSelectWidget> {
  late MediaSelectModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => MediaSelectModel());

    logFirebaseEvent('screen_view', parameters: {'screen_name': 'mediaSelect'});
    // On page load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      logFirebaseEvent('MEDIA_SELECT_mediaSelect_ON_INIT_STATE');
      logFirebaseEvent('mediaSelect_update_page_state');
      _model.currentPhoto = widget.images?.firstOrNull;
      _model.selectedPhotos = widget.images!.toList().cast<String>();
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
          child: Align(
            alignment: AlignmentDirectional(0.0, 0.0),
            child: Container(
              constraints: BoxConstraints(
                maxWidth: 430.0,
              ),
              decoration: BoxDecoration(),
              child: Stack(
                children: [
                  Column(
                    mainAxisSize: MainAxisSize.max,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisSize: MainAxisSize.max,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            mainAxisSize: MainAxisSize.max,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              FlutterFlowIconButton(
                                borderColor: Colors.transparent,
                                borderRadius: 8.0,
                                buttonSize: 40.0,
                                icon: Icon(
                                  Icons.close,
                                  color: FlutterFlowTheme.of(context).primary,
                                  size: 24.0,
                                ),
                                onPressed: () async {
                                  logFirebaseEvent(
                                      'MEDIA_SELECT_PAGE_close_ICN_ON_TAP');
                                  logFirebaseEvent('IconButton_navigate_back');
                                  context.safePop();
                                },
                              ),
                              Text(
                                _model.createHive
                                    ? 'Create Hive'
                                    : 'Create Post',
                                style: FlutterFlowTheme.of(context)
                                    .headlineMedium
                                    .override(
                                      font: GoogleFonts.arimo(
                                        fontWeight: FontWeight.bold,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .headlineMedium
                                            .fontStyle,
                                      ),
                                      color:
                                          FlutterFlowTheme.of(context).primary,
                                      letterSpacing: 0.0,
                                      fontWeight: FontWeight.bold,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .headlineMedium
                                          .fontStyle,
                                    ),
                              ),
                            ],
                          ),
                          Padding(
                            padding: EdgeInsetsDirectional.fromSTEB(
                                0.0, 10.0, 10.0, 0.0),
                            child: FFButtonWidget(
                              onPressed: () async {
                                logFirebaseEvent(
                                    'MEDIA_SELECT_PAGE_NEXT_BTN_ON_TAP');
                                logFirebaseEvent('Button_navigate_to');

                                context.pushNamed(
                                  CreateAHiveWidget.routeName,
                                  queryParameters: {
                                    'photos': serializeParam(
                                      _model.imageBytes.isNotEmpty
                                          ? functions.uploadedFileToImagePath(
                                              _model.imageBytes.toList())
                                          : widget.images,
                                      ParamType.String,
                                      isList: true,
                                    ),
                                    'isGroupChat': serializeParam(
                                      widget.isGroupChat,
                                      ParamType.bool,
                                    ),
                                    'groupRef': serializeParam(
                                      widget.groupRef,
                                      ParamType.DocumentReference,
                                    ),
                                    'groupMembers': serializeParam(
                                      widget.groupMembers,
                                      ParamType.DocumentReference,
                                      isList: true,
                                    ),
                                  }.withoutNulls,
                                  extra: <String, dynamic>{
                                    kTransitionInfoKey: TransitionInfo(
                                      hasTransition: true,
                                      transitionType: PageTransitionType.fade,
                                      duration: Duration(milliseconds: 0),
                                    ),
                                  },
                                );
                              },
                              text: 'Next',
                              options: FFButtonOptions(
                                width: 80.0,
                                height: 40.0,
                                padding: EdgeInsetsDirectional.fromSTEB(
                                    10.0, 0.0, 10.0, 0.0),
                                iconPadding: EdgeInsetsDirectional.fromSTEB(
                                    0.0, 0.0, 0.0, 0.0),
                                color: FlutterFlowTheme.of(context).primary,
                                textStyle: FlutterFlowTheme.of(context)
                                    .titleSmall
                                    .override(
                                      font: GoogleFonts.arimo(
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
                      Container(
                        decoration: BoxDecoration(
                          color:
                              FlutterFlowTheme.of(context).secondaryBackground,
                        ),
                        child: Align(
                          alignment: AlignmentDirectional(1.0, 1.0),
                          child: Stack(
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(0.0),
                                child: Image.network(
                                  _model.currentPhoto!,
                                  width: double.infinity,
                                  height: 400.0,
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      Expanded(
                        child: Builder(
                          builder: (context) {
                            final photos = widget.images!.toList();

                            return GridView.builder(
                              padding: EdgeInsets.zero,
                              gridDelegate:
                                  SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 4,
                                childAspectRatio: 1.0,
                              ),
                              scrollDirection: Axis.vertical,
                              itemCount: photos.length,
                              itemBuilder: (context, photosIndex) {
                                final photosItem = photos[photosIndex];
                                return InkWell(
                                  splashColor: Colors.transparent,
                                  focusColor: Colors.transparent,
                                  hoverColor: Colors.transparent,
                                  highlightColor: Colors.transparent,
                                  onTap: () async {
                                    logFirebaseEvent(
                                        'MEDIA_SELECT_PAGE_Stack_qcwwg0fn_ON_TAP');
                                    if (_model.currentPhoto == photosItem) {
                                      if (_model.selectedPhotos.length > 1) {
                                        if (_model.selectedPhotos
                                            .contains(photosItem)) {
                                          logFirebaseEvent(
                                              'Stack_update_page_state');
                                          _model.removeFromSelectedPhotos(
                                              photosItem);
                                          safeSetState(() {});
                                        } else {
                                          logFirebaseEvent(
                                              'Stack_update_page_state');
                                          _model
                                              .addToSelectedPhotos(photosItem);
                                          safeSetState(() {});
                                        }

                                        return;
                                      } else {
                                        if (_model.selectedPhotos
                                            .contains(photosItem)) {
                                          return;
                                        }

                                        logFirebaseEvent(
                                            'Stack_update_page_state');
                                        _model.addToSelectedPhotos(photosItem);
                                        safeSetState(() {});
                                        return;
                                      }
                                    } else {
                                      logFirebaseEvent(
                                          'Stack_update_page_state');
                                      _model.currentPhoto = photosItem;
                                      safeSetState(() {});
                                    }
                                  },
                                  child: Stack(
                                    children: [
                                      ClipRRect(
                                        borderRadius:
                                            BorderRadius.circular(0.0),
                                        child: Image.network(
                                          (widget.images!
                                              .elementAtOrNull(photosIndex))!,
                                          width:
                                              MediaQuery.sizeOf(context).width *
                                                  0.333,
                                          height: 200.0,
                                          fit: BoxFit.cover,
                                        ),
                                      ),
                                      if (_model.selectedPhotos
                                          .contains(photosItem))
                                        Align(
                                          alignment:
                                              AlignmentDirectional(1.0, -1.0),
                                          child: Padding(
                                            padding:
                                                EdgeInsetsDirectional.fromSTEB(
                                                    0.0, 0.0, 2.0, 0.0),
                                            child: Icon(
                                              Icons.check_circle_outline,
                                              color: Color(0xFFFBAE17),
                                              size: 20.0,
                                            ),
                                          ),
                                        ),
                                    ],
                                  ),
                                );
                              },
                            );
                          },
                        ),
                      ),
                    ].divide(SizedBox(height: 5.0)),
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
