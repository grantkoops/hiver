import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:google_fonts/google_fonts.dart';
import 'pin_message_model.dart';
export 'pin_message_model.dart';

class PinMessageWidget extends StatefulWidget {
  const PinMessageWidget({
    super.key,
    required this.message,
  });

  final DocumentReference? message;

  @override
  State<PinMessageWidget> createState() => _PinMessageWidgetState();
}

class _PinMessageWidgetState extends State<PinMessageWidget> {
  late PinMessageModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => PinMessageModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: MediaQuery.sizeOf(context).width * 0.9,
      height: MediaQuery.sizeOf(context).height * 0.1,
      constraints: BoxConstraints(
        maxWidth: MediaQuery.sizeOf(context).width * 1.0,
        maxHeight: MediaQuery.sizeOf(context).height * 1.0,
      ),
      decoration: BoxDecoration(
        color: Color(0x93FFFFFF),
        borderRadius: BorderRadius.circular(18.0),
      ),
      child: StreamBuilder<MessageRecord>(
        stream: MessageRecord.getDocument(widget.message!),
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

          final rowMessageRecord = snapshot.data!;

          return InkWell(
            splashColor: Colors.transparent,
            focusColor: Colors.transparent,
            hoverColor: Colors.transparent,
            highlightColor: Colors.transparent,
            onTap: () async {
              logFirebaseEvent('PIN_MESSAGE_COMP_Row_x5q5h5hb_ON_TAP');
              if (rowMessageRecord.isPinned) {
                logFirebaseEvent('Row_backend_call');

                await rowMessageRecord.reference.update(createMessageRecordData(
                  isPinned: false,
                ));
                logFirebaseEvent('Row_bottom_sheet');
                Navigator.pop(context);
              } else {
                logFirebaseEvent('Row_backend_call');

                await rowMessageRecord.reference.update(createMessageRecordData(
                  isPinned: true,
                ));
                logFirebaseEvent('Row_bottom_sheet');
                Navigator.pop(context);
              }
            },
            child: Row(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Flexible(
                  child: Align(
                    alignment: AlignmentDirectional(0.0, 0.0),
                    child: Text(
                      rowMessageRecord.isPinned
                          ? 'Unpin Message'
                          : 'Pin Messsage',
                      style: FlutterFlowTheme.of(context).bodyMedium.override(
                            font: GoogleFonts.poppins(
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
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
