import 'dart:async';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '/backend/backend.dart';

import '/auth/base_auth_user_provider.dart';

import '/backend/push_notifications/push_notifications_handler.dart'
    show PushNotificationsHandler;
import '/flutter_flow/flutter_flow_util.dart';

import '/index.dart';
import 'package:lock_orientation_library_opafp4/index.dart'
    as $lock_orientation_library_opafp4;

export 'package:go_router/go_router.dart';
export 'serialization_util.dart';

const kTransitionInfoKey = '__transition_info__';

GlobalKey<NavigatorState> appNavigatorKey = GlobalKey<NavigatorState>();

class AppStateNotifier extends ChangeNotifier {
  AppStateNotifier._();

  static AppStateNotifier? _instance;
  static AppStateNotifier get instance => _instance ??= AppStateNotifier._();

  BaseAuthUser? initialUser;
  BaseAuthUser? user;
  bool showSplashImage = true;
  String? _redirectLocation;

  /// Determines whether the app will refresh and build again when a sign
  /// in or sign out happens. This is useful when the app is launched or
  /// on an unexpected logout. However, this must be turned off when we
  /// intend to sign in/out and then navigate or perform any actions after.
  /// Otherwise, this will trigger a refresh and interrupt the action(s).
  bool notifyOnAuthChange = true;

  bool get loading => user == null || showSplashImage;
  bool get loggedIn => user?.loggedIn ?? false;
  bool get initiallyLoggedIn => initialUser?.loggedIn ?? false;
  bool get shouldRedirect => loggedIn && _redirectLocation != null;

  String getRedirectLocation() => _redirectLocation!;
  bool hasRedirect() => _redirectLocation != null;
  void setRedirectLocationIfUnset(String loc) => _redirectLocation ??= loc;
  void clearRedirectLocation() => _redirectLocation = null;

  /// Mark as not needing to notify on a sign in / out when we intend
  /// to perform subsequent actions (such as navigation) afterwards.
  void updateNotifyOnAuthChange(bool notify) => notifyOnAuthChange = notify;

  void update(BaseAuthUser newUser) {
    final shouldUpdate =
        user?.uid == null || newUser.uid == null || user?.uid != newUser.uid;
    initialUser ??= newUser;
    user = newUser;
    // Refresh the app on auth change unless explicitly marked otherwise.
    // No need to update unless the user has changed.
    if (notifyOnAuthChange && shouldUpdate) {
      notifyListeners();
    }
    // Once again mark the notifier as needing to update on auth change
    // (in order to catch sign in / out events).
    updateNotifyOnAuthChange(true);
  }

  void stopShowingSplashImage() {
    showSplashImage = false;
    notifyListeners();
  }
}

GoRouter createRouter(AppStateNotifier appStateNotifier) {
  $lock_orientation_library_opafp4.initializeRoutes(
    homePageWidgetName: 'lock_orientation_library_opafp4.HomePage',
  );

  return GoRouter(
    initialLocation: '/',
    debugLogDiagnostics: true,
    refreshListenable: appStateNotifier,
    navigatorKey: appNavigatorKey,
    errorBuilder: (context, state) =>
        appStateNotifier.loggedIn ? HomeCopyWidget() : StartPageWidget(),
    routes: [
      FFRoute(
        name: '_initialize',
        path: '/',
        builder: (context, _) =>
            appStateNotifier.loggedIn ? HomeCopyWidget() : StartPageWidget(),
      ),
      FFRoute(
        name: StartPageWidget.routeName,
        path: StartPageWidget.routePath,
        builder: (context, params) => StartPageWidget(),
      ),
      FFRoute(
        name: EditBusinessHoursWidget.routeName,
        path: EditBusinessHoursWidget.routePath,
        builder: (context, params) => EditBusinessHoursWidget(),
      ),
      FFRoute(
        name: ForgotPasswordWidget.routeName,
        path: ForgotPasswordWidget.routePath,
        builder: (context, params) => ForgotPasswordWidget(),
      ),
      FFRoute(
        name: CBusinessDescriptionWidget.routeName,
        path: CBusinessDescriptionWidget.routePath,
        builder: (context, params) => CBusinessDescriptionWidget(),
      ),
      FFRoute(
        name: GHowDoesThisLookWidget.routeName,
        path: GHowDoesThisLookWidget.routePath,
        builder: (context, params) => GHowDoesThisLookWidget(
          photos: params.getParam<String>(
            'photos',
            ParamType.String,
            isList: true,
          ),
        ),
      ),
      FFRoute(
        name: A1CreateBusinessAccountWidget.routeName,
        path: A1CreateBusinessAccountWidget.routePath,
        builder: (context, params) => A1CreateBusinessAccountWidget(),
      ),
      FFRoute(
        name: DBusinessHoursWidget.routeName,
        path: DBusinessHoursWidget.routePath,
        builder: (context, params) => DBusinessHoursWidget(),
      ),
      FFRoute(
        name: BBusinessLocationWidget.routeName,
        path: BBusinessLocationWidget.routePath,
        builder: (context, params) => BBusinessLocationWidget(),
      ),
      FFRoute(
        name: UserInfoWidget.routeName,
        path: UserInfoWidget.routePath,
        builder: (context, params) => UserInfoWidget(
          fullName: params.getParam(
            'fullName',
            ParamType.String,
          ),
          username: params.getParam(
            'username',
            ParamType.String,
          ),
          location: params.getParam(
            'location',
            ParamType.String,
          ),
          existingUsernames: params.getParam(
            'existingUsernames',
            ParamType.DocumentReference,
            isList: false,
            collectionNamePath: ['usernames'],
          ),
        ),
      ),
      FFRoute(
        name: LoginPageWidget.routeName,
        path: LoginPageWidget.routePath,
        builder: (context, params) => LoginPageWidget(),
      ),
      FFRoute(
        name: CreateAccountWidget.routeName,
        path: CreateAccountWidget.routePath,
        builder: (context, params) => CreateAccountWidget(),
      ),
      FFRoute(
        name: HAudienceAndAtomosphereWidget.routeName,
        path: HAudienceAndAtomosphereWidget.routePath,
        builder: (context, params) => HAudienceAndAtomosphereWidget(),
      ),
      FFRoute(
        name: AdminPageReportedContentWidget.routeName,
        path: AdminPageReportedContentWidget.routePath,
        builder: (context, params) => AdminPageReportedContentWidget(),
      ),
      FFRoute(
        name: MessengerWidget.routeName,
        path: MessengerWidget.routePath,
        asyncParams: {
          'chatDocs': getDoc(['chat'], ChatRecord.fromSnapshot),
        },
        builder: (context, params) => MessengerWidget(
          chatDocs: params.getParam(
            'chatDocs',
            ParamType.Document,
          ),
        ),
      ),
      FFRoute(
        name: CreateGroupWidget.routeName,
        path: CreateGroupWidget.routePath,
        builder: (context, params) => CreateGroupWidget(
          groupMembers: params.getParam<DocumentReference>(
            'groupMembers',
            ParamType.DocumentReference,
            isList: true,
            collectionNamePath: ['users'],
          ),
        ),
      ),
      FFRoute(
        name: AddChatWidget.routeName,
        path: AddChatWidget.routePath,
        builder: (context, params) => AddChatWidget(),
      ),
      FFRoute(
        name: E1TellUsAboutYourBusinessWidget.routeName,
        path: E1TellUsAboutYourBusinessWidget.routePath,
        builder: (context, params) => E1TellUsAboutYourBusinessWidget(),
      ),
      FFRoute(
        name: F1AddPhotosWidget.routeName,
        path: F1AddPhotosWidget.routePath,
        builder: (context, params) => F1AddPhotosWidget(),
      ),
      FFRoute(
        name: DetailHiveWidget.routeName,
        path: DetailHiveWidget.routePath,
        builder: (context, params) => DetailHiveWidget(
          hiveRef: params.getParam(
            'hiveRef',
            ParamType.DocumentReference,
            isList: false,
            collectionNamePath: ['hives'],
          ),
        ),
      ),
      FFRoute(
        name: HiverMapSearchPageWidget.routeName,
        path: HiverMapSearchPageWidget.routePath,
        builder: (context, params) => HiverMapSearchPageWidget(),
      ),
      FFRoute(
        name: A2BusinessContactWidget.routeName,
        path: A2BusinessContactWidget.routePath,
        builder: (context, params) => A2BusinessContactWidget(),
      ),
      FFRoute(
        name: EditHiveWidget.routeName,
        path: EditHiveWidget.routePath,
        builder: (context, params) => EditHiveWidget(
          hiveReference: params.getParam(
            'hiveReference',
            ParamType.DocumentReference,
            isList: false,
            collectionNamePath: ['hives'],
          ),
        ),
      ),
      FFRoute(
        name: EditPersonalProfileWidget.routeName,
        path: EditPersonalProfileWidget.routePath,
        requireAuth: true,
        builder: (context, params) => EditPersonalProfileWidget(
          photoUrl: params.getParam(
            'photoUrl',
            ParamType.String,
          ),
          name: params.getParam(
            'name',
            ParamType.String,
          ),
          displayName: params.getParam(
            'displayName',
            ParamType.String,
          ),
          bio: params.getParam(
            'bio',
            ParamType.String,
          ),
          location: params.getParam(
            'location',
            ParamType.String,
          ),
        ),
      ),
      FFRoute(
        name: BusinessSettingsWidget.routeName,
        path: BusinessSettingsWidget.routePath,
        requireAuth: true,
        builder: (context, params) => BusinessSettingsWidget(),
      ),
      FFRoute(
        name: EditBusinessProfileWidget.routeName,
        path: EditBusinessProfileWidget.routePath,
        builder: (context, params) => EditBusinessProfileWidget(),
      ),
      FFRoute(
        name: SettingsWidget.routeName,
        path: SettingsWidget.routePath,
        requireAuth: true,
        builder: (context, params) => SettingsWidget(),
      ),
      FFRoute(
        name: PassionPageWidget.routeName,
        path: PassionPageWidget.routePath,
        builder: (context, params) => PassionPageWidget(),
      ),
      FFRoute(
        name: HiveAttendeesListWidget.routeName,
        path: HiveAttendeesListWidget.routePath,
        asyncParams: {
          'hiveRSVP': getDocList(['users'], UsersRecord.fromSnapshot),
        },
        builder: (context, params) => HiveAttendeesListWidget(
          hiveRSVP: params.getParam<UsersRecord>(
            'hiveRSVP',
            ParamType.Document,
            isList: true,
          ),
        ),
      ),
      FFRoute(
        name: MessagesWidget.routeName,
        path: MessagesWidget.routePath,
        builder: (context, params) => MessagesWidget(),
      ),
      FFRoute(
        name: InterestsWidget.routeName,
        path: InterestsWidget.routePath,
        builder: (context, params) => InterestsWidget(
          fullName: params.getParam(
            'fullName',
            ParamType.String,
          ),
          userName: params.getParam(
            'userName',
            ParamType.String,
          ),
          location: params.getParam(
            'location',
            ParamType.String,
          ),
          birthday: params.getParam(
            'birthday',
            ParamType.DateTime,
          ),
          gender: params.getParam(
            'gender',
            ParamType.String,
          ),
          phone: params.getParam(
            'phone',
            ParamType.String,
          ),
          existingUsernames: params.getParam(
            'existingUsernames',
            ParamType.DocumentReference,
            isList: false,
            collectionNamePath: ['usernames'],
          ),
        ),
      ),
      FFRoute(
        name: IWelcomeBusinessWidget.routeName,
        path: IWelcomeBusinessWidget.routePath,
        builder: (context, params) => IWelcomeBusinessWidget(),
      ),
      FFRoute(
        name: SignupWidget.routeName,
        path: SignupWidget.routePath,
        builder: (context, params) => SignupWidget(
          fullName: params.getParam(
            'fullName',
            ParamType.String,
          ),
          userName: params.getParam(
            'userName',
            ParamType.String,
          ),
          location: params.getParam(
            'location',
            ParamType.String,
          ),
          birthday: params.getParam(
            'birthday',
            ParamType.DateTime,
          ),
          gender: params.getParam(
            'gender',
            ParamType.String,
          ),
          phone: params.getParam(
            'phone',
            ParamType.String,
          ),
          interests: params.getParam<String>(
            'interests',
            ParamType.String,
            isList: true,
          ),
          existingUsernames: params.getParam(
            'existingUsernames',
            ParamType.DocumentReference,
            isList: false,
            collectionNamePath: ['usernames'],
          ),
          isBusiness: params.getParam(
            'isBusiness',
            ParamType.bool,
          ),
        ),
      ),
      FFRoute(
        name: DetailBuzzWidget.routeName,
        path: DetailBuzzWidget.routePath,
        builder: (context, params) => DetailBuzzWidget(
          buzzRef: params.getParam(
            'buzzRef',
            ParamType.DocumentReference,
            isList: false,
            collectionNamePath: ['feed'],
          ),
        ),
      ),
      FFRoute(
        name: InvitationWidget.routeName,
        path: InvitationWidget.routePath,
        builder: (context, params) => InvitationWidget(),
      ),
      FFRoute(
        name: ExploreWidget.routeName,
        path: ExploreWidget.routePath,
        requireAuth: true,
        builder: (context, params) => ExploreWidget(),
      ),
      FFRoute(
        name: AuthBusinessProfileWidget.routeName,
        path: AuthBusinessProfileWidget.routePath,
        builder: (context, params) => AuthBusinessProfileWidget(),
      ),
      FFRoute(
        name: BusinessProfileWidget.routeName,
        path: BusinessProfileWidget.routePath,
        builder: (context, params) => BusinessProfileWidget(
          businessUserReference: params.getParam(
            'businessUserReference',
            ParamType.DocumentReference,
            isList: false,
            collectionNamePath: ['users'],
          ),
        ),
      ),
      FFRoute(
        name: HomeWidget.routeName,
        path: HomeWidget.routePath,
        requireAuth: true,
        builder: (context, params) => HomeWidget(),
      ),
      FFRoute(
        name: HistoryWidget.routeName,
        path: HistoryWidget.routePath,
        builder: (context, params) => HistoryWidget(),
      ),
      FFRoute(
        name: MediaSelectWidget.routeName,
        path: MediaSelectWidget.routePath,
        builder: (context, params) => MediaSelectWidget(
          images: params.getParam<String>(
            'images',
            ParamType.String,
            isList: true,
          ),
          isGroupChat: params.getParam(
            'isGroupChat',
            ParamType.bool,
          ),
          groupRef: params.getParam(
            'groupRef',
            ParamType.DocumentReference,
            isList: false,
            collectionNamePath: ['hiveChat'],
          ),
          groupMembers: params.getParam<DocumentReference>(
            'groupMembers',
            ParamType.DocumentReference,
            isList: true,
            collectionNamePath: ['users'],
          ),
        ),
      ),
      FFRoute(
        name: HiveMessengerWidget.routeName,
        path: HiveMessengerWidget.routePath,
        asyncParams: {
          'hiveRef': getDoc(['hiveChat'], HiveChatRecord.fromSnapshot),
        },
        builder: (context, params) => HiveMessengerWidget(
          hiveRef: params.getParam(
            'hiveRef',
            ParamType.Document,
          ),
        ),
      ),
      FFRoute(
        name: CalendarWidget.routeName,
        path: CalendarWidget.routePath,
        builder: (context, params) => CalendarWidget(),
      ),
      FFRoute(
        name: HomeCopyWidget.routeName,
        path: HomeCopyWidget.routePath,
        requireAuth: true,
        builder: (context, params) => HomeCopyWidget(),
      ),
      FFRoute(
        name: ShareBuzzWidget.routeName,
        path: ShareBuzzWidget.routePath,
        builder: (context, params) => ShareBuzzWidget(
          hiveRef: params.getParam(
            'hiveRef',
            ParamType.DocumentReference,
            isList: false,
            collectionNamePath: ['hives'],
          ),
        ),
      ),
      FFRoute(
        name: EditBuzzWidget.routeName,
        path: EditBuzzWidget.routePath,
        builder: (context, params) => EditBuzzWidget(
          buzzRef: params.getParam(
            'buzzRef',
            ParamType.DocumentReference,
            isList: false,
            collectionNamePath: ['feed'],
          ),
          hiveRef: params.getParam(
            'hiveRef',
            ParamType.DocumentReference,
            isList: false,
            collectionNamePath: ['hives'],
          ),
        ),
      ),
      FFRoute(
        name: ProfilePageWidget.routeName,
        path: ProfilePageWidget.routePath,
        requireAuth: true,
        builder: (context, params) => ProfilePageWidget(
          userRefPassed: params.getParam(
            'userRefPassed',
            ParamType.DocumentReference,
            isList: false,
            collectionNamePath: ['users'],
          ),
        ),
      ),
      FFRoute(
        name: DetailHivePreviewWidget.routeName,
        path: DetailHivePreviewWidget.routePath,
        builder: (context, params) => DetailHivePreviewWidget(
          hiveTitle: params.getParam(
            'hiveTitle',
            ParamType.String,
          ),
          hiveDescription: params.getParam(
            'hiveDescription',
            ParamType.String,
          ),
          city: params.getParam(
            'city',
            ParamType.String,
          ),
          isProtected: params.getParam(
            'isProtected',
            ParamType.bool,
          ),
          hiveLocation: params.getParam(
            'hiveLocation',
            ParamType.LatLng,
          ),
          isPrivate: params.getParam(
            'isPrivate',
            ParamType.bool,
          ),
          customLocation: params.getParam(
            'customLocation',
            ParamType.String,
          ),
          isCustomLocation: params.getParam(
            'isCustomLocation',
            ParamType.bool,
          ),
          privateHiveList: params.getParam<DocumentReference>(
            'privateHiveList',
            ParamType.DocumentReference,
            isList: true,
            collectionNamePath: ['users'],
          ),
          visibility: params.getParam(
            'visibility',
            ParamType.String,
          ),
          hivePhotos: params.getParam<String>(
            'hivePhotos',
            ParamType.String,
            isList: true,
          ),
          formattedAddress: params.getParam(
            'formattedAddress',
            ParamType.String,
          ),
          state: params.getParam(
            'state',
            ParamType.String,
          ),
          startDateTime: params.getParam(
            'startDateTime',
            ParamType.DateTime,
          ),
          endDateTime: params.getParam(
            'endDateTime',
            ParamType.DateTime,
          ),
          isMultiDay: params.getParam(
            'isMultiDay',
            ParamType.bool,
          ),
          hiveType: params.getParam(
            'hiveType',
            ParamType.String,
          ),
          linkInfo: params.getParam<String>(
            'linkInfo',
            ParamType.String,
            isList: true,
          ),
          isRecurring: params.getParam(
            'isRecurring',
            ParamType.bool,
          ),
          recurs: params.getParam(
            'recurs',
            ParamType.String,
          ),
          recursOn: params.getParam(
            'recursOn',
            ParamType.String,
          ),
          durationHours: params.getParam(
            'durationHours',
            ParamType.int,
          ),
          durationMinutes: params.getParam(
            'durationMinutes',
            ParamType.int,
          ),
          isGroupChat: params.getParam(
            'isGroupChat',
            ParamType.bool,
          ),
          groupRef: params.getParam(
            'groupRef',
            ParamType.DocumentReference,
            isList: false,
            collectionNamePath: ['hiveChat'],
          ),
          privateGroupList: params.getParam<DocumentReference>(
            'privateGroupList',
            ParamType.DocumentReference,
            isList: true,
            collectionNamePath: ['hiveChat'],
          ),
        ),
      ),
      FFRoute(
        name: HiveChatDetailsWidget.routeName,
        path: HiveChatDetailsWidget.routePath,
        asyncParams: {
          'groupRef': getDoc(['hiveChat'], HiveChatRecord.fromSnapshot),
        },
        builder: (context, params) => HiveChatDetailsWidget(
          groupRef: params.getParam(
            'groupRef',
            ParamType.Document,
          ),
          chatImage: params.getParam(
            'chatImage',
            ParamType.String,
          ),
        ),
      ),
      FFRoute(
        name: CreateBuzzWidget.routeName,
        path: CreateBuzzWidget.routePath,
        builder: (context, params) => CreateBuzzWidget(
          groupRef: params.getParam(
            'groupRef',
            ParamType.DocumentReference,
            isList: false,
            collectionNamePath: ['hiveChat'],
          ),
          isGroupChat: params.getParam(
            'isGroupChat',
            ParamType.bool,
          ),
          groupMembers: params.getParam<DocumentReference>(
            'groupMembers',
            ParamType.DocumentReference,
            isList: true,
            collectionNamePath: ['users'],
          ),
        ),
      ),
      FFRoute(
        name: CreateAHiveWidget.routeName,
        path: CreateAHiveWidget.routePath,
        builder: (context, params) => CreateAHiveWidget(
          photos: params.getParam<String>(
            'photos',
            ParamType.String,
            isList: true,
          ),
          isGroupChat: params.getParam(
            'isGroupChat',
            ParamType.bool,
          ),
          groupRef: params.getParam(
            'groupRef',
            ParamType.DocumentReference,
            isList: false,
            collectionNamePath: ['hiveChat'],
          ),
          groupMembers: params.getParam<DocumentReference>(
            'groupMembers',
            ParamType.DocumentReference,
            isList: true,
            collectionNamePath: ['users'],
          ),
        ),
      ),
      FFRoute(
        name: FeedWidget.routeName,
        path: FeedWidget.routePath,
        builder: (context, params) => FeedWidget(),
      ),
      FFRoute(
        name: GroupHivesWidget.routeName,
        path: GroupHivesWidget.routePath,
        builder: (context, params) => GroupHivesWidget(
          groupRef: params.getParam(
            'groupRef',
            ParamType.DocumentReference,
            isList: false,
            collectionNamePath: ['hiveChat'],
          ),
        ),
      ),
      FFRoute(
        name: GroupBuzzWidget.routeName,
        path: GroupBuzzWidget.routePath,
        builder: (context, params) => GroupBuzzWidget(
          groupRef: params.getParam(
            'groupRef',
            ParamType.DocumentReference,
            isList: false,
            collectionNamePath: ['hiveChat'],
          ),
        ),
      ),
      FFRoute(
        name: $lock_orientation_library_opafp4.HomePageWidget.routeName,
        path: $lock_orientation_library_opafp4.HomePageWidget.routePath,
        builder: (context, params) =>
            $lock_orientation_library_opafp4.HomePageWidget(),
      )
    ].map((r) => r.toRoute(appStateNotifier)).toList(),
  );
}

extension NavParamExtensions on Map<String, String?> {
  Map<String, String> get withoutNulls => Map.fromEntries(
        entries
            .where((e) => e.value != null)
            .map((e) => MapEntry(e.key, e.value!)),
      );
}

extension NavigationExtensions on BuildContext {
  void goNamedAuth(
    String name,
    bool mounted, {
    Map<String, String> pathParameters = const <String, String>{},
    Map<String, String> queryParameters = const <String, String>{},
    Object? extra,
    bool ignoreRedirect = false,
  }) =>
      !mounted || GoRouter.of(this).shouldRedirect(ignoreRedirect)
          ? null
          : goNamed(
              name,
              pathParameters: pathParameters,
              queryParameters: queryParameters,
              extra: extra,
            );

  void pushNamedAuth(
    String name,
    bool mounted, {
    Map<String, String> pathParameters = const <String, String>{},
    Map<String, String> queryParameters = const <String, String>{},
    Object? extra,
    bool ignoreRedirect = false,
  }) =>
      !mounted || GoRouter.of(this).shouldRedirect(ignoreRedirect)
          ? null
          : pushNamed(
              name,
              pathParameters: pathParameters,
              queryParameters: queryParameters,
              extra: extra,
            );

  void safePop() {
    // If there is only one route on the stack, navigate to the initial
    // page instead of popping.
    if (canPop()) {
      pop();
    } else {
      go('/');
    }
  }
}

extension GoRouterExtensions on GoRouter {
  AppStateNotifier get appState => AppStateNotifier.instance;
  void prepareAuthEvent([bool ignoreRedirect = false]) =>
      appState.hasRedirect() && !ignoreRedirect
          ? null
          : appState.updateNotifyOnAuthChange(false);
  bool shouldRedirect(bool ignoreRedirect) =>
      !ignoreRedirect && appState.hasRedirect();
  void clearRedirectLocation() => appState.clearRedirectLocation();
  void setRedirectLocationIfUnset(String location) =>
      appState.updateNotifyOnAuthChange(false);
}

extension _GoRouterStateExtensions on GoRouterState {
  Map<String, dynamic> get extraMap =>
      extra != null ? extra as Map<String, dynamic> : {};
  Map<String, dynamic> get allParams => <String, dynamic>{}
    ..addAll(pathParameters)
    ..addAll(uri.queryParameters)
    ..addAll(extraMap);
  TransitionInfo get transitionInfo => extraMap.containsKey(kTransitionInfoKey)
      ? extraMap[kTransitionInfoKey] as TransitionInfo
      : TransitionInfo.appDefault();
}

class FFParameters {
  FFParameters(this.state, [this.asyncParams = const {}]);

  final GoRouterState state;
  final Map<String, Future<dynamic> Function(String)> asyncParams;

  Map<String, dynamic> futureParamValues = {};

  // Parameters are empty if the params map is empty or if the only parameter
  // present is the special extra parameter reserved for the transition info.
  bool get isEmpty =>
      state.allParams.isEmpty ||
      (state.allParams.length == 1 &&
          state.extraMap.containsKey(kTransitionInfoKey));
  bool isAsyncParam(MapEntry<String, dynamic> param) =>
      asyncParams.containsKey(param.key) && param.value is String;
  bool get hasFutures => state.allParams.entries.any(isAsyncParam);
  Future<bool> completeFutures() => Future.wait(
        state.allParams.entries.where(isAsyncParam).map(
          (param) async {
            final doc = await asyncParams[param.key]!(param.value)
                .onError((_, __) => null);
            if (doc != null) {
              futureParamValues[param.key] = doc;
              return true;
            }
            return false;
          },
        ),
      ).onError((_, __) => [false]).then((v) => v.every((e) => e));

  dynamic getParam<T>(
    String paramName,
    ParamType type, {
    bool isList = false,
    List<String>? collectionNamePath,
    StructBuilder<T>? structBuilder,
  }) {
    if (futureParamValues.containsKey(paramName)) {
      return futureParamValues[paramName];
    }
    if (!state.allParams.containsKey(paramName)) {
      return null;
    }
    final param = state.allParams[paramName];
    // Got parameter from `extras`, so just directly return it.
    if (param is! String) {
      return param;
    }
    // Return serialized value.
    return deserializeParam<T>(
      param,
      type,
      isList,
      collectionNamePath: collectionNamePath,
      structBuilder: structBuilder,
    );
  }
}

class FFRoute {
  const FFRoute({
    required this.name,
    required this.path,
    required this.builder,
    this.requireAuth = false,
    this.asyncParams = const {},
    this.routes = const [],
  });

  final String name;
  final String path;
  final bool requireAuth;
  final Map<String, Future<dynamic> Function(String)> asyncParams;
  final Widget Function(BuildContext, FFParameters) builder;
  final List<GoRoute> routes;

  GoRoute toRoute(AppStateNotifier appStateNotifier) => GoRoute(
        name: name,
        path: path,
        redirect: (context, state) {
          if (appStateNotifier.shouldRedirect) {
            final redirectLocation = appStateNotifier.getRedirectLocation();
            appStateNotifier.clearRedirectLocation();
            return redirectLocation;
          }

          if (requireAuth && !appStateNotifier.loggedIn) {
            appStateNotifier.setRedirectLocationIfUnset(state.uri.toString());
            return '/StartPage';
          }
          return null;
        },
        pageBuilder: (context, state) {
          fixStatusBarOniOS16AndBelow(context);
          final ffParams = FFParameters(state, asyncParams);
          final page = ffParams.hasFutures
              ? FutureBuilder(
                  future: ffParams.completeFutures(),
                  builder: (context, _) => builder(context, ffParams),
                )
              : builder(context, ffParams);
          final child = appStateNotifier.loading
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
              : PushNotificationsHandler(child: page);

          final transitionInfo = state.transitionInfo;
          return transitionInfo.hasTransition
              ? CustomTransitionPage(
                  key: state.pageKey,
                  child: child,
                  transitionDuration: transitionInfo.duration,
                  transitionsBuilder:
                      (context, animation, secondaryAnimation, child) =>
                          PageTransition(
                    type: transitionInfo.transitionType,
                    duration: transitionInfo.duration,
                    reverseDuration: transitionInfo.duration,
                    alignment: transitionInfo.alignment,
                    child: child,
                  ).buildTransitions(
                    context,
                    animation,
                    secondaryAnimation,
                    child,
                  ),
                )
              : MaterialPage(key: state.pageKey, child: child);
        },
        routes: routes,
      );
}

class TransitionInfo {
  const TransitionInfo({
    required this.hasTransition,
    this.transitionType = PageTransitionType.fade,
    this.duration = const Duration(milliseconds: 300),
    this.alignment,
  });

  final bool hasTransition;
  final PageTransitionType transitionType;
  final Duration duration;
  final Alignment? alignment;

  static TransitionInfo appDefault() => TransitionInfo(
        hasTransition: true,
        transitionType: PageTransitionType.fade,
        duration: Duration(milliseconds: 0),
      );
}

class RootPageContext {
  const RootPageContext(this.isRootPage, [this.errorRoute]);
  final bool isRootPage;
  final String? errorRoute;

  static bool isInactiveRootPage(BuildContext context) {
    final rootPageContext = context.read<RootPageContext?>();
    final isRootPage = rootPageContext?.isRootPage ?? false;
    final location = GoRouterState.of(context).uri.toString();
    return isRootPage &&
        location != '/' &&
        location != rootPageContext?.errorRoute;
  }

  static Widget wrap(Widget child, {String? errorRoute}) => Provider.value(
        value: RootPageContext(true, errorRoute),
        child: child,
      );
}

extension GoRouterLocationExtension on GoRouter {
  String getCurrentLocation() {
    final RouteMatch lastMatch = routerDelegate.currentConfiguration.last;
    final RouteMatchList matchList = lastMatch is ImperativeRouteMatch
        ? lastMatch.matches
        : routerDelegate.currentConfiguration;
    return matchList.uri.toString();
  }
}
