
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:uuid/uuid.dart';
import '../../helper/shared_preference_helper.dart';
import 'firebase_repo.dart';

//State
@immutable
abstract class FirebaseState {}
class FirebaseInitial extends FirebaseState {}
class FirebaseProgress extends FirebaseState {}
class FirebaseSuccess extends FirebaseState {
}
class FirebaseError extends FirebaseState {
  final String errorMessage;
  final bool fromApi;
  FirebaseError({required this.errorMessage,required  this.fromApi});
}
class FirebaseCubit extends Cubit<FirebaseState> {
  final FirebaseRepo _repo;
  FirebaseCubit(this._repo) : super(  FirebaseInitial());
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  final formKey = GlobalKey<FormState>();
  Future<void> initNotifications({required String userId}) async {
    //emitting signInProgress state
    emit(FirebaseProgress());
    SharedPreferences sharedPreferences=Get.find();
    String? FCMToken =await sharedPreferences.getString(SharedPreferenceHelper.fCMToken);
    // await SharedPrefHelper.getSecuredString(SharedPrefKeys.FCMToken);
      print("FireBaseToken:$FCMToken");
      String  deviceUUID  = Uuid().v1();
      if (FCMToken != null) {
        await _repo.pushNotification(
            fcmToken: FCMToken, id: userId, deviceUUID: deviceUUID).then((responseModel) {
          if (responseModel.success) {
            emit(FirebaseSuccess());
          } else {
            emit(FirebaseError(
                errorMessage: responseModel.message, fromApi: true));
          }
        }).catchError((e) {
          emit(FirebaseError(errorMessage: e.toString(), fromApi: false));
        });
      }
  }
  }

