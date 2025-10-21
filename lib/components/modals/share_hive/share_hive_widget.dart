import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/backend/push_notifications/push_notifications_util.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/index.dart';
import 'package:easy_debounce/easy_debounce.dart';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:share_plus/share_plus.dart';
import 'package:text_search/text_search.dart';
import 'share_hive_model.dart';
export 'share_hive_model.dart';

class ShareHiveWidget extends StatefulWidget {
  const ShareHiveWidget({
    super.key,
    required this.hiveRef,
  });

  final DocumentReference? hiveRef;

  @override
  State<ShareHiveWidget> createState() => _ShareHiveWidgetState();
}

class _ShareHiveWidgetState extends State<ShareHiveWidget> {
  late ShareHiveModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ShareHiveModel());

    _model.textController ??= TextEditingController();
    _model.textFieldFocusNode ??= FocusNode();

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<List<UsersRecord>>(
      stream: queryUsersRecord(),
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
        List<UsersRecord> containerUsersRecordList = snapshot.data!;

        return Container(
          decoration: BoxDecoration(
            color: FlutterFlowTheme.of(context).secondaryBackground,
            borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(0.0),
              bottomRight: Radius.circular(0.0),
              topLeft: Radius.circular(15.0),
              topRight: Radius.circular(15.0),
            ),
          ),
          child: Padding(
            padding: EdgeInsetsDirectional.fromSTEB(10.0, 10.0, 10.0, 20.0),
            child: StreamBuilder<HivesRecord>(
              stream: HivesRecord.getDocument(widget.hiveRef!),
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

                final columnHivesRecord = snapshot.data!;

                return Column(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Padding(
                      padding: EdgeInsets.all(10.0),
                      child: Container(
                        width: 46.0,
                        height: 3.0,
                        decoration: BoxDecoration(
                          color: FlutterFlowTheme.of(context).accent1,
                        ),
                      ),
                    ),
                    TextFormField(
                      controller: _model.textController,
                      focusNode: _model.textFieldFocusNode,
                      onChanged: (_) => EasyDebounce.debounce(
                        '_model.textController',
                        Duration(milliseconds: 2000),
                        () async {
                          logFirebaseEvent(
                              'SHARE_HIVE_TextField_mb24ua5m_ON_TEXTFIE');
                          if (_model.textController.text == '') {
                            logFirebaseEvent(
                                'TextField_update_component_state');
                            _model.searchingUsers = false;
                            safeSetState(() {});
                          } else {
                            logFirebaseEvent(
                                'TextField_update_component_state');
                            _model.searchingUsers = true;
                            safeSetState(() {});
                            logFirebaseEvent('TextField_simple_search');
                            safeSetState(() {
                              _model.simpleSearchResults = TextSearch(
                                containerUsersRecordList
                                    .map(
                                      (record) => TextSearchItem.fromTerms(
                                          record,
                                          [record.displayName, record.name]),
                                    )
                                    .toList(),
                              )
                                  .search(_model.textController.text)
                                  .map((r) => r.object)
                                  .toList();
                              ;
                            });
                          }
                        },
                      ),
                      autofocus: false,
                      obscureText: false,
                      decoration: InputDecoration(
                        isDense: true,
                        labelStyle: FlutterFlowTheme.of(context)
                            .labelMedium
                            .override(
                              font: GoogleFonts.inter(
                                fontWeight: FlutterFlowTheme.of(context)
                                    .labelMedium
                                    .fontWeight,
                                fontStyle: FlutterFlowTheme.of(context)
                                    .labelMedium
                                    .fontStyle,
                              ),
                              color: FlutterFlowTheme.of(context).primaryText,
                              letterSpacing: 0.0,
                              fontWeight: FlutterFlowTheme.of(context)
                                  .labelMedium
                                  .fontWeight,
                              fontStyle: FlutterFlowTheme.of(context)
                                  .labelMedium
                                  .fontStyle,
                            ),
                        hintText: 'Search',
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
                              color: FlutterFlowTheme.of(context).primaryText,
                              letterSpacing: 0.0,
                              fontWeight: FlutterFlowTheme.of(context)
                                  .labelMedium
                                  .fontWeight,
                              fontStyle: FlutterFlowTheme.of(context)
                                  .labelMedium
                                  .fontStyle,
                            ),
                        enabledBorder: OutlineInputBorder(
                          borderSide: BorderSide(
                            color: FlutterFlowTheme.of(context).primaryText,
                            width: 1.0,
                          ),
                          borderRadius: BorderRadius.circular(12.0),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderSide: BorderSide(
                            color: Color(0x00000000),
                            width: 1.0,
                          ),
                          borderRadius: BorderRadius.circular(12.0),
                        ),
                        errorBorder: OutlineInputBorder(
                          borderSide: BorderSide(
                            color: FlutterFlowTheme.of(context).error,
                            width: 1.0,
                          ),
                          borderRadius: BorderRadius.circular(12.0),
                        ),
                        focusedErrorBorder: OutlineInputBorder(
                          borderSide: BorderSide(
                            color: FlutterFlowTheme.of(context).error,
                            width: 1.0,
                          ),
                          borderRadius: BorderRadius.circular(12.0),
                        ),
                        filled: true,
                        fillColor:
                            FlutterFlowTheme.of(context).primaryBackground,
                        prefixIcon: Icon(
                          Icons.search_rounded,
                          color: FlutterFlowTheme.of(context).primaryText,
                        ),
                      ),
                      style: FlutterFlowTheme.of(context).bodyMedium.override(
                            font: GoogleFonts.poppins(
                              fontWeight: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .fontWeight,
                              fontStyle: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .fontStyle,
                            ),
                            color: FlutterFlowTheme.of(context).primaryText,
                            letterSpacing: 0.0,
                            fontWeight: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .fontWeight,
                            fontStyle: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .fontStyle,
                          ),
                      cursorColor: FlutterFlowTheme.of(context).primaryText,
                      validator:
                          _model.textControllerValidator.asValidator(context),
                    ),
                    if (_model.selectedUsers.length > 0)
                      Builder(
                        builder: (context) {
                          final pictureUsers = containerUsersRecordList
                              .where((e) =>
                                  _model.selectedUsers.contains(e.reference))
                              .toList();

                          return Row(
                            mainAxisSize: MainAxisSize.max,
                            children: List.generate(pictureUsers.length,
                                (pictureUsersIndex) {
                              final pictureUsersItem =
                                  pictureUsers[pictureUsersIndex];
                              return Stack(
                                alignment: AlignmentDirectional(1.0, -1.0),
                                children: [
                                  Container(
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      border: Border.all(
                                        color: FlutterFlowTheme.of(context)
                                            .primary,
                                      ),
                                    ),
                                    child: Container(
                                      width: 50.0,
                                      height: 50.0,
                                      clipBehavior: Clip.antiAlias,
                                      decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                      ),
                                      child: Image.network(
                                        pictureUsersItem.photoUrl != ''
                                            ? pictureUsersItem.photoUrl
                                            : FFAppConstants.defaultProfilePic,
                                        fit: BoxFit.cover,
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
                                          'SHARE_HIVE_Container_9xajcqz7_ON_TAP');
                                      logFirebaseEvent(
                                          'Container_update_component_state');
                                      _model.removeFromSelectedUsers(
                                          pictureUsersItem.reference);
                                      safeSetState(() {});
                                    },
                                    child: Container(
                                      decoration: BoxDecoration(
                                        color: FlutterFlowTheme.of(context)
                                            .primary,
                                        shape: BoxShape.circle,
                                      ),
                                      child: Icon(
                                        Icons.clear_rounded,
                                        color: FlutterFlowTheme.of(context)
                                            .primaryBackground,
                                        size: 20.0,
                                      ),
                                    ),
                                  ),
                                ],
                              );
                            }).divide(SizedBox(width: 5.0)),
                          );
                        },
                      ),
                    Container(
                      height: 227.0,
                      decoration: BoxDecoration(),
                      child: SingleChildScrollView(
                        child: Column(
                          mainAxisSize: MainAxisSize.max,
                          children: [
                            if (!_model.searchingUsers)
                              StreamBuilder<List<UsersRecord>>(
                                stream: queryUsersRecord(
                                  queryBuilder: (usersRecord) =>
                                      usersRecord.where(
                                    'connections',
                                    arrayContains: currentUserReference,
                                  ),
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
                                  List<UsersRecord>
                                      connectionsListUsersRecordList = snapshot
                                          .data!
                                          .where((u) => u.uid != currentUserUid)
                                          .toList();

                                  return SingleChildScrollView(
                                    child: Column(
                                      mainAxisSize: MainAxisSize.min,
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.stretch,
                                      children: List.generate(
                                          connectionsListUsersRecordList.length,
                                          (connectionsListIndex) {
                                        final connectionsListUsersRecord =
                                            connectionsListUsersRecordList[
                                                connectionsListIndex];
                                        return InkWell(
                                          splashColor: Colors.transparent,
                                          focusColor: Colors.transparent,
                                          hoverColor: Colors.transparent,
                                          highlightColor: Colors.transparent,
                                          onTap: () async {
                                            logFirebaseEvent(
                                                'SHARE_HIVE_COMP_Row_pig96na8_ON_TAP');
                                            if (_model.selectedUsers.contains(
                                                    connectionsListUsersRecord
                                                        .reference) ==
                                                true) {
                                              logFirebaseEvent(
                                                  'Row_update_component_state');
                                              _model.removeFromSelectedUsers(
                                                  connectionsListUsersRecord
                                                      .reference);
                                              safeSetState(() {});
                                            } else {
                                              logFirebaseEvent(
                                                  'Row_update_component_state');
                                              _model.addToSelectedUsers(
                                                  connectionsListUsersRecord
                                                      .reference);
                                              safeSetState(() {});
                                            }
                                          },
                                          child: Row(
                                            mainAxisSize: MainAxisSize.max,
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              Row(
                                                mainAxisSize: MainAxisSize.max,
                                                children: [
                                                  Container(
                                                    decoration: BoxDecoration(
                                                      color:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .primary,
                                                      shape: BoxShape.circle,
                                                      border: Border.all(
                                                        color:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .primary,
                                                      ),
                                                    ),
                                                    child: Container(
                                                      width: 50.0,
                                                      height: 50.0,
                                                      clipBehavior:
                                                          Clip.antiAlias,
                                                      decoration: BoxDecoration(
                                                        shape: BoxShape.circle,
                                                      ),
                                                      child: Image.network(
                                                        connectionsListUsersRecord
                                                                        .photoUrl !=
                                                                    ''
                                                            ? connectionsListUsersRecord
                                                                .photoUrl
                                                            : FFAppConstants
                                                                .defaultProfilePic,
                                                        fit: BoxFit.cover,
                                                      ),
                                                    ),
                                                  ),
                                                  Column(
                                                    mainAxisSize:
                                                        MainAxisSize.max,
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      Text(
                                                        connectionsListUsersRecord
                                                                .isBusinessAccount
                                                            ? connectionsListUsersRecord
                                                                .businessName
                                                            : connectionsListUsersRecord
                                                                .name,
                                                        style:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .override(
                                                                  font:
                                                                      GoogleFonts
                                                                          .inter(
                                                                    fontWeight: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodyMedium
                                                                        .fontWeight,
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodyMedium
                                                                        .fontStyle,
                                                                  ),
                                                                  letterSpacing:
                                                                      0.0,
                                                                  fontWeight: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .fontWeight,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .fontStyle,
                                                                ),
                                                      ),
                                                      Text(
                                                        connectionsListUsersRecord
                                                            .displayName,
                                                        style:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .override(
                                                                  font:
                                                                      GoogleFonts
                                                                          .inter(
                                                                    fontWeight: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodyMedium
                                                                        .fontWeight,
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodyMedium
                                                                        .fontStyle,
                                                                  ),
                                                                  letterSpacing:
                                                                      0.0,
                                                                  fontWeight: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .fontWeight,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .fontStyle,
                                                                ),
                                                      ),
                                                    ],
                                                  ),
                                                ].divide(SizedBox(width: 10.0)),
                                              ),
                                              Column(
                                                mainAxisSize: MainAxisSize.max,
                                                children: [
                                                  if (!_model.selectedUsers
                                                      .contains(
                                                          connectionsListUsersRecord
                                                              .reference))
                                                    Container(
                                                      decoration: BoxDecoration(
                                                        color: FlutterFlowTheme
                                                                .of(context)
                                                            .secondaryBackground,
                                                      ),
                                                      child: Icon(
                                                        Icons
                                                            .brightness_1_outlined,
                                                        color:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .primary,
                                                        size: 24.0,
                                                      ),
                                                    ),
                                                  if (_model.selectedUsers.contains(
                                                      connectionsListUsersRecord
                                                          .reference))
                                                    Container(
                                                      decoration: BoxDecoration(
                                                        color: FlutterFlowTheme
                                                                .of(context)
                                                            .secondaryBackground,
                                                      ),
                                                      child: Icon(
                                                        Icons
                                                            .radio_button_checked,
                                                        color:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .primary,
                                                        size: 24.0,
                                                      ),
                                                    ),
                                                ],
                                              ),
                                            ],
                                          ),
                                        );
                                      }).divide(SizedBox(height: 10.0)),
                                    ),
                                  );
                                },
                              ),
                            if (_model.searchingUsers)
                              Builder(
                                builder: (context) {
                                  final searchUsers =
                                      _model.simpleSearchResults.toList();

                                  return SingleChildScrollView(
                                    child: Column(
                                      mainAxisSize: MainAxisSize.max,
                                      children:
                                          List.generate(searchUsers.length,
                                              (searchUsersIndex) {
                                        final searchUsersItem =
                                            searchUsers[searchUsersIndex];
                                        return InkWell(
                                          splashColor: Colors.transparent,
                                          focusColor: Colors.transparent,
                                          hoverColor: Colors.transparent,
                                          highlightColor: Colors.transparent,
                                          onTap: () async {
                                            logFirebaseEvent(
                                                'SHARE_HIVE_COMP_Row_ilfcuaoa_ON_TAP');
                                            if (_model.selectedUsers.contains(
                                                    searchUsersItem
                                                        .reference) ==
                                                true) {
                                              logFirebaseEvent(
                                                  'Row_update_component_state');
                                              _model.removeFromSelectedUsers(
                                                  searchUsersItem.reference);
                                              safeSetState(() {});
                                            } else {
                                              logFirebaseEvent(
                                                  'Row_update_component_state');
                                              _model.addToSelectedUsers(
                                                  searchUsersItem.reference);
                                              safeSetState(() {});
                                            }
                                          },
                                          child: Row(
                                            mainAxisSize: MainAxisSize.max,
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              Row(
                                                mainAxisSize: MainAxisSize.max,
                                                children: [
                                                  Container(
                                                    decoration: BoxDecoration(
                                                      color:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .primary,
                                                      shape: BoxShape.circle,
                                                      border: Border.all(
                                                        color:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .primary,
                                                      ),
                                                    ),
                                                    child: Container(
                                                      width: 50.0,
                                                      height: 50.0,
                                                      clipBehavior:
                                                          Clip.antiAlias,
                                                      decoration: BoxDecoration(
                                                        shape: BoxShape.circle,
                                                      ),
                                                      child: Image.network(
                                                        searchUsersItem
                                                                        .photoUrl !=
                                                                    ''
                                                            ? searchUsersItem
                                                                .photoUrl
                                                            : FFAppConstants
                                                                .defaultProfilePic,
                                                        fit: BoxFit.cover,
                                                      ),
                                                    ),
                                                  ),
                                                  Column(
                                                    mainAxisSize:
                                                        MainAxisSize.max,
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      Text(
                                                        searchUsersItem.name,
                                                        style:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .override(
                                                                  font:
                                                                      GoogleFonts
                                                                          .inter(
                                                                    fontWeight: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodyMedium
                                                                        .fontWeight,
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodyMedium
                                                                        .fontStyle,
                                                                  ),
                                                                  letterSpacing:
                                                                      0.0,
                                                                  fontWeight: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .fontWeight,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .fontStyle,
                                                                ),
                                                      ),
                                                      Text(
                                                        searchUsersItem
                                                            .displayName,
                                                        style:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .override(
                                                                  font:
                                                                      GoogleFonts
                                                                          .inter(
                                                                    fontWeight: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodyMedium
                                                                        .fontWeight,
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodyMedium
                                                                        .fontStyle,
                                                                  ),
                                                                  letterSpacing:
                                                                      0.0,
                                                                  fontWeight: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .fontWeight,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .fontStyle,
                                                                ),
                                                      ),
                                                    ],
                                                  ),
                                                ].divide(SizedBox(width: 10.0)),
                                              ),
                                              Column(
                                                mainAxisSize: MainAxisSize.max,
                                                children: [
                                                  if (_model.selectedUsers
                                                          .contains(
                                                              searchUsersItem
                                                                  .reference) ==
                                                      false)
                                                    Container(
                                                      decoration: BoxDecoration(
                                                        color: FlutterFlowTheme
                                                                .of(context)
                                                            .secondaryBackground,
                                                      ),
                                                      child: Icon(
                                                        Icons
                                                            .brightness_1_outlined,
                                                        color:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .primary,
                                                        size: 24.0,
                                                      ),
                                                    ),
                                                  if (_model.selectedUsers
                                                          .contains(
                                                              searchUsersItem
                                                                  .reference) ==
                                                      true)
                                                    Container(
                                                      decoration: BoxDecoration(
                                                        color: FlutterFlowTheme
                                                                .of(context)
                                                            .secondaryBackground,
                                                      ),
                                                      child: Icon(
                                                        Icons
                                                            .radio_button_checked,
                                                        color:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .primary,
                                                        size: 24.0,
                                                      ),
                                                    ),
                                                ],
                                              ),
                                            ],
                                          ),
                                        );
                                      }).divide(SizedBox(height: 10.0)),
                                    ),
                                  );
                                },
                              ),
                          ],
                        ),
                      ),
                    ),
                    Builder(
                      builder: (context) {
                        if (_model.selectedUsers.isNotEmpty) {
                          return Column(
                            mainAxisSize: MainAxisSize.max,
                            children: [
                              Divider(
                                thickness: 1.0,
                                color: FlutterFlowTheme.of(context).accent1,
                              ),
                              Row(
                                mainAxisSize: MainAxisSize.max,
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  StreamBuilder<List<ChatRecord>>(
                                    stream: queryChatRecord(
                                      queryBuilder: (chatRecord) => chatRecord
                                          .where(Filter.or(
                                            Filter(
                                              'userAuth',
                                              isEqualTo: currentUserReference,
                                            ),
                                            Filter(
                                              'userOth',
                                              isEqualTo: currentUserReference,
                                            ),
                                          ))
                                          .orderBy('messageTime',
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
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .primary,
                                              size: 100.0,
                                            ),
                                          ),
                                        );
                                      }
                                      List<ChatRecord> buttonChatRecordList =
                                          snapshot.data!;

                                      return FFButtonWidget(
                                        onPressed:
                                            (_model.selectedUsers.length <= 0)
                                                ? null
                                                : () async {
                                                    logFirebaseEvent(
                                                        'SHARE_HIVE_COMP_SEND_BTN_ON_TAP');
                                                    logFirebaseEvent(
                                                        'Button_update_component_state');
                                                    _model.loopingVarSelectedUsers =
                                                        0;
                                                    safeSetState(() {});
                                                    while (_model
                                                            .loopingVarSelectedUsers <
                                                        _model.selectedUsers
                                                            .length) {
                                                      logFirebaseEvent(
                                                          'Button_update_component_state');
                                                      _model.existingChat =
                                                          null;
                                                      _model.loopingVarChats =
                                                          0;
                                                      safeSetState(() {});
                                                      while (_model
                                                              .loopingVarChats <
                                                          buttonChatRecordList
                                                              .length) {
                                                        if (((buttonChatRecordList
                                                                        .elementAtOrNull(_model
                                                                            .loopingVarChats)
                                                                        ?.userAuth
                                                                        ?.id ==
                                                                    currentUserReference
                                                                        ?.id) &&
                                                                (buttonChatRecordList
                                                                        .elementAtOrNull(_model
                                                                            .loopingVarChats)
                                                                        ?.userOth
                                                                        ?.id ==
                                                                    _model
                                                                        .selectedUsers
                                                                        .elementAtOrNull(_model
                                                                            .loopingVarSelectedUsers)
                                                                        ?.id)) ||
                                                            ((buttonChatRecordList
                                                                        .elementAtOrNull(_model
                                                                            .loopingVarChats)
                                                                        ?.userAuth
                                                                        ?.id ==
                                                                    _model
                                                                        .selectedUsers
                                                                        .elementAtOrNull(_model
                                                                            .loopingVarSelectedUsers)
                                                                        ?.id) &&
                                                                (buttonChatRecordList
                                                                        .elementAtOrNull(_model
                                                                            .loopingVarChats)
                                                                        ?.userOth
                                                                        ?.id ==
                                                                    currentUserReference
                                                                        ?.id))) {
                                                          logFirebaseEvent(
                                                              'Button_update_component_state');
                                                          _model.existingChat =
                                                              buttonChatRecordList
                                                                  .elementAtOrNull(
                                                                      _model
                                                                          .loopingVarChats)
                                                                  ?.reference;
                                                          safeSetState(() {});
                                                          break;
                                                        } else {
                                                          logFirebaseEvent(
                                                              'Button_update_component_state');
                                                          _model.loopingVarChats =
                                                              _model.loopingVarChats +
                                                                  1;
                                                          safeSetState(() {});
                                                        }
                                                      }
                                                      if (_model.existingChat ==
                                                          null) {
                                                        logFirebaseEvent(
                                                            'Button_backend_call');

                                                        var chatRecordReference =
                                                            ChatRecord
                                                                .collection
                                                                .doc();
                                                        await chatRecordReference
                                                            .set(
                                                                createChatRecordData(
                                                          userAuth:
                                                              currentUserReference,
                                                          userOth: _model
                                                              .selectedUsers
                                                              .elementAtOrNull(
                                                                  _model
                                                                      .loopingVarSelectedUsers),
                                                          lastMessage: '',
                                                          messageTime:
                                                              getCurrentTimestamp,
                                                          user:
                                                              currentUserReference,
                                                        ));
                                                        _model.newChatCreated =
                                                            ChatRecord.getDocumentFromData(
                                                                createChatRecordData(
                                                                  userAuth:
                                                                      currentUserReference,
                                                                  userOth: _model
                                                                      .selectedUsers
                                                                      .elementAtOrNull(
                                                                          _model
                                                                              .loopingVarSelectedUsers),
                                                                  lastMessage:
                                                                      '',
                                                                  messageTime:
                                                                      getCurrentTimestamp,
                                                                  user:
                                                                      currentUserReference,
                                                                ),
                                                                chatRecordReference);
                                                        logFirebaseEvent(
                                                            'Button_backend_call');

                                                        await MessageRecord
                                                            .collection
                                                            .doc()
                                                            .set(
                                                                createMessageRecordData(
                                                              msgOwner:
                                                                  currentUserReference,
                                                              chatRef: _model
                                                                  .newChatCreated
                                                                  ?.reference,
                                                              message:
                                                                  'Check out this Hive!',
                                                              image: columnHivesRecord
                                                                  .postPhotos
                                                                  .firstOrNull,
                                                              msgTime:
                                                                  getCurrentTimestamp,
                                                              isPinned: false,
                                                              isPost: true,
                                                              hiveReferenceShared:
                                                                  widget
                                                                      .hiveRef,
                                                            ));
                                                        logFirebaseEvent(
                                                            'Button_backend_call');

                                                        await _model
                                                            .newChatCreated!
                                                            .reference
                                                            .update(
                                                                createChatRecordData(
                                                          lastMessage:
                                                              'Checkout this cool Post',
                                                          messageTime:
                                                              getCurrentTimestamp,
                                                          seenAuth:
                                                              currentUserReference,
                                                          seenBol: true,
                                                        ));
                                                      } else {
                                                        logFirebaseEvent(
                                                            'Button_backend_call');

                                                        await MessageRecord
                                                            .collection
                                                            .doc()
                                                            .set(
                                                                createMessageRecordData(
                                                              msgOwner:
                                                                  currentUserReference,
                                                              chatRef: _model
                                                                  .existingChat,
                                                              message:
                                                                  'Check out this Hive!',
                                                              image: columnHivesRecord
                                                                  .postPhotos
                                                                  .firstOrNull,
                                                              msgTime:
                                                                  getCurrentTimestamp,
                                                              isPinned: false,
                                                              isPost: true,
                                                              hiveReferenceShared:
                                                                  widget
                                                                      .hiveRef,
                                                            ));
                                                        logFirebaseEvent(
                                                            'Button_backend_call');

                                                        await _model
                                                            .existingChat!
                                                            .update(
                                                                createChatRecordData(
                                                          lastMessage:
                                                              'Checkout this cool Post',
                                                          messageTime:
                                                              getCurrentTimestamp,
                                                          seenAuth:
                                                              currentUserReference,
                                                          seenBol: true,
                                                        ));
                                                      }

                                                      logFirebaseEvent(
                                                          'Button_update_component_state');
                                                      _model.loopingVarSelectedUsers =
                                                          _model.loopingVarSelectedUsers +
                                                              1;
                                                      safeSetState(() {});
                                                    }
                                                    logFirebaseEvent(
                                                        'Button_update_component_state');
                                                    _model.loopingVarSelectedUsers =
                                                        0;
                                                    safeSetState(() {});
                                                    logFirebaseEvent(
                                                        'Button_bottom_sheet');
                                                    Navigator.pop(context);

                                                    safeSetState(() {});
                                                  },
                                        text: 'Send',
                                        options: FFButtonOptions(
                                          width: 200.0,
                                          height: 40.0,
                                          padding:
                                              EdgeInsetsDirectional.fromSTEB(
                                                  16.0, 0.0, 16.0, 0.0),
                                          iconPadding:
                                              EdgeInsetsDirectional.fromSTEB(
                                                  0.0, 0.0, 0.0, 0.0),
                                          color: FlutterFlowTheme.of(context)
                                              .primary,
                                          textStyle: FlutterFlowTheme.of(
                                                  context)
                                              .titleSmall
                                              .override(
                                                font: GoogleFonts.arimo(
                                                  fontWeight:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .titleSmall
                                                          .fontWeight,
                                                  fontStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .titleSmall
                                                          .fontStyle,
                                                ),
                                                color: Colors.white,
                                                letterSpacing: 0.0,
                                                fontWeight:
                                                    FlutterFlowTheme.of(context)
                                                        .titleSmall
                                                        .fontWeight,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .titleSmall
                                                        .fontStyle,
                                              ),
                                          elevation: 0.0,
                                          borderRadius:
                                              BorderRadius.circular(8.0),
                                          disabledColor:
                                              FlutterFlowTheme.of(context)
                                                  .accent1,
                                          disabledTextColor:
                                              FlutterFlowTheme.of(context)
                                                  .primary,
                                        ),
                                      );
                                    },
                                  ),
                                ],
                              ),
                            ],
                          );
                        } else {
                          return Container(
                            height: 100.0,
                            decoration: BoxDecoration(
                              color: FlutterFlowTheme.of(context)
                                  .secondaryBackground,
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.max,
                              children: [
                                Builder(
                                  builder: (context) => InkWell(
                                    splashColor: Colors.transparent,
                                    focusColor: Colors.transparent,
                                    hoverColor: Colors.transparent,
                                    highlightColor: Colors.transparent,
                                    onTap: () async {
                                      logFirebaseEvent(
                                          'SHARE_HIVE_COMP_Column_f751nkof_ON_TAP');
                                      logFirebaseEvent('Column_share');
                                      await Share.share(
                                        FFDevEnvironmentValues()
                                                .isDevelopmentEnvironment
                                            ? 'https://thehiverapp.flutterflow.app/detailHive?hiveReference=${columnHivesRecord.reference.id}'
                                            : 'https://thehiverapp.com/detailHive?hiveReference=${columnHivesRecord.reference.id}',
                                        sharePositionOrigin:
                                            getWidgetBoundingBox(context),
                                      );
                                      logFirebaseEvent(
                                          'Column_trigger_push_notification');
                                      triggerPushNotification(
                                        notificationTitle:
                                            'Friend Shared a Hive',
                                        notificationText:
                                            '${valueOrDefault(currentUserDocument?.name, '')} shared ${columnHivesRecord.postTitle} hive with you.',
                                        notificationImageUrl: columnHivesRecord
                                            .postPhotos.firstOrNull,
                                        notificationSound: 'default',
                                        userRefs: _model.selectedUsers.toList(),
                                        initialPageName: 'detailHive',
                                        parameterData: {
                                          'hiveRef': widget.hiveRef,
                                        },
                                      );
                                    },
                                    child: Column(
                                      mainAxisSize: MainAxisSize.max,
                                      children: [
                                        Container(
                                          width: 60.0,
                                          height: 60.0,
                                          decoration: BoxDecoration(
                                            color: FlutterFlowTheme.of(context)
                                                .secondaryBackground,
                                            boxShadow: [
                                              BoxShadow(
                                                blurRadius: 4.0,
                                                color: Color(0x33000000),
                                                offset: Offset(
                                                  0.0,
                                                  0.0,
                                                ),
                                              )
                                            ],
                                            shape: BoxShape.circle,
                                          ),
                                          child: Align(
                                            alignment:
                                                AlignmentDirectional(0.0, 0.0),
                                            child: Icon(
                                              Icons.share_outlined,
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .primary,
                                              size: 30.0,
                                            ),
                                          ),
                                        ),
                                        Text(
                                          'Share',
                                          style: FlutterFlowTheme.of(context)
                                              .bodyMedium
                                              .override(
                                                font: GoogleFonts.poppins(
                                                  fontWeight: FontWeight.w500,
                                                  fontStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodyMedium
                                                          .fontStyle,
                                                ),
                                                color: Color(0xFF989898),
                                                fontSize: 12.0,
                                                letterSpacing: 0.0,
                                                fontWeight: FontWeight.w500,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyMedium
                                                        .fontStyle,
                                              ),
                                        ),
                                      ].divide(SizedBox(height: 2.0)),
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
                                        'SHARE_HIVE_COMP_Column_mk3jh9ci_ON_TAP');
                                    logFirebaseEvent(
                                        'Column_copy_to_clipboard');
                                    await Clipboard.setData(ClipboardData(
                                        text: FFDevEnvironmentValues()
                                                .isDevelopmentEnvironment
                                            ? 'https://thehiverapp.flutterflow.app/detailHive?hiveReference=${columnHivesRecord.reference.id}'
                                            : 'https://thehiverapp.com/detailHive?hiveReference=${columnHivesRecord.reference.id}'));
                                  },
                                  child: Column(
                                    mainAxisSize: MainAxisSize.max,
                                    children: [
                                      Container(
                                        width: 60.0,
                                        height: 60.0,
                                        decoration: BoxDecoration(
                                          color: FlutterFlowTheme.of(context)
                                              .secondaryBackground,
                                          boxShadow: [
                                            BoxShadow(
                                              blurRadius: 4.0,
                                              color: Color(0x33000000),
                                              offset: Offset(
                                                0.0,
                                                0.0,
                                              ),
                                            )
                                          ],
                                          shape: BoxShape.circle,
                                        ),
                                        child: Align(
                                          alignment:
                                              AlignmentDirectional(0.0, 0.0),
                                          child: Icon(
                                            Icons.insert_link_rounded,
                                            color: FlutterFlowTheme.of(context)
                                                .primary,
                                            size: 30.0,
                                          ),
                                        ),
                                      ),
                                      Text(
                                        'Copy Link',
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
                                              color: Color(0xFF989898),
                                              fontSize: 12.0,
                                              letterSpacing: 0.0,
                                              fontWeight: FontWeight.w500,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .fontStyle,
                                            ),
                                      ),
                                    ].divide(SizedBox(height: 2.0)),
                                  ),
                                ),
                                InkWell(
                                  splashColor: Colors.transparent,
                                  focusColor: Colors.transparent,
                                  hoverColor: Colors.transparent,
                                  highlightColor: Colors.transparent,
                                  onTap: () async {
                                    logFirebaseEvent(
                                        'SHARE_HIVE_COMP_Column_ql6zwxtr_ON_TAP');
                                    logFirebaseEvent('Column_navigate_to');

                                    context.pushNamed(
                                      ShareBuzzWidget.routeName,
                                      queryParameters: {
                                        'hiveRef': serializeParam(
                                          columnHivesRecord.reference,
                                          ParamType.DocumentReference,
                                        ),
                                      }.withoutNulls,
                                    );
                                  },
                                  child: Column(
                                    mainAxisSize: MainAxisSize.max,
                                    children: [
                                      Container(
                                        width: 60.0,
                                        height: 60.0,
                                        decoration: BoxDecoration(
                                          color: FlutterFlowTheme.of(context)
                                              .secondaryBackground,
                                          boxShadow: [
                                            BoxShadow(
                                              blurRadius: 4.0,
                                              color: Color(0x33000000),
                                              offset: Offset(
                                                0.0,
                                                0.0,
                                              ),
                                            )
                                          ],
                                          shape: BoxShape.circle,
                                        ),
                                        child: Align(
                                          alignment:
                                              AlignmentDirectional(0.0, 0.0),
                                          child: Icon(
                                            Icons
                                                .local_fire_department_outlined,
                                            color: FlutterFlowTheme.of(context)
                                                .primary,
                                            size: 30.0,
                                          ),
                                        ),
                                      ),
                                      Text(
                                        'Buzz it',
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
                                              color: Color(0xFF989898),
                                              fontSize: 12.0,
                                              letterSpacing: 0.0,
                                              fontWeight: FontWeight.w500,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .fontStyle,
                                            ),
                                      ),
                                    ].divide(SizedBox(height: 2.0)),
                                  ),
                                ),
                              ]
                                  .divide(SizedBox(width: 15.0))
                                  .addToStart(SizedBox(width: 10.0)),
                            ),
                          );
                        }
                      },
                    ),
                  ].divide(SizedBox(height: 20.0)),
                );
              },
            ),
          ),
        );
      },
    );
  }
}
