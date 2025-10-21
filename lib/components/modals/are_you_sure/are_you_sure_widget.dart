import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/backend/push_notifications/push_notifications_util.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'package:collection/collection.dart';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'are_you_sure_model.dart';
export 'are_you_sure_model.dart';

class AreYouSureWidget extends StatefulWidget {
  const AreYouSureWidget({
    super.key,
    required this.hiveRef,
    required this.rsvps,
    required this.numAttendees,
  });

  final HivesRecord? hiveRef;
  final List<DocumentReference>? rsvps;
  final int? numAttendees;

  @override
  State<AreYouSureWidget> createState() => _AreYouSureWidgetState();
}

class _AreYouSureWidgetState extends State<AreYouSureWidget> {
  late AreYouSureModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => AreYouSureModel());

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
                'Are you sure you want to leave?',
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
                        logFirebaseEvent('ARE_YOU_SURE_COMP_CANCEL_BTN_ON_TAP');
                        logFirebaseEvent('Button_bottom_sheet');
                        Navigator.pop(context);
                      },
                      text: 'Cancel',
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
                        logFirebaseEvent('ARE_YOU_SURE_COMP_LEAVE_BTN_ON_TAP');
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
                              'usersThatRSVP': FieldValue.arrayRemove(
                                  [currentUserReference]),
                              'numberAttendees': FieldValue.increment(-(1)),
                            },
                          ),
                        });
                        logFirebaseEvent('Button_firestore_query');
                        _model.associatedChat = await queryHiveChatRecordOnce(
                          queryBuilder: (hiveChatRecord) =>
                              hiveChatRecord.where(
                            'associatedHive',
                            isEqualTo: widget.hiveRef?.reference,
                          ),
                          singleRecord: true,
                        ).then((s) => s.firstOrNull);
                        logFirebaseEvent('Button_backend_call');

                        await _model.associatedChat!.reference.update({
                          ...mapToFirestore(
                            {
                              'userOther': FieldValue.arrayRemove(
                                  [currentUserReference]),
                            },
                          ),
                        });
                        logFirebaseEvent('Button_backend_call');

                        await currentUserReference!.update({
                          ...mapToFirestore(
                            {
                              'hivesGoingTo': FieldValue.arrayRemove(
                                  [widget.hiveRef?.reference]),
                            },
                          ),
                        });
                        logFirebaseEvent('Button_backend_call');
                        _model.hiveDoc = await HivesRecord.getDocumentOnce(
                            widget.hiveRef!.reference);
                        logFirebaseEvent('Button_trigger_push_notification');
                        triggerPushNotification(
                          notificationTitle: 'Attendee Left',
                          notificationText:
                              '${valueOrDefault(currentUserDocument?.name, '')} left your hive...',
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
                      text: 'Leave',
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
