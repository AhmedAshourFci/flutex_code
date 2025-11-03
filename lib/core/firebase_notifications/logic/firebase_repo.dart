
import 'dart:convert';
import 'dart:io';
import '../../service/api_service.dart';
import '../models/firebase_push_response.dart';


class FirebaseRepo {
  final ApiClient _postService;
  FirebaseRepo(this._postService);
  Future<FirebasePushResponse> pushNotification({required String fcmToken,required String deviceUUID,required String id}) async {
    bool result = false;
      var data = {
        "uuid":  deviceUUID ,
        "user_id":  id,
        "device_token": fcmToken,
        "type": Platform.isAndroid? "android":"ios"
      };
      print("===================================================");
      print('-------TOKENNNN:${data}');
      print("===================================================");
      try{
        final response = await  _postService. request("device/fcm", "POST", data, passHeader: false);
        print("===================================================");
            print('${response.status}  ${response.responseJson}');
        if (response.status) {
          return FirebasePushResponse.fromJson( data );
        } else {
          throw ApiException(errorMessageCode: "defaultErrorMessage");
        }
      } on SocketException catch (_) {
        throw ApiException(errorMessageCode: 'errorCodeNoInternet');
      }
  }
}
class ApiException implements Exception {
  final String errorMessageCode;

  ApiException({required this.errorMessageCode});
  @override
  String toString() => errorMessageCode;
}