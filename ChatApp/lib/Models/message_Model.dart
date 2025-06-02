import 'package:chatapp/costants.dart';

class MessageModel {
  final String message;
  final String id;
  MessageModel(this.message, this.id);

  factory MessageModel.fromjson(jsonMessage) {
    return MessageModel(jsonMessage[kMessage],jsonMessage["id"]);
  }
}
