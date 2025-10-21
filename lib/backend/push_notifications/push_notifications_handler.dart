import 'dart:async';

import 'serialization_util.dart';
import '/backend/backend.dart';
import '../../flutter_flow/flutter_flow_util.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';


final _handledMessageIds = <String?>{};

class PushNotificationsHandler extends StatefulWidget {
  const PushNotificationsHandler({Key? key, required this.child})
      : super(key: key);

  final Widget child;

  @override
  _PushNotificationsHandlerState createState() =>
      _PushNotificationsHandlerState();
}

class _PushNotificationsHandlerState extends State<PushNotificationsHandler> {
  bool _loading = false;

  Future handleOpenedPushNotification() async {
    if (isWeb) {
      return;
    }

    final notification = await FirebaseMessaging.instance.getInitialMessage();
    if (notification != null) {
      await _handlePushNotification(notification);
    }
    FirebaseMessaging.onMessageOpenedApp.listen(_handlePushNotification);
  }

  Future _handlePushNotification(RemoteMessage message) async {
    if (_handledMessageIds.contains(message.messageId)) {
      return;
    }
    _handledMessageIds.add(message.messageId);

    safeSetState(() => _loading = true);
    try {
      final initialPageName = message.data['initialPageName'] as String;
      final initialParameterData = getInitialParameterData(message.data);
      final parametersBuilder = parametersBuilderMap[initialPageName];
      if (parametersBuilder != null) {
        final parameterData = await parametersBuilder(initialParameterData);
        if (mounted) {
          context.pushNamed(
            initialPageName,
            pathParameters: parameterData.pathParameters,
            extra: parameterData.extra,
          );
        } else {
          appNavigatorKey.currentContext?.pushNamed(
            initialPageName,
            pathParameters: parameterData.pathParameters,
            extra: parameterData.extra,
          );
        }
      }
    } catch (e) {
      print('Error: $e');
    } finally {
      safeSetState(() => _loading = false);
    }
  }

  @override
  void initState() {
    super.initState();
    SchedulerBinding.instance.addPostFrameCallback((_) {
      handleOpenedPushNotification();
    });
  }

  @override
  Widget build(BuildContext context) => _loading
      ? Container(
          color: Color(0xFFEDEFEF),
          child: Center(
            child: Image.asset(
              'assets/images/vnimc_1.png',
              width: 200.0,
              fit: BoxFit.contain,
            ),
          ),
        )
      : widget.child;
}

class ParameterData {
  const ParameterData(
      {this.requiredParams = const {}, this.allParams = const {}});
  final Map<String, String?> requiredParams;
  final Map<String, dynamic> allParams;

  Map<String, String> get pathParameters => Map.fromEntries(
        requiredParams.entries
            .where((e) => e.value != null)
            .map((e) => MapEntry(e.key, e.value!)),
      );
  Map<String, dynamic> get extra => Map.fromEntries(
        allParams.entries.where((e) => e.value != null),
      );

  static Future<ParameterData> Function(Map<String, dynamic>) none() =>
      (data) async => ParameterData();
}

final parametersBuilderMap =
    <String, Future<ParameterData> Function(Map<String, dynamic>)>{
  'StartPage': ParameterData.none(),
  'editBusinessHours': ParameterData.none(),
  'forgotPassword': ParameterData.none(),
  'c_businessDescription': ParameterData.none(),
  'g_howDoesThisLook': (data) async => ParameterData(
        allParams: <String, dynamic>{},
      ),
  'a1_createBusinessAccount': ParameterData.none(),
  'd_businessHours': ParameterData.none(),
  'b_businessLocation': ParameterData.none(),
  'userInfo': (data) async => ParameterData(
        allParams: {
          'fullName': getParameter<String>(data, 'fullName'),
          'username': getParameter<String>(data, 'username'),
          'location': getParameter<String>(data, 'location'),
          'existingUsernames':
              getParameter<DocumentReference>(data, 'existingUsernames'),
        },
      ),
  'loginPage': ParameterData.none(),
  'createAccount': ParameterData.none(),
  'h_audienceAndAtomosphere': ParameterData.none(),
  'adminPageReportedContent': ParameterData.none(),
  'messenger': (data) async => ParameterData(
        allParams: {
          'chatDocs': await getDocumentParameter<ChatRecord>(
              data, 'chatDocs', ChatRecord.fromSnapshot),
        },
      ),
  'createGroup': (data) async => ParameterData(
        allParams: <String, dynamic>{},
      ),
  'addChat': ParameterData.none(),
  'e1_tellUsAboutYourBusiness': ParameterData.none(),
  'f1_addPhotos': ParameterData.none(),
  'detailHive': (data) async => ParameterData(
        allParams: {
          'hiveRef': getParameter<DocumentReference>(data, 'hiveRef'),
        },
      ),
  'hiverMapSearchPage': ParameterData.none(),
  'a2_businessContact': ParameterData.none(),
  'editHive': (data) async => ParameterData(
        allParams: {
          'hiveReference':
              getParameter<DocumentReference>(data, 'hiveReference'),
        },
      ),
  'editPersonalProfile': (data) async => ParameterData(
        allParams: {
          'photoUrl': getParameter<String>(data, 'photoUrl'),
          'name': getParameter<String>(data, 'name'),
          'displayName': getParameter<String>(data, 'displayName'),
          'bio': getParameter<String>(data, 'bio'),
          'location': getParameter<String>(data, 'location'),
        },
      ),
  'businessSettings': ParameterData.none(),
  'editBusinessProfile': ParameterData.none(),
  'settings': ParameterData.none(),
  'passionPage': ParameterData.none(),
  'hiveAttendeesList': (data) async => ParameterData(
        allParams: <String, dynamic>{},
      ),
  'messages': ParameterData.none(),
  'interests': (data) async => ParameterData(
        allParams: {
          'fullName': getParameter<String>(data, 'fullName'),
          'userName': getParameter<String>(data, 'userName'),
          'location': getParameter<String>(data, 'location'),
          'birthday': getParameter<DateTime>(data, 'birthday'),
          'gender': getParameter<String>(data, 'gender'),
          'phone': getParameter<String>(data, 'phone'),
          'existingUsernames':
              getParameter<DocumentReference>(data, 'existingUsernames'),
        },
      ),
  'i_WelcomeBusiness': ParameterData.none(),
  'signup': (data) async => ParameterData(
        allParams: {
          'fullName': getParameter<String>(data, 'fullName'),
          'userName': getParameter<String>(data, 'userName'),
          'location': getParameter<String>(data, 'location'),
          'birthday': getParameter<DateTime>(data, 'birthday'),
          'gender': getParameter<String>(data, 'gender'),
          'phone': getParameter<String>(data, 'phone'),
          'existingUsernames':
              getParameter<DocumentReference>(data, 'existingUsernames'),
          'isBusiness': getParameter<bool>(data, 'isBusiness'),
        },
      ),
  'detailBuzz': (data) async => ParameterData(
        allParams: {
          'buzzRef': getParameter<DocumentReference>(data, 'buzzRef'),
        },
      ),
  'invitation': ParameterData.none(),
  'explore': ParameterData.none(),
  'authBusinessProfile': ParameterData.none(),
  'businessProfile': (data) async => ParameterData(
        allParams: {
          'businessUserReference':
              getParameter<DocumentReference>(data, 'businessUserReference'),
        },
      ),
  'home': ParameterData.none(),
  'history': ParameterData.none(),
  'mediaSelect': (data) async => ParameterData(
        allParams: {
          'isGroupChat': getParameter<bool>(data, 'isGroupChat'),
          'groupRef': getParameter<DocumentReference>(data, 'groupRef'),
        },
      ),
  'hiveMessenger': (data) async => ParameterData(
        allParams: {
          'hiveRef': await getDocumentParameter<HiveChatRecord>(
              data, 'hiveRef', HiveChatRecord.fromSnapshot),
        },
      ),
  'calendar': ParameterData.none(),
  'homeCopy': ParameterData.none(),
  'shareBuzz': (data) async => ParameterData(
        allParams: {
          'hiveRef': getParameter<DocumentReference>(data, 'hiveRef'),
        },
      ),
  'editBuzz': (data) async => ParameterData(
        allParams: {
          'buzzRef': getParameter<DocumentReference>(data, 'buzzRef'),
          'hiveRef': getParameter<DocumentReference>(data, 'hiveRef'),
        },
      ),
  'profilePage': (data) async => ParameterData(
        allParams: {
          'userRefPassed':
              getParameter<DocumentReference>(data, 'userRefPassed'),
        },
      ),
  'detailHivePreview': (data) async => ParameterData(
        allParams: {
          'hiveTitle': getParameter<String>(data, 'hiveTitle'),
          'hiveDescription': getParameter<String>(data, 'hiveDescription'),
          'city': getParameter<String>(data, 'city'),
          'isProtected': getParameter<bool>(data, 'isProtected'),
          'hiveLocation': getParameter<LatLng>(data, 'hiveLocation'),
          'isPrivate': getParameter<bool>(data, 'isPrivate'),
          'customLocation': getParameter<String>(data, 'customLocation'),
          'isCustomLocation': getParameter<bool>(data, 'isCustomLocation'),
          'visibility': getParameter<String>(data, 'visibility'),
          'formattedAddress': getParameter<String>(data, 'formattedAddress'),
          'state': getParameter<String>(data, 'state'),
          'startDateTime': getParameter<DateTime>(data, 'startDateTime'),
          'endDateTime': getParameter<DateTime>(data, 'endDateTime'),
          'isMultiDay': getParameter<bool>(data, 'isMultiDay'),
          'hiveType': getParameter<String>(data, 'hiveType'),
          'isRecurring': getParameter<bool>(data, 'isRecurring'),
          'recurs': getParameter<String>(data, 'recurs'),
          'recursOn': getParameter<String>(data, 'recursOn'),
          'durationHours': getParameter<int>(data, 'durationHours'),
          'durationMinutes': getParameter<int>(data, 'durationMinutes'),
          'isGroupChat': getParameter<bool>(data, 'isGroupChat'),
          'groupRef': getParameter<DocumentReference>(data, 'groupRef'),
        },
      ),
  'hiveChatDetails': (data) async => ParameterData(
        allParams: {
          'groupRef': await getDocumentParameter<HiveChatRecord>(
              data, 'groupRef', HiveChatRecord.fromSnapshot),
          'chatImage': getParameter<String>(data, 'chatImage'),
        },
      ),
  'createBuzz': (data) async => ParameterData(
        allParams: {
          'groupRef': getParameter<DocumentReference>(data, 'groupRef'),
          'isGroupChat': getParameter<bool>(data, 'isGroupChat'),
        },
      ),
  'createAHive': (data) async => ParameterData(
        allParams: {
          'isGroupChat': getParameter<bool>(data, 'isGroupChat'),
          'groupRef': getParameter<DocumentReference>(data, 'groupRef'),
        },
      ),
  'feed': ParameterData.none(),
  'groupHives': (data) async => ParameterData(
        allParams: {
          'groupRef': getParameter<DocumentReference>(data, 'groupRef'),
        },
      ),
  'groupBuzz': (data) async => ParameterData(
        allParams: {
          'groupRef': getParameter<DocumentReference>(data, 'groupRef'),
        },
      ),
};

Map<String, dynamic> getInitialParameterData(Map<String, dynamic> data) {
  try {
    final parameterDataStr = data['parameterData'];
    if (parameterDataStr == null ||
        parameterDataStr is! String ||
        parameterDataStr.isEmpty) {
      return {};
    }
    return jsonDecode(parameterDataStr) as Map<String, dynamic>;
  } catch (e) {
    print('Error parsing parameter data: $e');
    return {};
  }
}
