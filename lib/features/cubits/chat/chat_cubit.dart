import 'package:chat_app/models/message.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../constants.dart';
import 'chat_state.dart';

class ChatCubit extends Cubit<ChatState> {
  ChatCubit() : super(ChatInitial());
  CollectionReference messages = FirebaseFirestore.instance.collection(
    kMessagesCollection,
  );
  List<MessageModel> messagesList = [];

  Future<void> sendMessage(
      {required String message, required String email}) async {
    emit(ChatInitial());

    await messages.add({
      kMessage: message,
      kCreatedAt: DateTime.now(),
      kMessageId: email,
    });
    await fetchMessages();
  }

  Future<void> fetchMessages() async {
    emit(ChatInitial());

    QuerySnapshot querySnapshot =
        await messages.orderBy(kCreatedAt, descending: true).get();
    messagesList = querySnapshot.docs
        .map((doc) => MessageModel.fromJson(doc.data() as Map<String, dynamic>))
        .toList();
    emit(ChatSuccess());
  }
}
