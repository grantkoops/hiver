import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/backend/schema/enums/enums.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/index.dart';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'h_audience_and_atomosphere_model.dart';
export 'h_audience_and_atomosphere_model.dart';

class HAudienceAndAtomosphereWidget extends StatefulWidget {
  const HAudienceAndAtomosphereWidget({super.key});

  static String routeName = 'h_audienceAndAtomosphere';
  static String routePath = '/hAudienceAndAtomosphere';

  @override
  State<HAudienceAndAtomosphereWidget> createState() =>
      _HAudienceAndAtomosphereWidgetState();
}

class _HAudienceAndAtomosphereWidgetState
    extends State<HAudienceAndAtomosphereWidget> {
  late HAudienceAndAtomosphereModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => HAudienceAndAtomosphereModel());

    logFirebaseEvent('screen_view',
        parameters: {'screen_name': 'h_audienceAndAtomosphere'});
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
            width: double.infinity,
            decoration: BoxDecoration(),
            child: Stack(
              children: [
                Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(26.0, 0.0, 26.0, 0.0),
                  child: SingleChildScrollView(
                    child: Column(
                      mainAxisSize: MainAxisSize.max,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Which of these best describes your business?',
                          style: FlutterFlowTheme.of(context)
                              .headlineSmall
                              .override(
                                font: GoogleFonts.arimo(
                                  fontWeight: FlutterFlowTheme.of(context)
                                      .headlineSmall
                                      .fontWeight,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .headlineSmall
                                      .fontStyle,
                                ),
                                color: FlutterFlowTheme.of(context).primary,
                                letterSpacing: 0.0,
                                fontWeight: FlutterFlowTheme.of(context)
                                    .headlineSmall
                                    .fontWeight,
                                fontStyle: FlutterFlowTheme.of(context)
                                    .headlineSmall
                                    .fontStyle,
                              ),
                        ),
                        Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(
                              0.0, 0.0, 0.0, 20.0),
                          child: Text(
                            'Select all options that apply in each category.',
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
                                  color: Color(0xFF989898),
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
                        Text(
                          'Atmosphere',
                          style:
                              FlutterFlowTheme.of(context).bodyMedium.override(
                                    font: GoogleFonts.inter(
                                      fontWeight: FontWeight.w600,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontStyle,
                                    ),
                                    letterSpacing: 0.0,
                                    fontWeight: FontWeight.w600,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontStyle,
                                  ),
                        ),
                        Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(
                              0.0, 10.0, 0.0, 0.0),
                          child: Builder(
                            builder: (context) {
                              final atmosphere = Atmosphere.values.toList();

                              return Wrap(
                                spacing: 10.0,
                                runSpacing: 10.0,
                                alignment: WrapAlignment.start,
                                crossAxisAlignment: WrapCrossAlignment.start,
                                direction: Axis.horizontal,
                                runAlignment: WrapAlignment.start,
                                verticalDirection: VerticalDirection.down,
                                clipBehavior: Clip.none,
                                children: List.generate(atmosphere.length,
                                    (atmosphereIndex) {
                                  final atmosphereItem =
                                      atmosphere[atmosphereIndex];
                                  return InkWell(
                                    splashColor: Colors.transparent,
                                    focusColor: Colors.transparent,
                                    hoverColor: Colors.transparent,
                                    highlightColor: Colors.transparent,
                                    onTap: () async {
                                      logFirebaseEvent(
                                          'H_AUDIENCE_AND_ATOMOSPHERE_Container_tay');
                                      if (_model.selectedAtmosphereTypes
                                          .contains(atmosphereItem.name)) {
                                        logFirebaseEvent(
                                            'Container_update_page_state');
                                        _model
                                            .removeFromSelectedAtmosphereTypes(
                                                atmosphereItem.name);
                                        safeSetState(() {});
                                      } else {
                                        logFirebaseEvent(
                                            'Container_update_page_state');
                                        _model.addToSelectedAtmosphereTypes(
                                            atmosphereItem.name);
                                        safeSetState(() {});
                                      }
                                    },
                                    child: Container(
                                      decoration: BoxDecoration(
                                        color: FlutterFlowTheme.of(context)
                                            .secondaryBackground,
                                        borderRadius:
                                            BorderRadius.circular(20.0),
                                        border: Border.all(
                                          color: _model.selectedAtmosphereTypes
                                                  .contains(atmosphereItem.name)
                                              ? FlutterFlowTheme.of(context)
                                                  .primary
                                              : Color(0xFF989898),
                                          width: 2.0,
                                        ),
                                      ),
                                      child: Padding(
                                        padding: EdgeInsetsDirectional.fromSTEB(
                                            20.0, 10.0, 20.0, 10.0),
                                        child: Text(
                                          atmosphereItem.name,
                                          style: FlutterFlowTheme.of(context)
                                              .bodyMedium
                                              .override(
                                                font: GoogleFonts.inter(
                                                  fontWeight: FontWeight.w600,
                                                  fontStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodyMedium
                                                          .fontStyle,
                                                ),
                                                color: _model
                                                        .selectedAtmosphereTypes
                                                        .contains(
                                                            atmosphereItem.name)
                                                    ? Colors.black
                                                    : Color(0xFF989898),
                                                letterSpacing: 0.0,
                                                fontWeight: FontWeight.w600,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyMedium
                                                        .fontStyle,
                                              ),
                                        ),
                                      ),
                                    ),
                                  );
                                }),
                              );
                            },
                          ),
                        ),
                        Text(
                          'Audience',
                          style:
                              FlutterFlowTheme.of(context).bodyMedium.override(
                                    font: GoogleFonts.inter(
                                      fontWeight: FontWeight.w600,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontStyle,
                                    ),
                                    letterSpacing: 0.0,
                                    fontWeight: FontWeight.w600,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontStyle,
                                  ),
                        ),
                        Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(
                              0.0, 10.0, 0.0, 0.0),
                          child: Builder(
                            builder: (context) {
                              final audienceType =
                                  _model.audienceTypes.toList();

                              return Wrap(
                                spacing: 10.0,
                                runSpacing: 10.0,
                                alignment: WrapAlignment.start,
                                crossAxisAlignment: WrapCrossAlignment.start,
                                direction: Axis.horizontal,
                                runAlignment: WrapAlignment.start,
                                verticalDirection: VerticalDirection.down,
                                clipBehavior: Clip.none,
                                children: List.generate(audienceType.length,
                                    (audienceTypeIndex) {
                                  final audienceTypeItem =
                                      audienceType[audienceTypeIndex];
                                  return InkWell(
                                    splashColor: Colors.transparent,
                                    focusColor: Colors.transparent,
                                    hoverColor: Colors.transparent,
                                    highlightColor: Colors.transparent,
                                    onTap: () async {
                                      logFirebaseEvent(
                                          'H_AUDIENCE_AND_ATOMOSPHERE_Container_t9y');
                                      if (_model.selectedAudienceTypes
                                          .contains(audienceTypeItem)) {
                                        logFirebaseEvent(
                                            'Container_update_page_state');
                                        _model.removeFromSelectedAudienceTypes(
                                            audienceTypeItem);
                                        safeSetState(() {});
                                      } else {
                                        logFirebaseEvent(
                                            'Container_update_page_state');
                                        _model.addToSelectedAudienceTypes(
                                            audienceTypeItem);
                                        safeSetState(() {});
                                      }
                                    },
                                    child: Container(
                                      decoration: BoxDecoration(
                                        color: FlutterFlowTheme.of(context)
                                            .secondaryBackground,
                                        borderRadius:
                                            BorderRadius.circular(20.0),
                                        border: Border.all(
                                          color: _model.selectedAudienceTypes
                                                  .contains(audienceTypeItem)
                                              ? FlutterFlowTheme.of(context)
                                                  .primary
                                              : Color(0xFF989898),
                                          width: 2.0,
                                        ),
                                      ),
                                      child: Padding(
                                        padding: EdgeInsetsDirectional.fromSTEB(
                                            20.0, 10.0, 20.0, 10.0),
                                        child: Text(
                                          audienceTypeItem,
                                          style: FlutterFlowTheme.of(context)
                                              .bodyMedium
                                              .override(
                                                font: GoogleFonts.inter(
                                                  fontWeight: FontWeight.w600,
                                                  fontStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodyMedium
                                                          .fontStyle,
                                                ),
                                                color: _model
                                                        .selectedAudienceTypes
                                                        .contains(
                                                            audienceTypeItem)
                                                    ? FlutterFlowTheme.of(
                                                            context)
                                                        .primaryText
                                                    : Color(0xFF989898),
                                                letterSpacing: 0.0,
                                                fontWeight: FontWeight.w600,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyMedium
                                                        .fontStyle,
                                              ),
                                        ),
                                      ),
                                    ),
                                  );
                                }),
                              );
                            },
                          ),
                        ),
                      ]
                          .divide(SizedBox(height: 5.0))
                          .addToStart(SizedBox(height: 100.0))
                          .addToEnd(SizedBox(height: 100.0)),
                    ),
                  ),
                ),
                Align(
                  alignment: AlignmentDirectional(0.0, 1.0),
                  child: Container(
                    decoration: BoxDecoration(
                      color: FlutterFlowTheme.of(context).primaryBackground,
                    ),
                    child: Padding(
                      padding:
                          EdgeInsetsDirectional.fromSTEB(26.0, 20.0, 26.0, 0.0),
                      child: Row(
                        mainAxisSize: MainAxisSize.max,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          InkWell(
                            splashColor: Colors.transparent,
                            focusColor: Colors.transparent,
                            hoverColor: Colors.transparent,
                            highlightColor: Colors.transparent,
                            onTap: () async {
                              logFirebaseEvent(
                                  'H_AUDIENCE_AND_ATOMOSPHERE_Text_wk78ygzy');
                              logFirebaseEvent('Text_navigate_back');
                              context.safePop();
                            },
                            child: Text(
                              'Back',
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
                          ),
                          FFButtonWidget(
                            onPressed: () async {
                              logFirebaseEvent(
                                  'H_AUDIENCE_AND_ATOMOSPHERE_NEXT_BTN_ON_T');
                              logFirebaseEvent('Button_update_app_state');
                              FFAppState()
                                  .updateBusinessCreateAccountInfoStruct(
                                (e) => e
                                  ..businessAtmosphere =
                                      _model.selectedAtmosphereTypes.toList()
                                  ..businessAudience =
                                      _model.selectedAudienceTypes.toList(),
                              );
                              safeSetState(() {});
                              if (loggedIn) {
                                if (FFDevEnvironmentValues()
                                    .isDevelopmentEnvironment) {
                                  logFirebaseEvent('Button_backend_call');

                                  await FFAppState()
                                      .developmentUsernamesDocumentRef!
                                      .update({
                                    ...mapToFirestore(
                                      {
                                        'usernames_taken':
                                            FieldValue.arrayUnion([
                                          FFAppState()
                                              .businessCreateAccountInfo
                                              .businessUsername
                                        ]),
                                      },
                                    ),
                                  });
                                } else {
                                  logFirebaseEvent('Button_backend_call');

                                  await FFAppState()
                                      .productionUsernamesDocumentRef!
                                      .update({
                                    ...mapToFirestore(
                                      {
                                        'usernames_taken':
                                            FieldValue.arrayUnion([
                                          FFAppState()
                                              .businessCreateAccountInfo
                                              .businessUsername
                                        ]),
                                      },
                                    ),
                                  });
                                }

                                logFirebaseEvent('Button_backend_call');

                                await currentUserReference!.update({
                                  ...createUsersRecordData(
                                    uid: currentUserUid,
                                    businessName: FFAppState()
                                        .businessCreateAccountInfo
                                        .businessName,
                                    phoneNumber: FFAppState()
                                        .businessCreateAccountInfo
                                        .businessPhone,
                                    businessCoordinates: FFAppState()
                                        .businessCreateAccountInfo
                                        .businessCoordinates,
                                    businessAddress: FFAppState()
                                        .businessCreateAccountInfo
                                        .businessAddress,
                                    businessDescription: FFAppState()
                                        .businessCreateAccountInfo
                                        .businessDescription,
                                    businessLink: FFAppState()
                                        .businessCreateAccountInfo
                                        .businessURL,
                                    businessHeaderPhoto: FFAppState()
                                        .businessCreateAccountInfo
                                        .businessHeaderPhoto,
                                    displayName: FFAppState()
                                        .businessCreateAccountInfo
                                        .businessUsername,
                                    displayBusinessContactInfo: FFAppState()
                                        .businessCreateAccountInfo
                                        .displayBusinessContactInfo,
                                    isOnboardingComplete: true,
                                  ),
                                  ...mapToFirestore(
                                    {
                                      'business_atmosphere_types': FFAppState()
                                          .businessCreateAccountInfo
                                          .businessAtmosphere,
                                      'business_hours':
                                          getBusinessHoursListFirestoreData(
                                        FFAppState()
                                            .businessCreateAccountInfo
                                            .businessHours,
                                      ),
                                      'business_audience_types': FFAppState()
                                          .businessCreateAccountInfo
                                          .businessAudience,
                                      'business_photos': FFAppState()
                                          .businessCreateAccountInfo
                                          .businessPhotos,
                                      'business_ammenities': FFAppState()
                                          .businessCreateAccountInfo
                                          .businessAmenities,
                                    },
                                  ),
                                });
                                logFirebaseEvent('Button_navigate_to');

                                context.pushNamed(
                                    IWelcomeBusinessWidget.routeName);
                              } else {
                                logFirebaseEvent('Button_navigate_to');

                                context.pushNamed(
                                  SignupWidget.routeName,
                                  queryParameters: {
                                    'isBusiness': serializeParam(
                                      true,
                                      ParamType.bool,
                                    ),
                                  }.withoutNulls,
                                );
                              }
                            },
                            text: 'Next',
                            options: FFButtonOptions(
                              width: 86.0,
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
                        ],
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
