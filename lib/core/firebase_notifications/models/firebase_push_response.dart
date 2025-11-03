class FirebasePushResponse {

  final bool success;
  final String message;

  FirebasePushResponse({
    required this.message,
    required this.success,
  });
  factory FirebasePushResponse.fromJson(Map<String, dynamic> json) {
    bool successVal=(json['status'] != null && json['status']=='success')&&
        json['message']!=null && json['message']['success']!=null;
    return  FirebasePushResponse(
      success:successVal,
      message:successVal?(json['message']['success']).toString()
          :
      (json['message'] != null && json['message']['error']!=null) ? json['message']['error'].toString():'',
    );
  }
}