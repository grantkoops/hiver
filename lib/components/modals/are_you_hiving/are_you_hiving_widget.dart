import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/backend/push_notifications/push_notifications_util.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'package:collection/collection.dart';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'are_you_hiving_model.dart';
export 'are_you_hiving_model.dart';

class AreYouHivingWidget extends StatefulWidget {
  const AreYouHivingWidget({
    super.key,
    required this.hiveRef,
    required this.rsvps,
    required this.numAttendees,
  });

  final HivesRecord? hiveRef;
  final List<DocumentReference>? rsvps;
  final int? numAttendees;

  @override
  State<AreYouHivingWidget> createState() => _AreYouHivingWidgetState();
}

class _AreYouHivingWidgetState extends State<AreYouHivingWidget> {
  late AreYouHivingModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => AreYouHivingModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: AlignmentDirectional(0.0, 0.0),
      child: Container(
        constraints: BoxConstraints(
          minHeight: 150.0,
          maxWidth: 350.0,
        ),
        decoration: BoxDecoration(
          color: FlutterFlowTheme.of(context).primaryBackground,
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
          borderRadius: BorderRadius.circular(12.0),
          border: Border.all(
            color: FlutterFlowTheme.of(context).primary,
          ),
        ),
        child: Padding(
          padding: EdgeInsetsDirectional.fromSTEB(20.0, 0.0, 20.0, 0.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                'Are You Hiving?',
                style: FlutterFlowTheme.of(context).displaySmall.override(
                      font: GoogleFonts.arimo(
                        fontWeight: FlutterFlowTheme.of(context)
                            .displaySmall
                            .fontWeight,
                        fontStyle:
                            FlutterFlowTheme.of(context).displaySmall.fontStyle,
                      ),
                      color: FlutterFlowTheme.of(context).primary,
                      fontSize: 18.0,
                      letterSpacing: 0.0,
                      fontWeight:
                          FlutterFlowTheme.of(context).displaySmall.fontWeight,
                      fontStyle:
                          FlutterFlowTheme.of(context).displaySmall.fontStyle,
                    ),
              ),
              Row(
                mainAxisSize: MainAxisSize.max,
                children: [
                  Expanded(
                    child: FFButtonWidget(
                      onPressed: () async {
                        logFirebaseEvent('ARE_YOU_HIVING_COMP_NO_BTN_ON_TAP');
                        logFirebaseEvent('Button_bottom_sheet');
                        Navigator.pop(context);
                      },
                      text: 'No',
                      options: FFButtonOptions(
                        height: 42.0,
                        padding:
                            EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
                        iconPadding:
                            EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
                        color: FlutterFlowTheme.of(context).secondaryBackground,
                        textStyle:
                            FlutterFlowTheme.of(context).displaySmall.override(
                                  font: GoogleFonts.arimo(
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .displaySmall
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .displaySmall
                                        .fontStyle,
                                  ),
                                  color: FlutterFlowTheme.of(context).primary,
                                  fontSize: 16.0,
                                  letterSpacing: 0.0,
                                  fontWeight: FlutterFlowTheme.of(context)
                                      .displaySmall
                                      .fontWeight,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .displaySmall
                                      .fontStyle,
                                ),
                        elevation: 2.0,
                        borderSide: BorderSide(
                          color: FlutterFlowTheme.of(context).primary,
                          width: 1.0,
                        ),
                        borderRadius: BorderRadius.circular(25.0),
                      ),
                    ),
                  ),
                  Expanded(
                    child: FFButtonWidget(
                      onPressed: () async {
                        logFirebaseEvent('ARE_YOU_HIVING_COMP_JOIN_BTN_ON_TAP');
                        logFirebaseEvent('Button_backend_call');

                        await widget.hiveRef!.reference.update({
                          ...createHivesRecordData(
                            hiveSize: () {
                              if (widget.numAttendees! < 20) {
                                return 'small';
                              } else if ((widget.numAttendees! >= 20) &&
                                  (widget.numAttendees! <= 50)) {
                                return 'medium';
                              } else if ((widget.numAttendees! >= 51) &&
                                  (widget.numAttendees! <= 74)) {
                                return 'large';
                              } else {
                                return 'massive';
                              }
                            }(),
                          ),
                          ...mapToFirestore(
                            {
                              'usersThatRSVP':
                                  FieldValue.arrayUnion([currentUserReference]),
                              'numberAttendees': FieldValue.increment(1),
                            },
                          ),
                        });
                        logFirebaseEvent('Button_firestore_query');
                        _model.associatedChat1 = await queryHiveChatRecordOnce(
                          queryBuilder: (hiveChatRecord) =>
                              hiveChatRecord.where(
                            'associatedHive',
                            isEqualTo: widget.hiveRef?.reference,
                          ),
                          singleRecord: true,
                        ).then((s) => s.firstOrNull);
                        if (_model.associatedChat1?.reference != null) {
                          logFirebaseEvent('Button_backend_call');

                          await _model.associatedChat1!.reference.update({
                            ...mapToFirestore(
                              {
                                'userOther': FieldValue.arrayUnion(
                                    [currentUserReference]),
                              },
                            ),
                          });
                        }
                        logFirebaseEvent('Button_backend_call');

                        await currentUserReference!.update({
                          ...mapToFirestore(
                            {
                              'hivesGoingTo': FieldValue.arrayUnion(
                                  [widget.hiveRef?.reference]),
                            },
                          ),
                        });
                        logFirebaseEvent('Button_backend_call');
                        _model.hiveDoc = await HivesRecord.getDocumentOnce(
                            widget.hiveRef!.reference);
                        logFirebaseEvent('Button_trigger_push_notification');
                        triggerPushNotification(
                          notificationTitle: 'Attendee Joined',
                          notificationText:
                              '${valueOrDefault(currentUserDocument?.name, '')} just joined your hive!',
                          notificationImageUrl:
                              _model.hiveDoc?.postPhotos.firstOrNull,
                          notificationSound: 'default',
                          userRefs: [_model.hiveDoc!.postUser!],
                          initialPageName: 'detailHive',
                          parameterData: {
                            'hiveRef': _model.hiveDoc?.reference,
                          },
                        );
                        logFirebaseEvent('Button_bottom_sheet');
                        Navigator.pop(context);

                        safeSetState(() {});
                      },
                      text: 'Join',
                      options: FFButtonOptions(
                        height: 42.0,
                        padding:
                            EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
                        iconPadding:
                            EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
                        color: Color(0xFFFBAE17),
                        textStyle:
                            FlutterFlowTheme.of(context).displaySmall.override(
                                  font: GoogleFonts.arimo(
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .displaySmall
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .displaySmall
                                        .fontStyle,
                                  ),
                                  color: FlutterFlowTheme.of(context)
                                      .primaryBackground,
                                  fontSize: 16.0,
                                  letterSpacing: 0.0,
                                  fontWeight: FlutterFlowTheme.of(context)
                                      .displaySmall
                                      .fontWeight,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .displaySmall
                                      .fontStyle,
                                ),
                        elevation: 2.0,
                        borderSide: BorderSide(
                          color: Colors.transparent,
                          width: 1.0,
                        ),
                        borderRadius: BorderRadius.circular(25.0),
                      ),
                    ),
                  ),
                ].divide(SizedBox(width: 20.0)),
              ),
            ].divide(SizedBox(height: 20.0)),
          ),
        ),
      ),
    );
  }
}
