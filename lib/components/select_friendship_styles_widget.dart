import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_animations.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import 'select_friendship_styles_model.dart';
export 'select_friendship_styles_model.dart';

class SelectFriendshipStylesWidget extends StatefulWidget {
  const SelectFriendshipStylesWidget({super.key});

  @override
  State<SelectFriendshipStylesWidget> createState() =>
      _SelectFriendshipStylesWidgetState();
}

class _SelectFriendshipStylesWidgetState
    extends State<SelectFriendshipStylesWidget> with TickerProviderStateMixin {
  late SelectFriendshipStylesModel _model;

  final animationsMap = <String, AnimationInfo>{};

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => SelectFriendshipStylesModel());

    // On component load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      logFirebaseEvent('SELECT_FRIENDSHIP_STYLES_selectFriendshi');
      logFirebaseEvent('selectFriendshipStyles_update_component_');
      _model.selectedFriendshipStyles =
          (currentUserDocument?.friendshipStyles.toList() ?? [])
              .toList()
              .cast<String>();
      safeSetState(() {});
    });

    animationsMap.addAll({
      'containerOnActionTriggerAnimation': AnimationInfo(
        trigger: AnimationTrigger.onActionTrigger,
        applyInitialState: true,
        effectsBuilder: () => [
          VisibilityEffect(duration: 1050.ms),
          FadeEffect(
            curve: Curves.easeIn,
            delay: 1000.0.ms,
            duration: 1000.0.ms,
            begin: 0.0,
            end: 1.0,
          ),
          FadeEffect(
            curve: Curves.easeOut,
            delay: 1000.0.ms,
            duration: 1000.0.ms,
            begin: 1.0,
            end: 0.0,
          ),
        ],
      ),
    });
    setupAnimations(
      animationsMap.values.where((anim) =>
          anim.trigger == AnimationTrigger.onActionTrigger ||
          !anim.applyInitialState),
      this,
    );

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
      decoration: BoxDecoration(
        color: FlutterFlowTheme.of(context).secondaryBackground,
      ),
      child: Padding(
        padding: EdgeInsetsDirectional.fromSTEB(10.0, 50.0, 10.0, 0.0),
        child: Column(
          mainAxisSize: MainAxisSize.max,
          children: [
            Row(
              mainAxisSize: MainAxisSize.max,
              children: [
                FlutterFlowIconButton(
                  borderRadius: 8.0,
                  buttonSize: 40.0,
                  icon: Icon(
                    Icons.chevron_left,
                    color: FlutterFlowTheme.of(context).primary,
                    size: 24.0,
                  ),
                  onPressed: () async {
                    logFirebaseEvent(
                        'SELECT_FRIENDSHIP_STYLES_chevron_left_IC');
                    if (_model.changeWasMade) {
                      logFirebaseEvent('IconButton_backend_call');

                      await currentUserReference!.update({
                        ...mapToFirestore(
                          {
                            'friendship_styles':
                                _model.selectedFriendshipStyles,
                          },
                        ),
                      });
                    }
                    logFirebaseEvent('IconButton_navigate_back');
                    context.safePop();
                  },
                ),
                Text(
                  'Friendship Styles',
                  style: FlutterFlowTheme.of(context).headlineMedium.override(
                        font: GoogleFonts.arimo(
                          fontWeight: FlutterFlowTheme.of(context)
                              .headlineMedium
                              .fontWeight,
                          fontStyle: FlutterFlowTheme.of(context)
                              .headlineMedium
                              .fontStyle,
                        ),
                        color: FlutterFlowTheme.of(context).primary,
                        letterSpacing: 0.0,
                        fontWeight: FlutterFlowTheme.of(context)
                            .headlineMedium
                            .fontWeight,
                        fontStyle: FlutterFlowTheme.of(context)
                            .headlineMedium
                            .fontStyle,
                      ),
                ),
              ],
            ),
            Padding(
              padding: EdgeInsetsDirectional.fromSTEB(8.0, 0.0, 8.0, 0.0),
              child: Text(
                'Choose 3 friendship styles that best represent you',
                style: FlutterFlowTheme.of(context).bodyMedium.override(
                      font: GoogleFonts.inter(
                        fontWeight:
                            FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                        fontStyle:
                            FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                      ),
                      color: FlutterFlowTheme.of(context).secondaryText,
                      letterSpacing: 0.0,
                      fontWeight:
                          FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                      fontStyle:
                          FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                    ),
              ),
            ),
            Expanded(
              child: Builder(
                builder: (context) {
                  final friendshipStyles =
                      FFAppConstants.friendshipStyles.map((e) => e).toList();

                  return GridView.builder(
                    padding: EdgeInsets.zero,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 3,
                      crossAxisSpacing: 10.0,
                      mainAxisSpacing: 10.0,
                      childAspectRatio: 1.0,
                    ),
                    scrollDirection: Axis.vertical,
                    itemCount: friendshipStyles.length,
                    itemBuilder: (context, friendshipStylesIndex) {
                      final friendshipStylesItem =
                          friendshipStyles[friendshipStylesIndex];
                      return InkWell(
                        splashColor: Colors.transparent,
                        focusColor: Colors.transparent,
                        hoverColor: Colors.transparent,
                        highlightColor: Colors.transparent,
                        onTap: () async {
                          logFirebaseEvent(
                              'SELECT_FRIENDSHIP_STYLES_Container_eog6q');
                          if (_model.selectedFriendshipStyles
                              .contains(friendshipStylesItem)) {
                            logFirebaseEvent(
                                'Container_update_component_state');
                            _model.removeFromSelectedFriendshipStyles(
                                friendshipStylesItem);
                            _model.changeWasMade = true;
                            safeSetState(() {});
                          } else {
                            if (_model.selectedFriendshipStyles.length < 3) {
                              logFirebaseEvent(
                                  'Container_update_component_state');
                              _model.addToSelectedFriendshipStyles(
                                  friendshipStylesItem);
                              _model.changeWasMade = true;
                              safeSetState(() {});
                            } else {
                              logFirebaseEvent('Container_widget_animation');
                              if (animationsMap[
                                      'containerOnActionTriggerAnimation'] !=
                                  null) {
                                await animationsMap[
                                        'containerOnActionTriggerAnimation']!
                                    .controller
                                    .forward(from: 0.0);
                              }
                            }
                          }
                        },
                        child: Container(
                          constraints: BoxConstraints(
                            maxHeight: 200.0,
                          ),
                          decoration: BoxDecoration(
                            color: _model.selectedFriendshipStyles
                                    .contains(friendshipStylesItem)
                                ? Color(0xFFF0A930)
                                : FlutterFlowTheme.of(context)
                                    .primaryBackground,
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
                            borderRadius: BorderRadius.circular(8.0),
                            border: Border.all(
                              color: _model.selectedFriendshipStyles
                                      .contains(friendshipStylesItem)
                                  ? FlutterFlowTheme.of(context).primaryText
                                  : Color(0x00000000),
                              width: 2.0,
                            ),
                          ),
                          child: Padding(
                            padding: EdgeInsets.all(12.0),
                            child: Image.network(
                              friendshipStylesItem,
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
            Padding(
              padding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 40.0),
              child: Container(
                width: MediaQuery.sizeOf(context).width * 1.0,
                height: 50.0,
                decoration: BoxDecoration(
                  color: FlutterFlowTheme.of(context).secondary,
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
                  borderRadius: BorderRadius.circular(4.0),
                ),
                child: Align(
                  alignment: AlignmentDirectional(0.0, 0.0),
                  child: Padding(
                    padding:
                        EdgeInsetsDirectional.fromSTEB(10.0, 0.0, 0.0, 0.0),
                    child: Text(
                      'You may choose up to 3 friendship styles',
                      textAlign: TextAlign.start,
                      style: FlutterFlowTheme.of(context).bodySmall.override(
                            font: GoogleFonts.inter(
                              fontWeight: FontWeight.bold,
                              fontStyle: FlutterFlowTheme.of(context)
                                  .bodySmall
                                  .fontStyle,
                            ),
                            letterSpacing: 0.0,
                            fontWeight: FontWeight.bold,
                            fontStyle: FlutterFlowTheme.of(context)
                                .bodySmall
                                .fontStyle,
                          ),
                    ),
                  ),
                ),
              ).animateOnActionTrigger(
                animationsMap['containerOnActionTriggerAnimation']!,
              ),
            ),
          ].divide(SizedBox(height: 20.0)),
        ),
      ),
    );
  }
}
