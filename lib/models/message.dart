import 'package:chat_app/constans.dart';

class Message {
  Message(this.message, {this.id});
  final String message;
  final String? id;

  factory Message.fromjson(json) {
    return Message(json[kmessage], id: json["id"]);
  }
}
