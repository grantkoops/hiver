import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/backend/firebase_storage/storage.dart';
import '/backend/push_notifications/push_notifications_util.dart';
import '/components/reusable/no_connections/no_connections_widget.dart';
import '/components/reusable/no_groups/no_groups_widget.dart';
import '/components/reusable/no_selection_msg/no_selection_msg_widget.dart';
import '/components/reusable/required_msg/required_msg_widget.dart';
import '/feed/location_selection/location_selection_widget.dart';
import '/feed/see_more_connections/see_more_connections_widget.dart';
import '/feed/see_more_groups/see_more_groups_widget.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/upload_data.dart';
import '/flutter_flow/custom_functions.dart' as functions;
import '/index.dart';
import 'package:collection/collection.dart';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:google_fonts/google_fonts.dart';
import 'create_buzz_model.dart';
export 'create_buzz_model.dart';

class CreateBuzzWidget extends StatefulWidget {
  const CreateBuzzWidget({
    super.key,
    this.groupRef,
    this.isGroupChat,
    this.groupMembers,
  });

  final DocumentReference? groupRef;
  final bool? isGroupChat;
  final List<DocumentReference>? groupMembers;

  static String routeName = 'createBuzz';
  static String routePath = '/createBuzz';

  @override
  State<CreateBuzzWidget> createState() => _CreateBuzzWidgetState();
}

class _CreateBuzzWidgetState extends State<CreateBuzzWidget> {
  late CreateBuzzModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => CreateBuzzModel());

    logFirebaseEvent('screen_view', parameters: {'screen_name': 'createBuzz'});
    // On page load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      logFirebaseEvent('CREATE_BUZZ_createBuzz_ON_INIT_STATE');
      await Future.wait([
        Future(() async {
          logFirebaseEvent('createBuzz_backend_call');
          _model.currentUserDoc =
              await UsersRecord.getDocumentOnce(currentUserReference!);
          for (int loop1Index = 0;
              loop1Index < _model.currentUserDoc!.connections.length;
              loop1Index++) {
            final currentLoop1Item =
                _model.currentUserDoc!.connections[loop1Index];
            logFirebaseEvent('createBuzz_backend_call');
            _model.connectionDoc = await UsersRecord.getDocumentOnce(
                (currentUserDocument?.connections.toList() ?? [])
                    .elementAtOrNull(loop1Index)!);
            logFirebaseEvent('createBuzz_update_page_state');
            _model.addToConnectionDocs(_model.connectionDoc!);
            safeSetState(() {});
          }
          logFirebaseEvent('createBuzz_firestore_query');
          _model.currentUserGroups = await queryHiveChatRecordOnce(
            queryBuilder: (hiveChatRecord) => hiveChatRecord.where(Filter.or(
              Filter(
                'userAuth',
                isEqualTo: currentUserReference,
              ),
              Filter(
                'userOther',
                arrayContains: currentUserReference,
              ),
            )),
          );
          for (int loop2Index = 0;
              loop2Index < _model.currentUserGroups!.length;
              loop2Index++) {
            final currentLoop2Item = _model.currentUserGroups![loop2Index];
            logFirebaseEvent('createBuzz_update_page_state');
            _model.addToGroupDocs(currentLoop2Item);
            safeSetState(() {});
          }
        }),
        Future(() async {
          if (widget.isGroupChat == true) {
            logFirebaseEvent('createBuzz_update_page_state');
            _model.selectedText = 'Private';
            _model.selectedUsers =
                widget.groupMembers!.toList().cast<DocumentReference>();
            _model.isGroup = true;
            safeSetState(() {});
          } else {
            logFirebaseEvent('createBuzz_update_page_state');
            _model.isGroup = false;
            safeSetState(() {});
          }
        }),
      ]);
    });

    _model.descTextController ??= TextEditingController();
    _model.descFocusNode ??= FocusNode();

    _model.shareToGroupSwitchValue = false;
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
        backgroundColor: FlutterFlowTheme.of(context).secondaryBackground,
        appBar: AppBar(
          backgroundColor: FlutterFlowTheme.of(context).secondaryBackground,
          automaticallyImplyLeading: false,
          title: Row(
            mainAxisSize: MainAxisSize.max,
            children: [
              FlutterFlowIconButton(
                borderRadius: 8.0,
                buttonSize: 30.0,
                icon: Icon(
                  Icons.chevron_left,
                  color: FlutterFlowTheme.of(context).primary,
                  size: 15.0,
                ),
                onPressed: () async {
                  logFirebaseEvent('CREATE_BUZZ_PAGE_chevron_left_ICN_ON_TAP');
                  logFirebaseEvent('IconButton_navigate_back');
                  context.safePop();
                },
              ),
              Text(
                'Create a Buzz',
                style: FlutterFlowTheme.of(context).headlineMedium.override(
                      font: GoogleFonts.poppins(
                        fontWeight: FontWeight.bold,
                        fontStyle: FlutterFlowTheme.of(context)
                            .headlineMedium
                            .fontStyle,
                      ),
                      color: FlutterFlowTheme.of(context).primary,
                      fontSize: 18.0,
                      letterSpacing: 0.0,
                      fontWeight: FontWeight.bold,
                      fontStyle:
                          FlutterFlowTheme.of(context).headlineMedium.fontStyle,
                    ),
              ),
            ],
          ),
          actions: [],
          centerTitle: false,
          elevation: 0.0,
        ),
        body: SafeArea(
          top: true,
          child: Form(
            key: _model.formKey,
            autovalidateMode: AutovalidateMode.disabled,
            child: Column(
              mainAxisSize: MainAxisSize.max,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      mainAxisSize: MainAxisSize.max,
                      children: [
                        Align(
                          alignment: AlignmentDirectional(0.0, -1.0),
                          child: Container(
                            constraints: BoxConstraints(
                              maxWidth: 770.0,
                            ),
                            decoration: BoxDecoration(),
                            child: Padding(
                              padding: EdgeInsetsDirectional.fromSTEB(
                                  30.0, 0.0, 30.0, 0.0),
                              child: Column(
                                mainAxisSize: MainAxisSize.max,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  if (!(_model.images.isNotEmpty) ||
                                      (_model.images.length == 0))
                                    InkWell(
                                      splashColor: Colors.transparent,
                                      focusColor: Colors.transparent,
                                      hoverColor: Colors.transparent,
                                      highlightColor: Colors.transparent,
                                      onTap: () async {
                                        logFirebaseEvent(
                                            'CREATE_BUZZ_PAGE_SelectImage_ON_TAP');
                                        logFirebaseEvent(
                                            'SelectImage_upload_media_to_firebase');
                                        final selectedMedia = await selectMedia(
                                          imageQuality: 100,
                                          mediaSource: MediaSource.photoGallery,
                                          multiImage: true,
                                        );
                                        if (selectedMedia != null &&
                                            selectedMedia.every((m) =>
                                                validateFileFormat(
                                                    m.storagePath, context))) {
                                          safeSetState(() => _model
                                                  .isDataUploading_uploadData0zn1 =
                                              true);
                                          var selectedUploadedFiles =
                                              <FFUploadedFile>[];

                                          var downloadUrls = <String>[];
                                          try {
                                            selectedUploadedFiles =
                                                selectedMedia
                                                    .map((m) => FFUploadedFile(
                                                          name: m.storagePath
                                                              .split('/')
                                                              .last,
                                                          bytes: m.bytes,
                                                          height: m.dimensions
                                                              ?.height,
                                                          width: m.dimensions
                                                              ?.width,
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
                                            _model.isDataUploading_uploadData0zn1 =
                                                false;
                                          }
                                          if (selectedUploadedFiles.length ==
                                                  selectedMedia.length &&
                                              downloadUrls.length ==
                                                  selectedMedia.length) {
                                            safeSetState(() {
                                              _model.uploadedLocalFiles_uploadData0zn1 =
                                                  selectedUploadedFiles;
                                              _model.uploadedFileUrls_uploadData0zn1 =
                                                  downloadUrls;
                                            });
                                          } else {
                                            safeSetState(() {});
                                            return;
                                          }
                                        }

                                        logFirebaseEvent(
                                            'SelectImage_update_page_state');
                                        _model.images = _model
                                            .uploadedFileUrls_uploadData0zn1
                                            .toList()
                                            .cast<String>();
                                        safeSetState(() {});
                                      },
                                      child: Container(
                                        width: double.infinity,
                                        height: 160.0,
                                        decoration: BoxDecoration(
                                          color: FlutterFlowTheme.of(context)
                                              .secondaryBackground,
                                          borderRadius:
                                              BorderRadius.circular(10.0),
                                          border: Border.all(
                                            color: Color(0xD9D9DCD8),
                                            width: 1.0,
                                          ),
                                        ),
                                        alignment:
                                            AlignmentDirectional(0.0, 0.0),
                                        child: Row(
                                          mainAxisSize: MainAxisSize.max,
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: [
                                            Icon(
                                              Icons.file_upload_outlined,
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .primaryText,
                                              size: 20.0,
                                            ),
                                            Text(
                                              'Add photos (Optional)',
                                              style: FlutterFlowTheme.of(
                                                      context)
                                                  .bodyMedium
                                                  .override(
                                                    font: GoogleFonts.poppins(
                                                      fontWeight:
                                                          FontWeight.w500,
                                                      fontStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .bodyMedium
                                                              .fontStyle,
                                                    ),
                                                    color: Color(0xFF989898),
                                                    letterSpacing: 0.0,
                                                    fontWeight: FontWeight.w500,
                                                    fontStyle:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .bodyMedium
                                                            .fontStyle,
                                                  ),
                                            ),
                                          ].divide(SizedBox(width: 5.0)),
                                        ),
                                      ),
                                    ),
                                  if (_model.images.isNotEmpty)
                                    Container(
                                      width: double.infinity,
                                      height: 250.0,
                                      decoration: BoxDecoration(
                                        color: FlutterFlowTheme.of(context)
                                            .secondaryBackground,
                                        borderRadius:
                                            BorderRadius.circular(10.0),
                                        border: Border.all(
                                          color: Color(0xD9D9DCD8),
                                          width: 1.0,
                                        ),
                                      ),
                                      alignment: AlignmentDirectional(0.0, 0.0),
                                      child: Builder(
                                        builder: (context) {
                                          final allImages =
                                              _model.images.toList();

                                          return SingleChildScrollView(
                                            scrollDirection: Axis.horizontal,
                                            child: Row(
                                              mainAxisSize: MainAxisSize.max,
                                              mainAxisAlignment:
                                                  MainAxisAlignment.start,
                                              children: List.generate(
                                                      allImages.length,
                                                      (allImagesIndex) {
                                                final allImagesItem =
                                                    allImages[allImagesIndex];
                                                return Container(
                                                  height: 240.0,
                                                  child: Stack(
                                                    alignment:
                                                        AlignmentDirectional(
                                                            1.0, 0.0),
                                                    children: [
                                                      ClipRRect(
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(8.0),
                                                        child: Image.network(
                                                          allImagesItem,
                                                          width: 270.0,
                                                          height: 230.0,
                                                          fit: BoxFit.cover,
                                                        ),
                                                      ),
                                                      Align(
                                                        alignment:
                                                            AlignmentDirectional(
                                                                1.0, -1.0),
                                                        child: InkWell(
                                                          splashColor: Colors
                                                              .transparent,
                                                          focusColor: Colors
                                                              .transparent,
                                                          hoverColor: Colors
                                                              .transparent,
                                                          highlightColor: Colors
                                                              .transparent,
                                                          onTap: () async {
                                                            logFirebaseEvent(
                                                                'CREATE_BUZZ_Container_oz2385jn_ON_TAP');
                                                            logFirebaseEvent(
                                                                'Container_update_page_state');
                                                            _model.removeFromImages(
                                                                allImagesItem);
                                                            safeSetState(() {});
                                                          },
                                                          child: Container(
                                                            width: 30.0,
                                                            height: 30.0,
                                                            decoration:
                                                                BoxDecoration(
                                                              color: Color(
                                                                  0xFFDCD8D8),
                                                              shape: BoxShape
                                                                  .circle,
                                                            ),
                                                            alignment:
                                                                AlignmentDirectional(
                                                                    0.0, 0.0),
                                                            child: Icon(
                                                              Icons.close,
                                                              color: FlutterFlowTheme
                                                                      .of(context)
                                                                  .primaryText,
                                                              size: 20.0,
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                );
                                              })
                                                  .divide(SizedBox(width: 10.0))
                                                  .addToStart(
                                                      SizedBox(width: 10.0))
                                                  .addToEnd(
                                                      SizedBox(width: 10.0)),
                                            ),
                                          );
                                        },
                                      ),
                                    ),
                                  Container(
                                    width: 370.0,
                                    height: 92.0,
                                    decoration: BoxDecoration(
                                      color: FlutterFlowTheme.of(context)
                                          .secondaryBackground,
                                      borderRadius: BorderRadius.circular(10.0),
                                      border: Border.all(
                                        color: Color(0xD9D9DCD8),
                                        width: 1.0,
                                      ),
                                    ),
                                    child: TextFormField(
                                      controller: _model.descTextController,
                                      focusNode: _model.descFocusNode,
                                      autofocus: true,
                                      textCapitalization:
                                          TextCapitalization.sentences,
                                      obscureText: false,
                                      decoration: InputDecoration(
                                        labelText:
                                            'What’s the buzz? Share what you\'re up to…',
                                        labelStyle: FlutterFlowTheme.of(context)
                                            .headlineMedium
                                            .override(
                                              font: GoogleFonts.poppins(
                                                fontWeight: FontWeight.w500,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .headlineMedium
                                                        .fontStyle,
                                              ),
                                              color: Color(0xFF989898),
                                              fontSize: 12.0,
                                              letterSpacing: 0.0,
                                              fontWeight: FontWeight.w500,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .headlineMedium
                                                      .fontStyle,
                                            ),
                                        hintStyle: FlutterFlowTheme.of(context)
                                            .headlineMedium
                                            .override(
                                              font: GoogleFonts.poppins(
                                                fontWeight: FontWeight.w500,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .headlineMedium
                                                        .fontStyle,
                                              ),
                                              color: Color(0xFF989898),
                                              fontSize: 12.0,
                                              letterSpacing: 0.0,
                                              fontWeight: FontWeight.w500,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .headlineMedium
                                                      .fontStyle,
                                            ),
                                        enabledBorder: InputBorder.none,
                                        focusedBorder: InputBorder.none,
                                        errorBorder: InputBorder.none,
                                        focusedErrorBorder: InputBorder.none,
                                        contentPadding:
                                            EdgeInsetsDirectional.fromSTEB(
                                                16.0, 0.0, 16.0, 0.0),
                                      ),
                                      style: FlutterFlowTheme.of(context)
                                          .headlineMedium
                                          .override(
                                            font: GoogleFonts.poppins(
                                              fontWeight: FontWeight.w500,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .headlineMedium
                                                      .fontStyle,
                                            ),
                                            color: Color(0xFF989898),
                                            fontSize: 12.0,
                                            letterSpacing: 0.0,
                                            fontWeight: FontWeight.w500,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .headlineMedium
                                                    .fontStyle,
                                          ),
                                      maxLines: 5,
                                      minLines: 1,
                                      cursorColor:
                                          FlutterFlowTheme.of(context).primary,
                                      enableInteractiveSelection: false,
                                      validator: _model
                                          .descTextControllerValidator
                                          .asValidator(context),
                                      inputFormatters: [
                                        if (!isAndroid && !isiOS)
                                          TextInputFormatter.withFunction(
                                              (oldValue, newValue) {
                                            return TextEditingValue(
                                              selection: newValue.selection,
                                              text: newValue.text
                                                  .toCapitalization(
                                                      TextCapitalization
                                                          .sentences),
                                            );
                                          }),
                                      ],
                                    ),
                                  ),
                                  InkWell(
                                    splashColor: Colors.transparent,
                                    focusColor: Colors.transparent,
                                    hoverColor: Colors.transparent,
                                    highlightColor: Colors.transparent,
                                    onTap: () async {
                                      logFirebaseEvent(
                                          'CREATE_BUZZ_PAGE_Location_ON_TAP');
                                      logFirebaseEvent('Location_bottom_sheet');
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
                                              padding: MediaQuery.viewInsetsOf(
                                                  context),
                                              child: LocationSelectionWidget(
                                                location: _model.buzzLocation,
                                              ),
                                            ),
                                          );
                                        },
                                      ).then((value) => safeSetState(
                                          () => _model.getLocation = value));

                                      logFirebaseEvent(
                                          'Location_update_page_state');
                                      _model.buzzLocation = _model.getLocation;
                                      safeSetState(() {});

                                      safeSetState(() {});
                                    },
                                    child: Container(
                                      width: 370.0,
                                      height: 50.0,
                                      decoration: BoxDecoration(
                                        color: FlutterFlowTheme.of(context)
                                            .secondaryBackground,
                                        borderRadius:
                                            BorderRadius.circular(10.0),
                                        border: Border.all(
                                          color: Color(0xD9D9DCD8),
                                          width: 1.0,
                                        ),
                                      ),
                                      child: Stack(
                                        children: [
                                          Align(
                                            alignment:
                                                AlignmentDirectional(1.0, 0.0),
                                            child: Padding(
                                              padding: EdgeInsetsDirectional
                                                  .fromSTEB(
                                                      0.0, 0.0, 10.0, 0.0),
                                              child: Icon(
                                                Icons.keyboard_arrow_right,
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .primary,
                                                size: 18.0,
                                              ),
                                            ),
                                          ),
                                          Align(
                                            alignment:
                                                AlignmentDirectional(-1.0, 0.0),
                                            child: Padding(
                                              padding: EdgeInsetsDirectional
                                                  .fromSTEB(
                                                      15.0, 0.0, 0.0, 0.0),
                                              child: Text(
                                                valueOrDefault<String>(
                                                  () {
                                                    if (_model.buzzLocation
                                                            ?.map !=
                                                        null) {
                                                      return _model.buzzLocation
                                                          ?.mapName;
                                                    } else if (_model
                                                                .buzzLocation
                                                                ?.customLocation !=
                                                            null &&
                                                        _model.buzzLocation
                                                                ?.customLocation !=
                                                            '') {
                                                      return _model.buzzLocation
                                                          ?.customLocation;
                                                    } else {
                                                      return 'Add Location';
                                                    }
                                                  }(),
                                                  'Add Location',
                                                ),
                                                style: FlutterFlowTheme.of(
                                                        context)
                                                    .bodyMedium
                                                    .override(
                                                      font: GoogleFonts.poppins(
                                                        fontWeight:
                                                            FontWeight.w500,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontStyle,
                                                      ),
                                                      color: Color(0xFF989898),
                                                      fontSize: 12.0,
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                          FontWeight.w500,
                                                      fontStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .bodyMedium
                                                              .fontStyle,
                                                    ),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                  Row(
                                    mainAxisSize: MainAxisSize.max,
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Flexible(
                                        child: InkWell(
                                          splashColor: Colors.transparent,
                                          focusColor: Colors.transparent,
                                          hoverColor: Colors.transparent,
                                          highlightColor: Colors.transparent,
                                          onTap: () async {
                                            logFirebaseEvent(
                                                'CREATE_BUZZ_PAGE_Date_ON_TAP');
                                            logFirebaseEvent(
                                                'Date_date_time_picker');
                                            final _datePicked1Date =
                                                await showDatePicker(
                                              context: context,
                                              initialDate: getCurrentTimestamp,
                                              firstDate: (getCurrentTimestamp ??
                                                  DateTime(1900)),
                                              lastDate: DateTime(2050),
                                              builder: (context, child) {
                                                return wrapInMaterialDatePickerTheme(
                                                  context,
                                                  child!,
                                                  headerBackgroundColor:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .primary,
                                                  headerForegroundColor:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .info,
                                                  headerTextStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .headlineLarge
                                                          .override(
                                                            font: GoogleFonts
                                                                .arimo(
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w600,
                                                              fontStyle: FlutterFlowTheme
                                                                      .of(context)
                                                                  .headlineLarge
                                                                  .fontStyle,
                                                            ),
                                                            fontSize: 32.0,
                                                            letterSpacing: 0.0,
                                                            fontWeight:
                                                                FontWeight.w600,
                                                            fontStyle:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .headlineLarge
                                                                    .fontStyle,
                                                          ),
                                                  pickerBackgroundColor:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .secondaryBackground,
                                                  pickerForegroundColor:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .primaryText,
                                                  selectedDateTimeBackgroundColor:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .primary,
                                                  selectedDateTimeForegroundColor:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .info,
                                                  actionButtonForegroundColor:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .primaryText,
                                                  iconSize: 24.0,
                                                );
                                              },
                                            );

                                            if (_datePicked1Date != null) {
                                              safeSetState(() {
                                                _model.datePicked1 = DateTime(
                                                  _datePicked1Date.year,
                                                  _datePicked1Date.month,
                                                  _datePicked1Date.day,
                                                );
                                              });
                                            } else if (_model.datePicked1 !=
                                                null) {
                                              safeSetState(() {
                                                _model.datePicked1 =
                                                    getCurrentTimestamp;
                                              });
                                            }
                                          },
                                          child: Container(
                                            height: 50.0,
                                            decoration: BoxDecoration(
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .secondaryBackground,
                                              borderRadius:
                                                  BorderRadius.circular(10.0),
                                              border: Border.all(
                                                color: Color(0xD9D9DCD8),
                                                width: 1.0,
                                              ),
                                            ),
                                            child: Stack(
                                              children: [
                                                Align(
                                                  alignment:
                                                      AlignmentDirectional(
                                                          -1.0, 0.0),
                                                  child: Padding(
                                                    padding:
                                                        EdgeInsetsDirectional
                                                            .fromSTEB(15.0, 0.0,
                                                                0.0, 0.0),
                                                    child: Text(
                                                      _model.datePicked1 != null
                                                          ? dateTimeFormat(
                                                              "yMMMd",
                                                              _model
                                                                  .datePicked1,
                                                              locale: FFLocalizations
                                                                      .of(context)
                                                                  .languageCode,
                                                            )
                                                          : 'Date',
                                                      style: FlutterFlowTheme
                                                              .of(context)
                                                          .bodyMedium
                                                          .override(
                                                            font: GoogleFonts
                                                                .poppins(
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w500,
                                                              fontStyle:
                                                                  FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .fontStyle,
                                                            ),
                                                            color: Color(
                                                                0xFF989898),
                                                            fontSize: 12.0,
                                                            letterSpacing: 0.0,
                                                            fontWeight:
                                                                FontWeight.w500,
                                                            fontStyle:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .fontStyle,
                                                          ),
                                                    ),
                                                  ),
                                                ),
                                                Align(
                                                  alignment:
                                                      AlignmentDirectional(
                                                          1.0, 0.0),
                                                  child: Padding(
                                                    padding:
                                                        EdgeInsetsDirectional
                                                            .fromSTEB(0.0, 0.0,
                                                                10.0, 0.0),
                                                    child: Icon(
                                                      Icons
                                                          .calendar_today_outlined,
                                                      color: Color(0xFF989898),
                                                      size: 18.0,
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ),
                                      Flexible(
                                        child: InkWell(
                                          splashColor: Colors.transparent,
                                          focusColor: Colors.transparent,
                                          hoverColor: Colors.transparent,
                                          highlightColor: Colors.transparent,
                                          onTap: () async {
                                            logFirebaseEvent(
                                                'CREATE_BUZZ_PAGE_Time_ON_TAP');
                                            logFirebaseEvent(
                                                'Time_date_time_picker');

                                            final _datePicked2Time =
                                                await showTimePicker(
                                              context: context,
                                              initialTime:
                                                  TimeOfDay.fromDateTime(
                                                      getCurrentTimestamp),
                                              builder: (context, child) {
                                                return wrapInMaterialTimePickerTheme(
                                                  context,
                                                  child!,
                                                  headerBackgroundColor:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .primary,
                                                  headerForegroundColor:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .info,
                                                  headerTextStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .headlineLarge
                                                          .override(
                                                            font: GoogleFonts
                                                                .arimo(
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w600,
                                                              fontStyle: FlutterFlowTheme
                                                                      .of(context)
                                                                  .headlineLarge
                                                                  .fontStyle,
                                                            ),
                                                            fontSize: 32.0,
                                                            letterSpacing: 0.0,
                                                            fontWeight:
                                                                FontWeight.w600,
                                                            fontStyle:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .headlineLarge
                                                                    .fontStyle,
                                                          ),
                                                  pickerBackgroundColor:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .secondaryBackground,
                                                  pickerForegroundColor:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .primaryText,
                                                  selectedDateTimeBackgroundColor:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .primary,
                                                  selectedDateTimeForegroundColor:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .info,
                                                  actionButtonForegroundColor:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .primaryText,
                                                  iconSize: 24.0,
                                                );
                                              },
                                            );
                                            if (_datePicked2Time != null) {
                                              safeSetState(() {
                                                _model.datePicked2 = DateTime(
                                                  getCurrentTimestamp.year,
                                                  getCurrentTimestamp.month,
                                                  getCurrentTimestamp.day,
                                                  _datePicked2Time.hour,
                                                  _datePicked2Time.minute,
                                                );
                                              });
                                            } else if (_model.datePicked2 !=
                                                null) {
                                              safeSetState(() {
                                                _model.datePicked2 =
                                                    getCurrentTimestamp;
                                              });
                                            }
                                          },
                                          child: Container(
                                            height: 50.0,
                                            decoration: BoxDecoration(
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .secondaryBackground,
                                              borderRadius:
                                                  BorderRadius.circular(10.0),
                                              border: Border.all(
                                                color: Color(0xD9D9DCD8),
                                                width: 1.0,
                                              ),
                                            ),
                                            child: Stack(
                                              children: [
                                                Align(
                                                  alignment:
                                                      AlignmentDirectional(
                                                          -1.0, 0.0),
                                                  child: Padding(
                                                    padding:
                                                        EdgeInsetsDirectional
                                                            .fromSTEB(15.0, 0.0,
                                                                0.0, 0.0),
                                                    child: Text(
                                                      _model.datePicked2 != null
                                                          ? dateTimeFormat(
                                                              "jm",
                                                              _model
                                                                  .datePicked2,
                                                              locale: FFLocalizations
                                                                      .of(context)
                                                                  .languageCode,
                                                            )
                                                          : 'Time',
                                                      style: FlutterFlowTheme
                                                              .of(context)
                                                          .bodyMedium
                                                          .override(
                                                            font: GoogleFonts
                                                                .poppins(
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w500,
                                                              fontStyle:
                                                                  FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .fontStyle,
                                                            ),
                                                            color: Color(
                                                                0xFF989898),
                                                            fontSize: 12.0,
                                                            letterSpacing: 0.0,
                                                            fontWeight:
                                                                FontWeight.w500,
                                                            fontStyle:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .fontStyle,
                                                          ),
                                                    ),
                                                  ),
                                                ),
                                                Align(
                                                  alignment:
                                                      AlignmentDirectional(
                                                          1.0, 0.0),
                                                  child: Padding(
                                                    padding:
                                                        EdgeInsetsDirectional
                                                            .fromSTEB(0.0, 0.0,
                                                                10.0, 0.0),
                                                    child: Icon(
                                                      Icons.access_time,
                                                      color: Color(0xFF989898),
                                                      size: 18.0,
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ),
                                    ].divide(SizedBox(width: 10.0)),
                                  ),
                                  if (_model.isGroup == false)
                                    Container(
                                      width: double.infinity,
                                      decoration: BoxDecoration(
                                        color: FlutterFlowTheme.of(context)
                                            .secondaryBackground,
                                        borderRadius:
                                            BorderRadius.circular(10.0),
                                        border: Border.all(
                                          color: Color(0xD9D9DCD8),
                                          width: 1.0,
                                        ),
                                      ),
                                      child: Padding(
                                        padding: EdgeInsetsDirectional.fromSTEB(
                                            12.0, 15.0, 12.0, 15.0),
                                        child: Column(
                                          mainAxisSize: MainAxisSize.max,
                                          children: [
                                            Align(
                                              alignment: AlignmentDirectional(
                                                  -1.0, -1.0),
                                              child: Text(
                                                'Who are you telling',
                                                style: FlutterFlowTheme.of(
                                                        context)
                                                    .bodyMedium
                                                    .override(
                                                      font: GoogleFonts.poppins(
                                                        fontWeight:
                                                            FontWeight.w500,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontStyle,
                                                      ),
                                                      color: Color(0xFF989898),
                                                      fontSize: 12.0,
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                          FontWeight.w500,
                                                      fontStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .bodyMedium
                                                              .fontStyle,
                                                    ),
                                              ),
                                            ),
                                            Padding(
                                              padding: EdgeInsetsDirectional
                                                  .fromSTEB(
                                                      0.0, 15.0, 0.0, 10.0),
                                              child: SingleChildScrollView(
                                                scrollDirection:
                                                    Axis.horizontal,
                                                child: Row(
                                                  mainAxisSize:
                                                      MainAxisSize.max,
                                                  mainAxisAlignment:
                                                      MainAxisAlignment.center,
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
                                                            'CREATE_BUZZ_Container_c32zizrz_ON_TAP');
                                                        logFirebaseEvent(
                                                            'Container_update_page_state');
                                                        _model.selectedText =
                                                            'Everyone';
                                                        safeSetState(() {});
                                                      },
                                                      child: Container(
                                                        width: 105.0,
                                                        height: 43.0,
                                                        decoration:
                                                            BoxDecoration(
                                                          color: FlutterFlowTheme
                                                                  .of(context)
                                                              .secondaryBackground,
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(
                                                                      20.0),
                                                          border: Border.all(
                                                            color: _model
                                                                        .selectedText ==
                                                                    'Everyone'
                                                                ? FlutterFlowTheme.of(
                                                                        context)
                                                                    .primary
                                                                : FlutterFlowTheme.of(
                                                                        context)
                                                                    .alternate,
                                                            width: 1.0,
                                                          ),
                                                        ),
                                                        alignment:
                                                            AlignmentDirectional(
                                                                0.0, 0.0),
                                                        child: Text(
                                                          'Everyone',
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
                                                                color: _model
                                                                            .selectedText ==
                                                                        'Everyone'
                                                                    ? FlutterFlowTheme.of(
                                                                            context)
                                                                        .primaryText
                                                                    : Color(
                                                                        0xFF989898),
                                                                fontSize: 13.0,
                                                                letterSpacing:
                                                                    0.0,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w500,
                                                                fontStyle: FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .fontStyle,
                                                              ),
                                                        ),
                                                      ),
                                                    ),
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
                                                            'CREATE_BUZZ_Container_4bqojbyx_ON_TAP');
                                                        logFirebaseEvent(
                                                            'Container_update_page_state');
                                                        _model.selectedText =
                                                            'Connections';
                                                        safeSetState(() {});
                                                      },
                                                      child: Container(
                                                        width: 128.0,
                                                        height: 43.0,
                                                        decoration:
                                                            BoxDecoration(
                                                          color: FlutterFlowTheme
                                                                  .of(context)
                                                              .secondaryBackground,
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(
                                                                      20.0),
                                                          border: Border.all(
                                                            color: _model
                                                                        .selectedText ==
                                                                    'Connections'
                                                                ? FlutterFlowTheme.of(
                                                                        context)
                                                                    .primary
                                                                : FlutterFlowTheme.of(
                                                                        context)
                                                                    .alternate,
                                                            width: 1.0,
                                                          ),
                                                        ),
                                                        alignment:
                                                            AlignmentDirectional(
                                                                0.0, 0.0),
                                                        child: Text(
                                                          'Connections',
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
                                                                color: _model
                                                                            .selectedText ==
                                                                        'Connections'
                                                                    ? FlutterFlowTheme.of(
                                                                            context)
                                                                        .primaryText
                                                                    : Color(
                                                                        0xFF989898),
                                                                fontSize: 13.0,
                                                                letterSpacing:
                                                                    0.0,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w500,
                                                                fontStyle: FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .fontStyle,
                                                              ),
                                                        ),
                                                      ),
                                                    ),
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
                                                            'CREATE_BUZZ_Container_3qu49v0g_ON_TAP');
                                                        logFirebaseEvent(
                                                            'Container_update_page_state');
                                                        _model.selectedText =
                                                            'Private';
                                                        safeSetState(() {});
                                                      },
                                                      child: Container(
                                                        width: 91.0,
                                                        height: 43.0,
                                                        decoration:
                                                            BoxDecoration(
                                                          color: FlutterFlowTheme
                                                                  .of(context)
                                                              .secondaryBackground,
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(
                                                                      20.0),
                                                          border: Border.all(
                                                            color: _model
                                                                        .selectedText ==
                                                                    'Private'
                                                                ? FlutterFlowTheme.of(
                                                                        context)
                                                                    .primary
                                                                : FlutterFlowTheme.of(
                                                                        context)
                                                                    .alternate,
                                                            width: 1.0,
                                                          ),
                                                        ),
                                                        alignment:
                                                            AlignmentDirectional(
                                                                0.0, 0.0),
                                                        child: Text(
                                                          'Private',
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
                                                                color: _model
                                                                            .selectedText ==
                                                                        'Private'
                                                                    ? FlutterFlowTheme.of(
                                                                            context)
                                                                        .primaryText
                                                                    : Color(
                                                                        0xFF989898),
                                                                fontSize: 13.0,
                                                                letterSpacing:
                                                                    0.0,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w500,
                                                                fontStyle: FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .fontStyle,
                                                              ),
                                                        ),
                                                      ),
                                                    ),
                                                  ].divide(
                                                      SizedBox(width: 5.0)),
                                                ),
                                              ),
                                            ),
                                            Align(
                                              alignment: AlignmentDirectional(
                                                  0.0, -1.0),
                                              child: Text(
                                                'This allows you to share the Hive to ${() {
                                                  if (_model.selectedText ==
                                                      'Private') {
                                                    return 'your selected connections/groups.';
                                                  } else if (_model
                                                          .selectedText ==
                                                      'Connections') {
                                                    return 'your connections.';
                                                  } else {
                                                    return 'everyone.';
                                                  }
                                                }()}',
                                                textAlign: TextAlign.center,
                                                style: FlutterFlowTheme.of(
                                                        context)
                                                    .bodyMedium
                                                    .override(
                                                      font: GoogleFonts.poppins(
                                                        fontWeight:
                                                            FontWeight.w500,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontStyle,
                                                      ),
                                                      color: Color(0xFF989898),
                                                      fontSize: 10.0,
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                          FontWeight.w500,
                                                      fontStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .bodyMedium
                                                              .fontStyle,
                                                    ),
                                              ),
                                            ),
                                            if (_model.selectedText ==
                                                'Private')
                                              Container(
                                                decoration: BoxDecoration(),
                                                child: Column(
                                                  mainAxisSize:
                                                      MainAxisSize.max,
                                                  children: [
                                                    Padding(
                                                      padding:
                                                          EdgeInsetsDirectional
                                                              .fromSTEB(
                                                                  0.0,
                                                                  5.0,
                                                                  0.0,
                                                                  0.0),
                                                      child: Row(
                                                        mainAxisSize:
                                                            MainAxisSize.max,
                                                        mainAxisAlignment:
                                                            MainAxisAlignment
                                                                .spaceBetween,
                                                        crossAxisAlignment:
                                                            CrossAxisAlignment
                                                                .center,
                                                        children: [
                                                          Align(
                                                            alignment:
                                                                AlignmentDirectional(
                                                                    -1.0, -1.0),
                                                            child: Text(
                                                              'Share to Groups',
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
                                                                    fontSize:
                                                                        12.0,
                                                                    letterSpacing:
                                                                        0.0,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w500,
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodyMedium
                                                                        .fontStyle,
                                                                  ),
                                                            ),
                                                          ),
                                                          Transform.scale(
                                                            scaleX: 0.9,
                                                            scaleY: 0.9,
                                                            child:
                                                                Switch.adaptive(
                                                              value: _model
                                                                  .shareToGroupSwitchValue!,
                                                              onChanged:
                                                                  (newValue) async {
                                                                safeSetState(() =>
                                                                    _model.shareToGroupSwitchValue =
                                                                        newValue);
                                                                if (newValue) {
                                                                  logFirebaseEvent(
                                                                      'CREATE_BUZZ_ShareToGroupSwitch_ON_TOGGLE');
                                                                  logFirebaseEvent(
                                                                      'ShareToGroupSwitch_update_page_state');
                                                                  _model.selectedUsers =
                                                                      [];
                                                                  safeSetState(
                                                                      () {});
                                                                } else {
                                                                  logFirebaseEvent(
                                                                      'CREATE_BUZZ_ShareToGroupSwitch_ON_TOGGLE');
                                                                  logFirebaseEvent(
                                                                      'ShareToGroupSwitch_update_page_state');
                                                                  _model.selectedGroups =
                                                                      [];
                                                                  safeSetState(
                                                                      () {});
                                                                }
                                                              },
                                                              activeColor:
                                                                  FlutterFlowTheme.of(
                                                                          context)
                                                                      .primaryBackground,
                                                              activeTrackColor:
                                                                  FlutterFlowTheme.of(
                                                                          context)
                                                                      .primary,
                                                              inactiveTrackColor:
                                                                  FlutterFlowTheme.of(
                                                                          context)
                                                                      .alternate,
                                                              inactiveThumbColor:
                                                                  FlutterFlowTheme.of(
                                                                          context)
                                                                      .secondaryBackground,
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                    if (_model
                                                            .shareToGroupSwitchValue ==
                                                        false)
                                                      Align(
                                                        alignment:
                                                            AlignmentDirectional(
                                                                -1.0, -1.0),
                                                        child: Padding(
                                                          padding:
                                                              EdgeInsetsDirectional
                                                                  .fromSTEB(
                                                                      0.0,
                                                                      5.0,
                                                                      0.0,
                                                                      0.0),
                                                          child: Builder(
                                                            builder: (context) {
                                                              final allUsers =
                                                                  _model
                                                                      .selectedUsers
                                                                      .toList();

                                                              return SingleChildScrollView(
                                                                scrollDirection:
                                                                    Axis.horizontal,
                                                                child: Row(
                                                                  mainAxisSize:
                                                                      MainAxisSize
                                                                          .max,
                                                                  children: List.generate(
                                                                      allUsers
                                                                          .length,
                                                                      (allUsersIndex) {
                                                                    final allUsersItem =
                                                                        allUsers[
                                                                            allUsersIndex];
                                                                    return StreamBuilder<
                                                                        UsersRecord>(
                                                                      stream: UsersRecord
                                                                          .getDocument(
                                                                              allUsersItem),
                                                                      builder:
                                                                          (context,
                                                                              snapshot) {
                                                                        // Customize what your widget looks like when it's loading.
                                                                        if (!snapshot
                                                                            .hasData) {
                                                                          return Center(
                                                                            child:
                                                                                SizedBox(
                                                                              width: 100.0,
                                                                              height: 100.0,
                                                                              child: SpinKitCircle(
                                                                                color: FlutterFlowTheme.of(context).primary,
                                                                                size: 100.0,
                                                                              ),
                                                                            ),
                                                                          );
                                                                        }

                                                                        final stackUsersRecord =
                                                                            snapshot.data!;

                                                                        return Container(
                                                                          width:
                                                                              55.0,
                                                                          height:
                                                                              55.0,
                                                                          child:
                                                                              Stack(
                                                                            alignment:
                                                                                AlignmentDirectional(0.0, 0.0),
                                                                            children: [
                                                                              Container(
                                                                                width: 50.0,
                                                                                height: 50.0,
                                                                                clipBehavior: Clip.antiAlias,
                                                                                decoration: BoxDecoration(
                                                                                  shape: BoxShape.circle,
                                                                                ),
                                                                                child: Image.network(
                                                                                  stackUsersRecord.photoUrl != '' ? stackUsersRecord.photoUrl : FFAppConstants.defaultProfilePic,
                                                                                  fit: BoxFit.cover,
                                                                                ),
                                                                              ),
                                                                              Align(
                                                                                alignment: AlignmentDirectional(1.0, -1.0),
                                                                                child: InkWell(
                                                                                  splashColor: Colors.transparent,
                                                                                  focusColor: Colors.transparent,
                                                                                  hoverColor: Colors.transparent,
                                                                                  highlightColor: Colors.transparent,
                                                                                  onTap: () async {
                                                                                    logFirebaseEvent('CREATE_BUZZ_Container_5eeo0njk_ON_TAP');
                                                                                    logFirebaseEvent('Container_update_page_state');
                                                                                    _model.removeFromSelectedUsers(stackUsersRecord.reference);
                                                                                    safeSetState(() {});
                                                                                  },
                                                                                  child: Container(
                                                                                    width: 20.0,
                                                                                    height: 20.0,
                                                                                    decoration: BoxDecoration(
                                                                                      color: Color(0xFFD9D9D9),
                                                                                      shape: BoxShape.circle,
                                                                                    ),
                                                                                    alignment: AlignmentDirectional(0.0, 0.0),
                                                                                    child: Icon(
                                                                                      Icons.close,
                                                                                      color: FlutterFlowTheme.of(context).primaryText,
                                                                                      size: 16.0,
                                                                                    ),
                                                                                  ),
                                                                                ),
                                                                              ),
                                                                            ],
                                                                          ),
                                                                        );
                                                                      },
                                                                    );
                                                                  }).divide(
                                                                      SizedBox(
                                                                          width:
                                                                              10.0)),
                                                                ),
                                                              );
                                                            },
                                                          ),
                                                        ),
                                                      ),
                                                    if (_model
                                                            .shareToGroupSwitchValue ==
                                                        true)
                                                      Align(
                                                        alignment:
                                                            AlignmentDirectional(
                                                                -1.0, -1.0),
                                                        child: Padding(
                                                          padding:
                                                              EdgeInsetsDirectional
                                                                  .fromSTEB(
                                                                      0.0,
                                                                      5.0,
                                                                      0.0,
                                                                      0.0),
                                                          child: Builder(
                                                            builder: (context) {
                                                              final allGroups =
                                                                  _model
                                                                      .selectedGroups
                                                                      .toList();

                                                              return SingleChildScrollView(
                                                                scrollDirection:
                                                                    Axis.horizontal,
                                                                child: Row(
                                                                  mainAxisSize:
                                                                      MainAxisSize
                                                                          .max,
                                                                  children: List.generate(
                                                                      allGroups
                                                                          .length,
                                                                      (allGroupsIndex) {
                                                                    final allGroupsItem =
                                                                        allGroups[
                                                                            allGroupsIndex];
                                                                    return StreamBuilder<
                                                                        HiveChatRecord>(
                                                                      stream: HiveChatRecord
                                                                          .getDocument(
                                                                              allGroupsItem),
                                                                      builder:
                                                                          (context,
                                                                              snapshot) {
                                                                        // Customize what your widget looks like when it's loading.
                                                                        if (!snapshot
                                                                            .hasData) {
                                                                          return Center(
                                                                            child:
                                                                                SizedBox(
                                                                              width: 100.0,
                                                                              height: 100.0,
                                                                              child: SpinKitCircle(
                                                                                color: FlutterFlowTheme.of(context).primary,
                                                                                size: 100.0,
                                                                              ),
                                                                            ),
                                                                          );
                                                                        }

                                                                        final stackHiveChatRecord =
                                                                            snapshot.data!;

                                                                        return Container(
                                                                          width:
                                                                              67.0,
                                                                          height:
                                                                              75.0,
                                                                          child:
                                                                              Stack(
                                                                            alignment:
                                                                                AlignmentDirectional(0.0, 0.0),
                                                                            children: [
                                                                              Padding(
                                                                                padding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 5.0),
                                                                                child: Container(
                                                                                  width: 55.0,
                                                                                  height: 55.0,
                                                                                  clipBehavior: Clip.antiAlias,
                                                                                  decoration: BoxDecoration(
                                                                                    shape: BoxShape.circle,
                                                                                  ),
                                                                                  child: Image.network(
                                                                                    stackHiveChatRecord.chatImage != '' ? stackHiveChatRecord.chatImage : FFAppConstants.defaultProfilePic,
                                                                                    fit: BoxFit.cover,
                                                                                  ),
                                                                                ),
                                                                              ),
                                                                              Align(
                                                                                alignment: AlignmentDirectional(1.0, -1.0),
                                                                                child: InkWell(
                                                                                  splashColor: Colors.transparent,
                                                                                  focusColor: Colors.transparent,
                                                                                  hoverColor: Colors.transparent,
                                                                                  highlightColor: Colors.transparent,
                                                                                  onTap: () async {
                                                                                    logFirebaseEvent('CREATE_BUZZ_Container_4ue3kazy_ON_TAP');
                                                                                    logFirebaseEvent('Container_update_page_state');
                                                                                    _model.removeFromSelectedGroups(stackHiveChatRecord.reference);
                                                                                    safeSetState(() {});
                                                                                  },
                                                                                  child: Container(
                                                                                    width: 20.0,
                                                                                    height: 20.0,
                                                                                    decoration: BoxDecoration(
                                                                                      color: Color(0xFFD9D9D9),
                                                                                      shape: BoxShape.circle,
                                                                                    ),
                                                                                    alignment: AlignmentDirectional(0.0, 0.0),
                                                                                    child: Icon(
                                                                                      Icons.close,
                                                                                      color: FlutterFlowTheme.of(context).primaryText,
                                                                                      size: 16.0,
                                                                                    ),
                                                                                  ),
                                                                                ),
                                                                              ),
                                                                              Align(
                                                                                alignment: AlignmentDirectional(0.0, 1.0),
                                                                                child: Text(
                                                                                  stackHiveChatRecord.chatName,
                                                                                  style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                        font: GoogleFonts.poppins(
                                                                                          fontWeight: FontWeight.w500,
                                                                                          fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                        ),
                                                                                        color: Color(0xFF989898),
                                                                                        fontSize: 10.0,
                                                                                        letterSpacing: 0.0,
                                                                                        fontWeight: FontWeight.w500,
                                                                                        fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                      ),
                                                                                ),
                                                                              ),
                                                                            ],
                                                                          ),
                                                                        );
                                                                      },
                                                                    );
                                                                  }).divide(
                                                                      SizedBox(
                                                                          width:
                                                                              10.0)),
                                                                ),
                                                              );
                                                            },
                                                          ),
                                                        ),
                                                      ),
                                                    Padding(
                                                      padding:
                                                          EdgeInsetsDirectional
                                                              .fromSTEB(
                                                                  0.0,
                                                                  15.0,
                                                                  0.0,
                                                                  0.0),
                                                      child: Row(
                                                        mainAxisSize:
                                                            MainAxisSize.max,
                                                        mainAxisAlignment:
                                                            MainAxisAlignment
                                                                .spaceBetween,
                                                        children: [
                                                          Text(
                                                            'Suggested',
                                                            style: FlutterFlowTheme
                                                                    .of(context)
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
                                                                      .primary,
                                                                  fontSize:
                                                                      12.0,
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
                                                          InkWell(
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
                                                                  'CREATE_BUZZ_PAGE_Text_h2okekmd_ON_TAP');
                                                              if (_model
                                                                      .shareToGroupSwitchValue ==
                                                                  false) {
                                                                logFirebaseEvent(
                                                                    'Text_bottom_sheet');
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
                                                                            SeeMoreConnectionsWidget(
                                                                          selectedUsers:
                                                                              _model.selectedUsers,
                                                                        ),
                                                                      ),
                                                                    );
                                                                  },
                                                                ).then((value) =>
                                                                    safeSetState(() =>
                                                                        _model.getSelectedConnections =
                                                                            value));

                                                                logFirebaseEvent(
                                                                    'Text_update_page_state');
                                                                _model.selectedUsers = _model
                                                                    .getSelectedConnections!
                                                                    .toList()
                                                                    .cast<
                                                                        DocumentReference>();
                                                                safeSetState(
                                                                    () {});
                                                              } else {
                                                                logFirebaseEvent(
                                                                    'Text_bottom_sheet');
                                                                await showModalBottomSheet(
                                                                  isScrollControlled:
                                                                      true,
                                                                  backgroundColor:
                                                                      Colors
                                                                          .transparent,
                                                                  enableDrag:
                                                                      false,
                                                                  useSafeArea:
                                                                      true,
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
                                                                            SeeMoreGroupsWidget(
                                                                          selectedGroups:
                                                                              _model.selectedGroups,
                                                                        ),
                                                                      ),
                                                                    );
                                                                  },
                                                                ).then((value) =>
                                                                    safeSetState(() =>
                                                                        _model.getSelectedGroups =
                                                                            value));

                                                                logFirebaseEvent(
                                                                    'Text_update_page_state');
                                                                _model.selectedGroups = _model
                                                                    .getSelectedGroups!
                                                                    .toList()
                                                                    .cast<
                                                                        DocumentReference>();
                                                                safeSetState(
                                                                    () {});
                                                              }

                                                              safeSetState(
                                                                  () {});
                                                            },
                                                            child: Text(
                                                              'See more',
                                                              style: FlutterFlowTheme
                                                                      .of(context)
                                                                  .bodyMedium
                                                                  .override(
                                                                    font: GoogleFonts
                                                                        .poppins(
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .w600,
                                                                      fontStyle: FlutterFlowTheme.of(
                                                                              context)
                                                                          .bodyMedium
                                                                          .fontStyle,
                                                                    ),
                                                                    color: Color(
                                                                        0xFF989898),
                                                                    fontSize:
                                                                        10.0,
                                                                    letterSpacing:
                                                                        0.0,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w600,
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodyMedium
                                                                        .fontStyle,
                                                                  ),
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                    if (_model
                                                            .shareToGroupSwitchValue ==
                                                        false)
                                                      Padding(
                                                        padding:
                                                            EdgeInsetsDirectional
                                                                .fromSTEB(
                                                                    0.0,
                                                                    15.0,
                                                                    0.0,
                                                                    0.0),
                                                        child: Container(
                                                          width:
                                                              double.infinity,
                                                          decoration:
                                                              BoxDecoration(
                                                            color: FlutterFlowTheme
                                                                    .of(context)
                                                                .secondaryBackground,
                                                            boxShadow: [
                                                              BoxShadow(
                                                                blurRadius: 4.0,
                                                                color: Color(
                                                                    0x33000000),
                                                                offset: Offset(
                                                                  0.0,
                                                                  0.0,
                                                                ),
                                                              )
                                                            ],
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        8.0),
                                                            border: Border.all(
                                                              color: Color(
                                                                  0xFFD9D9D9),
                                                            ),
                                                          ),
                                                          child: Column(
                                                            mainAxisSize:
                                                                MainAxisSize
                                                                    .max,
                                                            children: [
                                                              if (_model
                                                                  .connectionDocs
                                                                  .isNotEmpty)
                                                                Builder(
                                                                  builder:
                                                                      (context) {
                                                                    final connections = _model
                                                                        .connectionDocs
                                                                        .toList()
                                                                        .take(3)
                                                                        .toList();

                                                                    return ListView
                                                                        .separated(
                                                                      padding:
                                                                          EdgeInsets
                                                                              .fromLTRB(
                                                                        0,
                                                                        0,
                                                                        0,
                                                                        5.0,
                                                                      ),
                                                                      shrinkWrap:
                                                                          true,
                                                                      scrollDirection:
                                                                          Axis.vertical,
                                                                      itemCount:
                                                                          connections
                                                                              .length,
                                                                      separatorBuilder: (_,
                                                                              __) =>
                                                                          SizedBox(
                                                                              height: 5.0),
                                                                      itemBuilder:
                                                                          (context,
                                                                              connectionsIndex) {
                                                                        final connectionsItem =
                                                                            connections[connectionsIndex];
                                                                        return Container(
                                                                          width:
                                                                              double.infinity,
                                                                          height:
                                                                              50.0,
                                                                          child:
                                                                              Stack(
                                                                            children: [
                                                                              Padding(
                                                                                padding: EdgeInsetsDirectional.fromSTEB(12.0, 8.0, 0.0, 0.0),
                                                                                child: Row(
                                                                                  mainAxisSize: MainAxisSize.max,
                                                                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                                                  children: [
                                                                                    Row(
                                                                                      mainAxisSize: MainAxisSize.max,
                                                                                      children: [
                                                                                        Container(
                                                                                          decoration: BoxDecoration(
                                                                                            color: FlutterFlowTheme.of(context).primary,
                                                                                            shape: BoxShape.circle,
                                                                                            border: Border.all(
                                                                                              color: FlutterFlowTheme.of(context).primary,
                                                                                            ),
                                                                                          ),
                                                                                          alignment: AlignmentDirectional(0.0, 0.0),
                                                                                          child: Container(
                                                                                            width: 45.0,
                                                                                            height: 45.0,
                                                                                            clipBehavior: Clip.antiAlias,
                                                                                            decoration: BoxDecoration(
                                                                                              shape: BoxShape.circle,
                                                                                            ),
                                                                                            child: Image.network(
                                                                                              connectionsItem.photoUrl != '' ? connectionsItem.photoUrl : FFAppConstants.defaultProfilePic,
                                                                                              fit: BoxFit.cover,
                                                                                            ),
                                                                                          ),
                                                                                        ),
                                                                                        Expanded(
                                                                                          child: Column(
                                                                                            mainAxisSize: MainAxisSize.max,
                                                                                            crossAxisAlignment: CrossAxisAlignment.start,
                                                                                            children: [
                                                                                              Text(
                                                                                                connectionsItem.name,
                                                                                                style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                                      font: GoogleFonts.poppins(
                                                                                                        fontWeight: FontWeight.bold,
                                                                                                        fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                                      ),
                                                                                                      color: Color(0xFF989898),
                                                                                                      fontSize: 11.0,
                                                                                                      letterSpacing: 0.0,
                                                                                                      fontWeight: FontWeight.bold,
                                                                                                      fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                                    ),
                                                                                              ),
                                                                                              Text(
                                                                                                connectionsItem.displayName,
                                                                                                style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                                      font: GoogleFonts.poppins(
                                                                                                        fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                                        fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                                      ),
                                                                                                      color: Color(0xFF989898),
                                                                                                      fontSize: 11.0,
                                                                                                      letterSpacing: 0.0,
                                                                                                      fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                                      fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                                    ),
                                                                                              ),
                                                                                            ],
                                                                                          ),
                                                                                        ),
                                                                                      ].divide(SizedBox(width: 20.0)),
                                                                                    ),
                                                                                  ],
                                                                                ),
                                                                              ),
                                                                              Align(
                                                                                alignment: AlignmentDirectional(1.0, 1.0),
                                                                                child: Container(
                                                                                  width: MediaQuery.sizeOf(context).width * 0.57,
                                                                                  height: 1.0,
                                                                                  decoration: BoxDecoration(
                                                                                    color: Color(0xFFDCD8D8),
                                                                                    borderRadius: BorderRadius.circular(0.5),
                                                                                  ),
                                                                                ),
                                                                              ),
                                                                              Align(
                                                                                alignment: AlignmentDirectional(1.0, 0.0),
                                                                                child: Padding(
                                                                                  padding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 10.0, 0.0),
                                                                                  child: Column(
                                                                                    mainAxisSize: MainAxisSize.max,
                                                                                    mainAxisAlignment: MainAxisAlignment.center,
                                                                                    children: [
                                                                                      Builder(
                                                                                        builder: (context) {
                                                                                          if (_model.selectedUsers.contains(connectionsItem.reference)) {
                                                                                            return InkWell(
                                                                                              splashColor: Colors.transparent,
                                                                                              focusColor: Colors.transparent,
                                                                                              hoverColor: Colors.transparent,
                                                                                              highlightColor: Colors.transparent,
                                                                                              onTap: () async {
                                                                                                logFirebaseEvent('CREATE_BUZZ_PAGE_Icon_7l2iz2c8_ON_TAP');
                                                                                                logFirebaseEvent('Icon_update_page_state');
                                                                                                _model.removeFromSelectedUsers(connectionsItem.reference);
                                                                                                safeSetState(() {});
                                                                                              },
                                                                                              child: Icon(
                                                                                                Icons.circle_sharp,
                                                                                                color: FlutterFlowTheme.of(context).primary,
                                                                                                size: 18.0,
                                                                                              ),
                                                                                            );
                                                                                          } else {
                                                                                            return InkWell(
                                                                                              splashColor: Colors.transparent,
                                                                                              focusColor: Colors.transparent,
                                                                                              hoverColor: Colors.transparent,
                                                                                              highlightColor: Colors.transparent,
                                                                                              onTap: () async {
                                                                                                logFirebaseEvent('CREATE_BUZZ_PAGE_Icon_rwv2pnvx_ON_TAP');
                                                                                                logFirebaseEvent('Icon_update_page_state');
                                                                                                _model.addToSelectedUsers(connectionsItem.reference);
                                                                                                safeSetState(() {});
                                                                                              },
                                                                                              child: Icon(
                                                                                                Icons.circle_outlined,
                                                                                                color: FlutterFlowTheme.of(context).primary,
                                                                                                size: 18.0,
                                                                                              ),
                                                                                            );
                                                                                          }
                                                                                        },
                                                                                      ),
                                                                                    ],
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
                                                              if (!(_model
                                                                  .connectionDocs
                                                                  .isNotEmpty))
                                                                Padding(
                                                                  padding:
                                                                      EdgeInsets
                                                                          .all(
                                                                              5.0),
                                                                  child:
                                                                      wrapWithModel(
                                                                    model: _model
                                                                        .noConnectionsModel,
                                                                    updateCallback: () =>
                                                                        safeSetState(
                                                                            () {}),
                                                                    child:
                                                                        NoConnectionsWidget(),
                                                                  ),
                                                                ),
                                                            ]
                                                                .addToStart(
                                                                    SizedBox(
                                                                        height:
                                                                            8.0))
                                                                .addToEnd(
                                                                    SizedBox(
                                                                        height:
                                                                            8.0)),
                                                          ),
                                                        ),
                                                      ),
                                                    if (_model
                                                            .shareToGroupSwitchValue ==
                                                        true)
                                                      Padding(
                                                        padding:
                                                            EdgeInsetsDirectional
                                                                .fromSTEB(
                                                                    0.0,
                                                                    15.0,
                                                                    0.0,
                                                                    0.0),
                                                        child: Container(
                                                          width:
                                                              double.infinity,
                                                          decoration:
                                                              BoxDecoration(
                                                            color: FlutterFlowTheme
                                                                    .of(context)
                                                                .secondaryBackground,
                                                            boxShadow: [
                                                              BoxShadow(
                                                                blurRadius: 4.0,
                                                                color: Color(
                                                                    0x33000000),
                                                                offset: Offset(
                                                                  0.0,
                                                                  0.0,
                                                                ),
                                                              )
                                                            ],
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        8.0),
                                                            border: Border.all(
                                                              color: Color(
                                                                  0xFFD9D9D9),
                                                            ),
                                                          ),
                                                          child: Column(
                                                            mainAxisSize:
                                                                MainAxisSize
                                                                    .max,
                                                            children: [
                                                              if (_model
                                                                  .groupDocs
                                                                  .isNotEmpty)
                                                                Builder(
                                                                  builder:
                                                                      (context) {
                                                                    final groups = _model
                                                                        .groupDocs
                                                                        .toList()
                                                                        .take(3)
                                                                        .toList();

                                                                    return ListView
                                                                        .separated(
                                                                      padding:
                                                                          EdgeInsets
                                                                              .fromLTRB(
                                                                        0,
                                                                        0,
                                                                        0,
                                                                        5.0,
                                                                      ),
                                                                      shrinkWrap:
                                                                          true,
                                                                      scrollDirection:
                                                                          Axis.vertical,
                                                                      itemCount:
                                                                          groups
                                                                              .length,
                                                                      separatorBuilder: (_,
                                                                              __) =>
                                                                          SizedBox(
                                                                              height: 5.0),
                                                                      itemBuilder:
                                                                          (context,
                                                                              groupsIndex) {
                                                                        final groupsItem =
                                                                            groups[groupsIndex];
                                                                        return Container(
                                                                          width:
                                                                              double.infinity,
                                                                          height:
                                                                              50.0,
                                                                          child:
                                                                              Stack(
                                                                            children: [
                                                                              Padding(
                                                                                padding: EdgeInsetsDirectional.fromSTEB(12.0, 8.0, 0.0, 0.0),
                                                                                child: Row(
                                                                                  mainAxisSize: MainAxisSize.max,
                                                                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                                                  children: [
                                                                                    Row(
                                                                                      mainAxisSize: MainAxisSize.max,
                                                                                      children: [
                                                                                        Container(
                                                                                          decoration: BoxDecoration(
                                                                                            color: FlutterFlowTheme.of(context).primary,
                                                                                            shape: BoxShape.circle,
                                                                                            border: Border.all(
                                                                                              color: FlutterFlowTheme.of(context).primary,
                                                                                            ),
                                                                                          ),
                                                                                          alignment: AlignmentDirectional(0.0, 0.0),
                                                                                          child: Container(
                                                                                            width: 45.0,
                                                                                            height: 45.0,
                                                                                            clipBehavior: Clip.antiAlias,
                                                                                            decoration: BoxDecoration(
                                                                                              shape: BoxShape.circle,
                                                                                            ),
                                                                                            child: Image.network(
                                                                                              groupsItem.chatImage != '' ? groupsItem.chatImage : FFAppConstants.defaultProfilePic,
                                                                                              fit: BoxFit.cover,
                                                                                            ),
                                                                                          ),
                                                                                        ),
                                                                                        Expanded(
                                                                                          child: Column(
                                                                                            mainAxisSize: MainAxisSize.max,
                                                                                            crossAxisAlignment: CrossAxisAlignment.start,
                                                                                            children: [
                                                                                              Text(
                                                                                                groupsItem.chatName,
                                                                                                style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                                      font: GoogleFonts.poppins(
                                                                                                        fontWeight: FontWeight.bold,
                                                                                                        fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                                      ),
                                                                                                      color: Color(0xFF989898),
                                                                                                      fontSize: 11.0,
                                                                                                      letterSpacing: 0.0,
                                                                                                      fontWeight: FontWeight.bold,
                                                                                                      fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                                    ),
                                                                                              ),
                                                                                              Text(
                                                                                                'Members: ${(1 + valueOrDefault<int>(
                                                                                                      groupsItem.userOther.length,
                                                                                                      0,
                                                                                                    )).toString()}',
                                                                                                style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                                      font: GoogleFonts.poppins(
                                                                                                        fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                                        fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                                      ),
                                                                                                      color: Color(0xFF989898),
                                                                                                      fontSize: 11.0,
                                                                                                      letterSpacing: 0.0,
                                                                                                      fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                                      fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                                    ),
                                                                                              ),
                                                                                            ],
                                                                                          ),
                                                                                        ),
                                                                                      ].divide(SizedBox(width: 20.0)),
                                                                                    ),
                                                                                  ],
                                                                                ),
                                                                              ),
                                                                              Align(
                                                                                alignment: AlignmentDirectional(1.0, 1.0),
                                                                                child: Container(
                                                                                  width: MediaQuery.sizeOf(context).width * 0.57,
                                                                                  height: 1.0,
                                                                                  decoration: BoxDecoration(
                                                                                    color: Color(0xFFDCD8D8),
                                                                                    borderRadius: BorderRadius.circular(0.5),
                                                                                  ),
                                                                                ),
                                                                              ),
                                                                              Align(
                                                                                alignment: AlignmentDirectional(1.0, 0.0),
                                                                                child: Padding(
                                                                                  padding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 10.0, 0.0),
                                                                                  child: Column(
                                                                                    mainAxisSize: MainAxisSize.max,
                                                                                    mainAxisAlignment: MainAxisAlignment.center,
                                                                                    children: [
                                                                                      Builder(
                                                                                        builder: (context) {
                                                                                          if (_model.selectedGroups.contains(groupsItem.reference)) {
                                                                                            return InkWell(
                                                                                              splashColor: Colors.transparent,
                                                                                              focusColor: Colors.transparent,
                                                                                              hoverColor: Colors.transparent,
                                                                                              highlightColor: Colors.transparent,
                                                                                              onTap: () async {
                                                                                                logFirebaseEvent('CREATE_BUZZ_PAGE_Icon_15khlocp_ON_TAP');
                                                                                                logFirebaseEvent('Icon_update_page_state');
                                                                                                _model.removeFromSelectedGroups(groupsItem.reference);
                                                                                                safeSetState(() {});
                                                                                              },
                                                                                              child: Icon(
                                                                                                Icons.circle_sharp,
                                                                                                color: FlutterFlowTheme.of(context).primary,
                                                                                                size: 18.0,
                                                                                              ),
                                                                                            );
                                                                                          } else {
                                                                                            return InkWell(
                                                                                              splashColor: Colors.transparent,
                                                                                              focusColor: Colors.transparent,
                                                                                              hoverColor: Colors.transparent,
                                                                                              highlightColor: Colors.transparent,
                                                                                              onTap: () async {
                                                                                                logFirebaseEvent('CREATE_BUZZ_PAGE_Icon_1vjydutj_ON_TAP');
                                                                                                logFirebaseEvent('Icon_update_page_state');
                                                                                                _model.addToSelectedGroups(groupsItem.reference);
                                                                                                safeSetState(() {});
                                                                                              },
                                                                                              child: Icon(
                                                                                                Icons.circle_outlined,
                                                                                                color: FlutterFlowTheme.of(context).primary,
                                                                                                size: 18.0,
                                                                                              ),
                                                                                            );
                                                                                          }
                                                                                        },
                                                                                      ),
                                                                                    ],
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
                                                              if (!(_model
                                                                  .connectionDocs
                                                                  .isNotEmpty))
                                                                Padding(
                                                                  padding:
                                                                      EdgeInsets
                                                                          .all(
                                                                              5.0),
                                                                  child:
                                                                      wrapWithModel(
                                                                    model: _model
                                                                        .noGroupsModel,
                                                                    updateCallback: () =>
                                                                        safeSetState(
                                                                            () {}),
                                                                    child:
                                                                        NoGroupsWidget(),
                                                                  ),
                                                                ),
                                                            ]
                                                                .addToStart(
                                                                    SizedBox(
                                                                        height:
                                                                            8.0))
                                                                .addToEnd(
                                                                    SizedBox(
                                                                        height:
                                                                            8.0)),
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
                                ]
                                    .divide(SizedBox(height: 7.0))
                                    .addToEnd(SizedBox(height: 10.0)),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Align(
                  alignment: AlignmentDirectional(0.0, 1.0),
                  child: Padding(
                    padding:
                        EdgeInsetsDirectional.fromSTEB(30.0, 0.0, 30.0, 20.0),
                    child: FFButtonWidget(
                      onPressed: () async {
                        logFirebaseEvent(
                            'CREATE_BUZZ_SHARE_THE_BUZZ_BTN_ON_TAP');
                        logFirebaseEvent('Button_validate_form');
                        _model.formValidated = true;
                        if (_model.formKey.currentState == null ||
                            !_model.formKey.currentState!.validate()) {
                          _model.formValidated = false;
                        }
                        if (_model.formValidated == true) {
                          if (_model.selectedText != '') {
                            if (_model.selectedText == 'Private') {
                              if (_model.shareToGroupSwitchValue == true) {
                                logFirebaseEvent('Button_update_page_state');
                                _model.selectedUsers = [];
                                safeSetState(() {});
                                for (int loop1Index = 0;
                                    loop1Index < _model.selectedGroups.length;
                                    loop1Index++) {
                                  final currentLoop1Item =
                                      _model.selectedGroups[loop1Index];
                                  // Read each group chat
                                  logFirebaseEvent('Button_Readeachgroupchat');
                                  _model.readHiveChat =
                                      await HiveChatRecord.getDocumentOnce(
                                          currentLoop1Item);
                                  if (!_model.selectedUsers.contains(
                                      _model.readHiveChat?.userAuth)) {
                                    logFirebaseEvent(
                                        'Button_update_page_state');
                                    _model.addToSelectedUsers(
                                        _model.readHiveChat!.userAuth!);
                                    safeSetState(() {});
                                  }
                                  for (int loop2Index = 0;
                                      loop2Index <
                                          _model.readHiveChat!.userOther.length;
                                      loop2Index++) {
                                    final currentLoop2Item = _model
                                        .readHiveChat!.userOther[loop2Index];
                                    logFirebaseEvent('Button_backend_call');
                                    _model.chatOtherUserDoc =
                                        await UsersRecord.getDocumentOnce(
                                            currentLoop2Item);
                                    if (!_model.selectedUsers.contains(
                                        _model.chatOtherUserDoc?.reference)) {
                                      logFirebaseEvent(
                                          'Button_update_page_state');
                                      _model.addToSelectedUsers(
                                          _model.chatOtherUserDoc!.reference);
                                      safeSetState(() {});
                                    }
                                  }
                                }
                              }
                              if (_model.buzzLocation?.map != null) {
                                logFirebaseEvent('Button_backend_call');

                                var feedRecordReference1 =
                                    FeedRecord.collection.doc();
                                await feedRecordReference1.set({
                                  ...createFeedRecordData(
                                    creatorRef: currentUserReference,
                                    creatorName: valueOrDefault<bool>(
                                            currentUserDocument
                                                ?.isBusinessAccount,
                                            false)
                                        ? valueOrDefault(
                                            currentUserDocument?.businessName,
                                            '')
                                        : valueOrDefault(
                                            currentUserDocument?.name, ''),
                                    buzzDesc: _model.descTextController.text,
                                    createdAt: getCurrentTimestamp,
                                    visibility: _model.selectedText,
                                    isRepost: false,
                                    isPrivate: true,
                                    isPublic: false,
                                    dateTime: functions.combineDateAndTime(
                                        _model.datePicked1!,
                                        _model.datePicked2!),
                                    location: _model.buzzLocation?.map,
                                    mapLocationName:
                                        _model.buzzLocation?.mapName,
                                  ),
                                  ...mapToFirestore(
                                    {
                                      'invitedUsers': _model.selectedUsers,
                                      'photos': _model.images,
                                      'groupRefs': _model.selectedGroups,
                                    },
                                  ),
                                });
                                _model.newBuzz1 =
                                    FeedRecord.getDocumentFromData({
                                  ...createFeedRecordData(
                                    creatorRef: currentUserReference,
                                    creatorName: valueOrDefault<bool>(
                                            currentUserDocument
                                                ?.isBusinessAccount,
                                            false)
                                        ? valueOrDefault(
                                            currentUserDocument?.businessName,
                                            '')
                                        : valueOrDefault(
                                            currentUserDocument?.name, ''),
                                    buzzDesc: _model.descTextController.text,
                                    createdAt: getCurrentTimestamp,
                                    visibility: _model.selectedText,
                                    isRepost: false,
                                    isPrivate: true,
                                    isPublic: false,
                                    dateTime: functions.combineDateAndTime(
                                        _model.datePicked1!,
                                        _model.datePicked2!),
                                    location: _model.buzzLocation?.map,
                                    mapLocationName:
                                        _model.buzzLocation?.mapName,
                                  ),
                                  ...mapToFirestore(
                                    {
                                      'invitedUsers': _model.selectedUsers,
                                      'photos': _model.images,
                                      'groupRefs': _model.selectedGroups,
                                    },
                                  ),
                                }, feedRecordReference1);
                                if (widget.isGroupChat == true) {
                                  logFirebaseEvent('Button_backend_call');

                                  await _model.newBuzz1!.reference.update({
                                    ...createFeedRecordData(
                                      createdInGroupChat: true,
                                    ),
                                    ...mapToFirestore(
                                      {
                                        'groupRefs': FieldValue.arrayUnion(
                                            [widget.groupRef]),
                                      },
                                    ),
                                  });
                                  logFirebaseEvent('Button_backend_call');

                                  await widget.groupRef!.update({
                                    ...mapToFirestore(
                                      {
                                        'buzzCount': FieldValue.increment(1),
                                      },
                                    ),
                                  });
                                  logFirebaseEvent('Button_backend_call');
                                  _model.readGroupDoc =
                                      await HiveChatRecord.getDocumentOnce(
                                          widget.groupRef!);
                                  logFirebaseEvent(
                                      'Button_trigger_push_notification');
                                  triggerPushNotification(
                                    notificationTitle:
                                        'New Buzz in ${_model.readGroupDoc?.chatName}!',
                                    notificationText:
                                        '${_model.newBuzz1?.creatorName} created a buzz. Open to view!',
                                    notificationImageUrl: _model
                                            .newBuzz1!.photos.isNotEmpty
                                        ? _model.newBuzz1?.photos.firstOrNull
                                        : '',
                                    notificationSound: 'default',
                                    userRefs: _model.selectedUsers.toList(),
                                    initialPageName: 'groupBuzz',
                                    parameterData: {
                                      'groupRef': widget.groupRef,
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
                                  logFirebaseEvent(
                                      'Button_trigger_push_notification');
                                  triggerPushNotification(
                                    notificationTitle:
                                        'New Private Buzz Alert!',
                                    notificationText:
                                        '${_model.newBuzz1?.creatorName} invited you to a private Buzz. Check it out!',
                                    notificationImageUrl: _model
                                            .newBuzz1!.photos.isNotEmpty
                                        ? _model.newBuzz1?.photos.firstOrNull
                                        : '',
                                    notificationSound: 'default',
                                    userRefs: _model.selectedUsers.toList(),
                                    initialPageName: 'detailBuzz',
                                    parameterData: {
                                      'buzzRef': _model.newBuzz1?.reference,
                                    },
                                  );
                                  logFirebaseEvent('Button_navigate_to');

                                  context.pushNamed(FeedWidget.routeName);
                                }
                              } else {
                                if (_model.buzzLocation?.customLocation !=
                                        null &&
                                    _model.buzzLocation?.customLocation != '') {
                                  logFirebaseEvent('Button_backend_call');

                                  var feedRecordReference2 =
                                      FeedRecord.collection.doc();
                                  await feedRecordReference2.set({
                                    ...createFeedRecordData(
                                      creatorRef: currentUserReference,
                                      creatorName: valueOrDefault<bool>(
                                              currentUserDocument
                                                  ?.isBusinessAccount,
                                              false)
                                          ? valueOrDefault(
                                              currentUserDocument?.businessName,
                                              '')
                                          : valueOrDefault(
                                              currentUserDocument?.name, ''),
                                      buzzDesc: _model.descTextController.text,
                                      createdAt: getCurrentTimestamp,
                                      visibility: _model.selectedText,
                                      isRepost: false,
                                      isPrivate: true,
                                      isPublic: false,
                                      dateTime: functions.combineDateAndTime(
                                          _model.datePicked1!,
                                          _model.datePicked2!),
                                      customLocation:
                                          _model.buzzLocation?.customLocation,
                                    ),
                                    ...mapToFirestore(
                                      {
                                        'invitedUsers': _model.selectedUsers,
                                        'photos': _model.images,
                                        'groupRefs': _model.selectedGroups,
                                      },
                                    ),
                                  });
                                  _model.newBuzz4 =
                                      FeedRecord.getDocumentFromData({
                                    ...createFeedRecordData(
                                      creatorRef: currentUserReference,
                                      creatorName: valueOrDefault<bool>(
                                              currentUserDocument
                                                  ?.isBusinessAccount,
                                              false)
                                          ? valueOrDefault(
                                              currentUserDocument?.businessName,
                                              '')
                                          : valueOrDefault(
                                              currentUserDocument?.name, ''),
                                      buzzDesc: _model.descTextController.text,
                                      createdAt: getCurrentTimestamp,
                                      visibility: _model.selectedText,
                                      isRepost: false,
                                      isPrivate: true,
                                      isPublic: false,
                                      dateTime: functions.combineDateAndTime(
                                          _model.datePicked1!,
                                          _model.datePicked2!),
                                      customLocation:
                                          _model.buzzLocation?.customLocation,
                                    ),
                                    ...mapToFirestore(
                                      {
                                        'invitedUsers': _model.selectedUsers,
                                        'photos': _model.images,
                                        'groupRefs': _model.selectedGroups,
                                      },
                                    ),
                                  }, feedRecordReference2);
                                  if (widget.isGroupChat == true) {
                                    logFirebaseEvent('Button_backend_call');

                                    await _model.newBuzz4!.reference.update({
                                      ...createFeedRecordData(
                                        createdInGroupChat: true,
                                      ),
                                      ...mapToFirestore(
                                        {
                                          'groupRefs': FieldValue.arrayUnion(
                                              [widget.groupRef]),
                                        },
                                      ),
                                    });
                                    logFirebaseEvent('Button_backend_call');

                                    await widget.groupRef!.update({
                                      ...mapToFirestore(
                                        {
                                          'buzzCount': FieldValue.increment(1),
                                        },
                                      ),
                                    });
                                    logFirebaseEvent('Button_backend_call');
                                    _model.readGroupDoc1 =
                                        await HiveChatRecord.getDocumentOnce(
                                            widget.groupRef!);
                                    logFirebaseEvent(
                                        'Button_trigger_push_notification');
                                    triggerPushNotification(
                                      notificationTitle:
                                          'New Buzz in ${_model.readGroupDoc1?.chatName}!',
                                      notificationText:
                                          '${_model.newBuzz4?.creatorName} created a buzz. Open to view!',
                                      notificationImageUrl: _model
                                              .newBuzz4!.photos.isNotEmpty
                                          ? _model.newBuzz4?.photos.firstOrNull
                                          : '',
                                      notificationSound: 'default',
                                      userRefs: _model.selectedUsers.toList(),
                                      initialPageName: 'groupBuzz',
                                      parameterData: {
                                        'groupRef': widget.groupRef,
                                      },
                                    );
                                    logFirebaseEvent('Button_navigate_to');

                                    context.pushNamed(
                                      HiveMessengerWidget.routeName,
                                      queryParameters: {
                                        'hiveRef': serializeParam(
                                          _model.readGroupDoc1,
                                          ParamType.Document,
                                        ),
                                      }.withoutNulls,
                                      extra: <String, dynamic>{
                                        'hiveRef': _model.readGroupDoc1,
                                      },
                                    );
                                  } else {
                                    logFirebaseEvent(
                                        'Button_trigger_push_notification');
                                    triggerPushNotification(
                                      notificationTitle:
                                          'New Private Buzz Alert!',
                                      notificationText:
                                          '${_model.newBuzz4?.creatorName} invited you to a private Buzz. Check it out!',
                                      notificationImageUrl: _model
                                              .newBuzz4!.photos.isNotEmpty
                                          ? _model.newBuzz4?.photos.firstOrNull
                                          : '',
                                      notificationSound: 'default',
                                      userRefs: _model.selectedUsers.toList(),
                                      initialPageName: 'detailBuzz',
                                      parameterData: {
                                        'buzzRef': _model.newBuzz4?.reference,
                                      },
                                    );
                                    logFirebaseEvent('Button_navigate_to');

                                    context.pushNamed(FeedWidget.routeName);
                                  }
                                }
                              }
                            } else if (_model.selectedText == 'Connections') {
                              if (_model.buzzLocation?.map != null) {
                                logFirebaseEvent('Button_backend_call');

                                var feedRecordReference3 =
                                    FeedRecord.collection.doc();
                                await feedRecordReference3.set({
                                  ...createFeedRecordData(
                                    creatorRef: currentUserReference,
                                    creatorName: valueOrDefault<bool>(
                                            currentUserDocument
                                                ?.isBusinessAccount,
                                            false)
                                        ? valueOrDefault(
                                            currentUserDocument?.businessName,
                                            '')
                                        : valueOrDefault(
                                            currentUserDocument?.name, ''),
                                    buzzDesc: _model.descTextController.text,
                                    createdAt: getCurrentTimestamp,
                                    visibility: _model.selectedText,
                                    isRepost: false,
                                    isPrivate: false,
                                    isPublic: false,
                                    dateTime: functions.combineDateAndTime(
                                        _model.datePicked1!,
                                        _model.datePicked2!),
                                    location: _model.buzzLocation?.map,
                                    mapLocationName:
                                        _model.buzzLocation?.mapName,
                                  ),
                                  ...mapToFirestore(
                                    {
                                      'invitedUsers': _model.connectionDocs
                                          .map((e) => e.reference)
                                          .toList(),
                                      'photos': _model.images,
                                    },
                                  ),
                                });
                                _model.newBuzz2 =
                                    FeedRecord.getDocumentFromData({
                                  ...createFeedRecordData(
                                    creatorRef: currentUserReference,
                                    creatorName: valueOrDefault<bool>(
                                            currentUserDocument
                                                ?.isBusinessAccount,
                                            false)
                                        ? valueOrDefault(
                                            currentUserDocument?.businessName,
                                            '')
                                        : valueOrDefault(
                                            currentUserDocument?.name, ''),
                                    buzzDesc: _model.descTextController.text,
                                    createdAt: getCurrentTimestamp,
                                    visibility: _model.selectedText,
                                    isRepost: false,
                                    isPrivate: false,
                                    isPublic: false,
                                    dateTime: functions.combineDateAndTime(
                                        _model.datePicked1!,
                                        _model.datePicked2!),
                                    location: _model.buzzLocation?.map,
                                    mapLocationName:
                                        _model.buzzLocation?.mapName,
                                  ),
                                  ...mapToFirestore(
                                    {
                                      'invitedUsers': _model.connectionDocs
                                          .map((e) => e.reference)
                                          .toList(),
                                      'photos': _model.images,
                                    },
                                  ),
                                }, feedRecordReference3);
                                logFirebaseEvent(
                                    'Button_trigger_push_notification');
                                triggerPushNotification(
                                  notificationTitle: 'New Buzz Alert!',
                                  notificationText:
                                      '${_model.newBuzz2?.creatorName} just shared a Buzz. Check it out!',
                                  notificationImageUrl:
                                      _model.newBuzz2!.photos.isNotEmpty
                                          ? _model.newBuzz2?.photos.firstOrNull
                                          : '',
                                  notificationSound: 'default',
                                  userRefs: _model.connectionDocs
                                      .map((e) => e.reference)
                                      .toList(),
                                  initialPageName: 'detailBuzz',
                                  parameterData: {
                                    'buzzRef': _model.newBuzz2?.reference,
                                  },
                                );
                                logFirebaseEvent('Button_navigate_to');

                                context.pushNamed(FeedWidget.routeName);
                              } else {
                                if (_model.buzzLocation?.customLocation !=
                                        null &&
                                    _model.buzzLocation?.customLocation != '') {
                                  logFirebaseEvent('Button_backend_call');

                                  var feedRecordReference4 =
                                      FeedRecord.collection.doc();
                                  await feedRecordReference4.set({
                                    ...createFeedRecordData(
                                      creatorRef: currentUserReference,
                                      creatorName: valueOrDefault<bool>(
                                              currentUserDocument
                                                  ?.isBusinessAccount,
                                              false)
                                          ? valueOrDefault(
                                              currentUserDocument?.businessName,
                                              '')
                                          : valueOrDefault(
                                              currentUserDocument?.name, ''),
                                      buzzDesc: _model.descTextController.text,
                                      createdAt: getCurrentTimestamp,
                                      visibility: _model.selectedText,
                                      isRepost: false,
                                      isPrivate: false,
                                      isPublic: false,
                                      dateTime: functions.combineDateAndTime(
                                          _model.datePicked1!,
                                          _model.datePicked2!),
                                      customLocation:
                                          _model.buzzLocation?.customLocation,
                                    ),
                                    ...mapToFirestore(
                                      {
                                        'invitedUsers': _model.connectionDocs
                                            .map((e) => e.reference)
                                            .toList(),
                                        'photos': _model.images,
                                      },
                                    ),
                                  });
                                  _model.newBuzz5 =
                                      FeedRecord.getDocumentFromData({
                                    ...createFeedRecordData(
                                      creatorRef: currentUserReference,
                                      creatorName: valueOrDefault<bool>(
                                              currentUserDocument
                                                  ?.isBusinessAccount,
                                              false)
                                          ? valueOrDefault(
                                              currentUserDocument?.businessName,
                                              '')
                                          : valueOrDefault(
                                              currentUserDocument?.name, ''),
                                      buzzDesc: _model.descTextController.text,
                                      createdAt: getCurrentTimestamp,
                                      visibility: _model.selectedText,
                                      isRepost: false,
                                      isPrivate: false,
                                      isPublic: false,
                                      dateTime: functions.combineDateAndTime(
                                          _model.datePicked1!,
                                          _model.datePicked2!),
                                      customLocation:
                                          _model.buzzLocation?.customLocation,
                                    ),
                                    ...mapToFirestore(
                                      {
                                        'invitedUsers': _model.connectionDocs
                                            .map((e) => e.reference)
                                            .toList(),
                                        'photos': _model.images,
                                      },
                                    ),
                                  }, feedRecordReference4);
                                  logFirebaseEvent(
                                      'Button_trigger_push_notification');
                                  triggerPushNotification(
                                    notificationTitle: 'New Buzz Alert!',
                                    notificationText:
                                        '${_model.newBuzz5?.creatorName} just shared a Buzz. Check it out!',
                                    notificationImageUrl: _model
                                            .newBuzz5!.photos.isNotEmpty
                                        ? _model.newBuzz5?.photos.firstOrNull
                                        : '',
                                    notificationSound: 'default',
                                    userRefs: _model.connectionDocs
                                        .map((e) => e.reference)
                                        .toList(),
                                    initialPageName: 'detailBuzz',
                                    parameterData: {
                                      'buzzRef': _model.newBuzz5?.reference,
                                    },
                                  );
                                  logFirebaseEvent('Button_navigate_to');

                                  context.pushNamed(FeedWidget.routeName);
                                }
                              }
                            } else if (_model.selectedText == 'Everyone') {
                              logFirebaseEvent('Button_firestore_query');
                              _model.allUsers = await queryUsersRecordOnce();
                              if (_model.buzzLocation?.map != null) {
                                logFirebaseEvent('Button_backend_call');

                                var feedRecordReference5 =
                                    FeedRecord.collection.doc();
                                await feedRecordReference5.set({
                                  ...createFeedRecordData(
                                    creatorRef: currentUserReference,
                                    creatorName: valueOrDefault<bool>(
                                            currentUserDocument
                                                ?.isBusinessAccount,
                                            false)
                                        ? valueOrDefault(
                                            currentUserDocument?.businessName,
                                            '')
                                        : valueOrDefault(
                                            currentUserDocument?.name, ''),
                                    buzzDesc: _model.descTextController.text,
                                    createdAt: getCurrentTimestamp,
                                    visibility: _model.selectedText,
                                    isRepost: false,
                                    isPrivate: false,
                                    isPublic: true,
                                    dateTime: functions.combineDateAndTime(
                                        _model.datePicked1!,
                                        _model.datePicked2!),
                                    location: _model.buzzLocation?.map,
                                    mapLocationName:
                                        _model.buzzLocation?.mapName,
                                  ),
                                  ...mapToFirestore(
                                    {
                                      'invitedUsers': _model.allUsers
                                          ?.map((e) => e.reference)
                                          .toList(),
                                      'photos': _model.images,
                                    },
                                  ),
                                });
                                _model.newBuzz3 =
                                    FeedRecord.getDocumentFromData({
                                  ...createFeedRecordData(
                                    creatorRef: currentUserReference,
                                    creatorName: valueOrDefault<bool>(
                                            currentUserDocument
                                                ?.isBusinessAccount,
                                            false)
                                        ? valueOrDefault(
                                            currentUserDocument?.businessName,
                                            '')
                                        : valueOrDefault(
                                            currentUserDocument?.name, ''),
                                    buzzDesc: _model.descTextController.text,
                                    createdAt: getCurrentTimestamp,
                                    visibility: _model.selectedText,
                                    isRepost: false,
                                    isPrivate: false,
                                    isPublic: true,
                                    dateTime: functions.combineDateAndTime(
                                        _model.datePicked1!,
                                        _model.datePicked2!),
                                    location: _model.buzzLocation?.map,
                                    mapLocationName:
                                        _model.buzzLocation?.mapName,
                                  ),
                                  ...mapToFirestore(
                                    {
                                      'invitedUsers': _model.allUsers
                                          ?.map((e) => e.reference)
                                          .toList(),
                                      'photos': _model.images,
                                    },
                                  ),
                                }, feedRecordReference5);
                                logFirebaseEvent(
                                    'Button_trigger_push_notification');
                                triggerPushNotification(
                                  notificationTitle: 'New Buzz Alert!',
                                  notificationText:
                                      '${_model.newBuzz3?.creatorName} just shared a Buzz. Check it out!',
                                  notificationImageUrl:
                                      _model.newBuzz3!.photos.isNotEmpty
                                          ? _model.newBuzz3?.photos.firstOrNull
                                          : '',
                                  notificationSound: 'default',
                                  userRefs: _model.allUsers!
                                      .map((e) => e.reference)
                                      .toList(),
                                  initialPageName: 'detailBuzz',
                                  parameterData: {
                                    'buzzRef': _model.newBuzz3?.reference,
                                  },
                                );
                                logFirebaseEvent('Button_navigate_to');

                                context.pushNamed(FeedWidget.routeName);
                              } else {
                                if (_model.buzzLocation?.customLocation !=
                                        null &&
                                    _model.buzzLocation?.customLocation != '') {
                                  logFirebaseEvent('Button_backend_call');

                                  var feedRecordReference6 =
                                      FeedRecord.collection.doc();
                                  await feedRecordReference6.set({
                                    ...createFeedRecordData(
                                      creatorRef: currentUserReference,
                                      creatorName: valueOrDefault<bool>(
                                              currentUserDocument
                                                  ?.isBusinessAccount,
                                              false)
                                          ? valueOrDefault(
                                              currentUserDocument?.businessName,
                                              '')
                                          : valueOrDefault(
                                              currentUserDocument?.name, ''),
                                      buzzDesc: _model.descTextController.text,
                                      createdAt: getCurrentTimestamp,
                                      visibility: _model.selectedText,
                                      isRepost: false,
                                      isPrivate: false,
                                      isPublic: true,
                                      dateTime: functions.combineDateAndTime(
                                          _model.datePicked1!,
                                          _model.datePicked2!),
                                      customLocation:
                                          _model.buzzLocation?.customLocation,
                                    ),
                                    ...mapToFirestore(
                                      {
                                        'invitedUsers': _model.allUsers
                                            ?.map((e) => e.reference)
                                            .toList(),
                                        'photos': _model.images,
                                      },
                                    ),
                                  });
                                  _model.newBuzz6 =
                                      FeedRecord.getDocumentFromData({
                                    ...createFeedRecordData(
                                      creatorRef: currentUserReference,
                                      creatorName: valueOrDefault<bool>(
                                              currentUserDocument
                                                  ?.isBusinessAccount,
                                              false)
                                          ? valueOrDefault(
                                              currentUserDocument?.businessName,
                                              '')
                                          : valueOrDefault(
                                              currentUserDocument?.name, ''),
                                      buzzDesc: _model.descTextController.text,
                                      createdAt: getCurrentTimestamp,
                                      visibility: _model.selectedText,
                                      isRepost: false,
                                      isPrivate: false,
                                      isPublic: true,
                                      dateTime: functions.combineDateAndTime(
                                          _model.datePicked1!,
                                          _model.datePicked2!),
                                      customLocation:
                                          _model.buzzLocation?.customLocation,
                                    ),
                                    ...mapToFirestore(
                                      {
                                        'invitedUsers': _model.allUsers
                                            ?.map((e) => e.reference)
                                            .toList(),
                                        'photos': _model.images,
                                      },
                                    ),
                                  }, feedRecordReference6);
                                  logFirebaseEvent(
                                      'Button_trigger_push_notification');
                                  triggerPushNotification(
                                    notificationTitle: 'New Buzz Alert!',
                                    notificationText:
                                        '${_model.newBuzz6?.creatorName} just shared a Buzz. Check it out!',
                                    notificationImageUrl: _model
                                            .newBuzz6!.photos.isNotEmpty
                                        ? _model.newBuzz6?.photos.firstOrNull
                                        : '',
                                    notificationSound: 'default',
                                    userRefs: _model.allUsers!
                                        .map((e) => e.reference)
                                        .toList(),
                                    initialPageName: 'detailBuzz',
                                    parameterData: {
                                      'buzzRef': _model.newBuzz6?.reference,
                                    },
                                  );
                                  logFirebaseEvent('Button_navigate_to');

                                  context.pushNamed(FeedWidget.routeName);
                                }
                              }
                            } else {
                              logFirebaseEvent('Button_bottom_sheet');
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
                                      child: NoSelectionMsgWidget(),
                                    ),
                                  );
                                },
                              ).then((value) => safeSetState(() {}));
                            }
                          } else {
                            logFirebaseEvent('Button_bottom_sheet');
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
                                    child: NoSelectionMsgWidget(),
                                  ),
                                );
                              },
                            ).then((value) => safeSetState(() {}));
                          }
                        } else {
                          logFirebaseEvent('Button_bottom_sheet');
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
                                  child: RequiredMsgWidget(),
                                ),
                              );
                            },
                          ).then((value) => safeSetState(() {}));
                        }

                        safeSetState(() {});
                      },
                      text: 'Share the buzz',
                      options: FFButtonOptions(
                        width: double.infinity,
                        height: 50.0,
                        padding:
                            EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
                        iconPadding:
                            EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
                        color: FlutterFlowTheme.of(context).primary,
                        textStyle:
                            FlutterFlowTheme.of(context).titleSmall.override(
                                  font: GoogleFonts.poppins(
                                    fontWeight: FontWeight.bold,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .titleSmall
                                        .fontStyle,
                                  ),
                                  color: Colors.white,
                                  fontSize: 12.0,
                                  letterSpacing: 0.0,
                                  fontWeight: FontWeight.bold,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .titleSmall
                                      .fontStyle,
                                ),
                        borderSide: BorderSide(
                          color: Colors.transparent,
                          width: 1.0,
                        ),
                        borderRadius: BorderRadius.circular(10.0),
                      ),
                      showLoadingIndicator: false,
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
