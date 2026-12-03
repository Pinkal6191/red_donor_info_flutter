
import 'base_service.dart';

class BaseMessage<T> {
  BaseMessage({
    this.status,
    this.message,
    this.userdata,
  });

  factory BaseMessage.fromJson(JSON json, T? Function(dynamic data) build) {
    return BaseMessage<T>(
      status: json['status'] as int?,
      message: json['message'] as String?,
      userdata: json['userdata'] != null ? build(json['userdata']) : null,
    );
  }

  JSON toJson() {
    return <String, dynamic>{
      'status': status,
      'message': message,
    'userdata': userdata,
    };
  }

  int? status;

  String? message;

  T? userdata;
}
