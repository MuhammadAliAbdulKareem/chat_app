import '../constants.dart';

class MessageModel {
  final String message;
  final String id;

  const MessageModel({required this.message, required this.id});

  factory MessageModel.fromJson(var jsonData) {
    return MessageModel(message: jsonData[kMessage], id: jsonData['id']);
  }
}
