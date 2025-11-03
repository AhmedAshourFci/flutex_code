
import 'dart:async';
import 'dart:io';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:get/get.dart';
import 'package:path_provider/path_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../main.dart';
import 'package:http/http.dart' as http;

import '../../helper/shared_preference_helper.dart';
Future<void> firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  debugPrint("Handling a background message: ${message.data}");
}

RemoteMessage? lastMessage;
bool hasLastMessage = false;
DateTime sendMessageTime=DateTime.now();
int UNSEENNOTIFICATIONS=0;
class FirebaseNotifications {
  FirebaseMessaging? _firebaseMessaging;
  FlutterLocalNotificationsPlugin? _notificationsPlugin;
  Future<void> setUpFirebase() async {
    FirebaseMessaging.onBackgroundMessage(firebaseMessagingBackgroundHandler);
    _firebaseMessaging = FirebaseMessaging.instance;
    _firebaseMessaging?.setAutoInitEnabled(true);
    FirebaseMessaging.instance.setForegroundNotificationPresentationOptions(
        alert: true, badge: true, sound: true);
    firebaseCloudMessagingListeners();
    _notificationsPlugin = FlutterLocalNotificationsPlugin();
    _notificationsPlugin
        ?.resolvePlatformSpecificImplementation<
        IOSFlutterLocalNotificationsPlugin>()
        ?.requestPermissions(
      alert: true,
      badge: true,
      sound: true,
    );
    var android = const AndroidInitializationSettings('@mipmap/ic_launcher');
    var ios = const DarwinInitializationSettings(
        defaultPresentBadge: true,
        defaultPresentAlert: true,
        defaultPresentSound: true);
    var initSetting = InitializationSettings(android: android, iOS: ios);
    _notificationsPlugin?.initialize(initSetting);
  }
  Future<void> firebaseCloudMessagingListeners() async {
    iOSPermission();
    print('>>>>>>>>>>>>>>>>>>>>>Get Firebase Token<<<<<<<<<<<<<<<');
    _firebaseMessaging?.getToken().then((token) async{
      print("TOKEN>>> ${token!}");
      SharedPreferences sharedPreferences=Get.find();
      sharedPreferences.setString(SharedPreferenceHelper.fCMToken, token);
    });
    FirebaseMessaging.onMessage.listen((RemoteMessage remoteMessage) {
        debugPrint('on message ${remoteMessage.notification?.body}');
        // NavigationService.navigatorKey.currentContext!.read<NotificationUnseenCubit>().fetchUnseenCount();
      refreshData(remoteMessage);
      if (Platform.isAndroid) {
        showNotification(
          remoteMessage.data,
          remoteMessage.notification!.title!,
          remoteMessage.notification!.body!,
          remoteMessage: remoteMessage,

        );
      }
    });
    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage remoteMessage) {
      if(sendMessageTime!=remoteMessage.sentTime) {
        sendMessageTime=remoteMessage.sentTime??DateTime.now();
        debugPrint('on Opened App ${remoteMessage.sentTime}');
        debugPrint('on Opened App Body ${remoteMessage.data}');
        navigate(remoteMessage);
      }
    });
  }


  navigate(RemoteMessage remoteMessage) {

    try{
      // Get.context!.
      // read<PlayerMainCubit>().changeSelectedIndex(3);

    }catch(e){}

    try{
      // NavigationService.navigatorKey.currentContext!.
      // read<OrgMainCubit>().changeSelectedIndex(3);

    }catch(e){}
  }

  Widget getNavigationPage(RemoteMessage remoteMessage) {
    String? notificationType = remoteMessage.data['type'];
    String? notificationTypeId = remoteMessage.data['type_id'];
    String? conversationId = remoteMessage.data['conversation_id'];

    String? status = remoteMessage.data['status'];
    print('notificationType  >>>>>>:${notificationType}');
    print('notificationTypeId>>>>>>:${notificationTypeId}');
    print('status            >>>>>>:${status}');
    ///request > event
    // switch (notificationType) {
    //   case "request":
    //   case "payment-reminder":
    //     homeEventsKey.currentState?.refreshData(refresh: true);
    //     cupRegisteredTabKey.currentState?.getData(isRefresh: true);
    //     cupTournamentsTabKey.currentState?.getData(isRefresh: true);
    //     break;
    //   case "follow-request":
    //     userProfileKey.currentState?.getUserDetailsData(refresh: true);
    //     followersKey.currentState?.refreshData();
    //     break;
    //   default:
    //     notificationsKey.currentState?.getNotifications(all: true);
    // }
    switch (notificationType) {
    // case "room":

    // case "desk":
    //   if(notificationTypeId!=null) {
    //     return WishlistDetailsScreen(
    //         placeId: int.parse(notificationTypeId), type: BookingType.desk);
    //   }else{
    //     return  BlocProvider<NotificationCubit>(
    //       create: (_) => NotificationCubit(getIt()),
    //       child: NotificationScreen(),
    //     );
    //   }
    // case "request":
    //   if((status=="create" || status=="reminder")&& notificationTypeId!=null) {
    //     return ReservationDetailsScreen(
    //         bookingId: int.parse(notificationTypeId));
    //   }else{
    //     return  BlocProvider<NotificationCubit>(
    //       create: (_) => NotificationCubit(getIt()),
    //       child: NotificationScreen(),
    //     );
    //   }
    // case "conversation":
    //   if(conversationId!=null) {
    //     return MessageScreen(
    //         conversationId: int.parse(conversationId));
    //   }else{
    //     return NotificationScreen();
    //   }
      default:
        return  getNotificationsScreenNavigator();
    }
  }
  void refreshData(RemoteMessage remoteMessage) {
    String? notificationType = remoteMessage.data['type'];
    // String? notificationTypeId = remoteMessage.data['type_id'];
    // String? conversationId = remoteMessage.data['conversation_id'];
    // String? status = remoteMessage.data['status'];
    // print('notificationType  >>>>>>:${notificationType}');
    // print('notificationTypeId>>>>>>:${notificationTypeId}');
    // print('status            >>>>>>:${status}');
    switch (notificationType) {
    case "request":
    // case "payment-reminder":
    //   homeEventsKey.currentState?.refreshData(refresh: true);
    //   cupRegisteredTabKey.currentState?.getData(isRefresh: true);
    //   cupTournamentsTabKey.currentState?.getData(isRefresh: true);
    //   break;
    // case "follow-request":
    //   userProfileKey.currentState?.getUserDetailsData(refresh: true);
    //   // followersKey.currentState?.refreshData();
    // break;
    // default:
    // notificationsKey.currentState?.refreshNotifications();
    }
  }


  getNotificationsScreenNavigator(){
    return Scaffold();
    // MultiBlocProvider(
    //   providers: [
    //     BlocProvider<NotificationsCubit>(
    //       create: (_) => NotificationsCubit(getIt()),
    //     ),
    //   ], child: NotificationsScreen(canBack: true,),
    // );
  }
  Future<String> _downloadAndSaveFile(String url, String fileName) async {
    final directory = await getApplicationDocumentsDirectory();
    final filePath = '${directory.path}/$fileName';
    final response = await http.get(Uri.parse(url));
    final file = File(filePath);
    await file.writeAsBytes(response.bodyBytes);
    return filePath;
  }
  showNotification(Map<String, dynamic> message, String title, String body ,
      {required RemoteMessage remoteMessage}) async {
    debugPrint("Notification Response : $message");
    debugPrint("------>>>>>>>>>>>>> : ${message['image_url']}");

    var bigPictureStyleInformation;
    var bigPicturePath;
    if(message['image_url']!=null){
       bigPicturePath = await _downloadAndSaveFile(message['image_url'], 'bigPicture.jpg');
      bigPictureStyleInformation= BigPictureStyleInformation(
    FilePathAndroidBitmap(bigPicturePath),
    contentTitle: title,
    summaryText: body,
    );
    }


    AndroidNotificationDetails androidDetails =
    AndroidNotificationDetails(
      '12',
      'CHANNEL_SPIDER' 'channel here Description',
      priority: Priority.max,
      channelShowBadge: true,
      playSound: true,
       largeIcon:bigPicturePath!=null?FilePathAndroidBitmap(bigPicturePath):null ,
       styleInformation: bigPictureStyleInformation,
      ticker: 'ticker',
      icon: "@mipmap/ic_launcher",
      enableVibration: true,
      enableLights: true,
      importance: Importance.max,
    );
    var iosDetails =   DarwinNotificationDetails(
      presentBadge: true,
      presentAlert: true,
      presentSound: true,
      // badgeNumber: NavigationService.navigatorKey.currentContext!.read<NotificationUnseenCubit>().state.unseenCount
    );
    var platform =
    NotificationDetails(android: androidDetails, iOS: iosDetails);
    const AndroidInitializationSettings initializationSettingsAndroid =
    AndroidInitializationSettings('app_icon');
    const InitializationSettings initializationSettings =
    InitializationSettings(
      android: initializationSettingsAndroid,
    );
    await _notificationsPlugin?.show(0, title, body, platform, payload: "");
    await _notificationsPlugin?.initialize(initializationSettings,
        onDidReceiveNotificationResponse: (payload) async {
          navigate(remoteMessage);
        });
  }

  void iOSPermission() {
    _firebaseMessaging?.requestPermission(
        alert: true, announcement: true, badge: true, sound: true);
    debugPrint("we do it");
  }
}