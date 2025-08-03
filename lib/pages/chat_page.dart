import 'package:chat_app/features/cubits/chat/chat_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../features/cubits/chat/chat_state.dart';
import '../widget/appbar.dart';
import '../widget/chat_bubble.dart';
import '../widget/custom_text_field.dart';

class ChatPage extends StatelessWidget {
  ChatPage({super.key});
  static String id = 'ChatPage';
  // late String textFormFieldMessage;
  final _scrollController = ScrollController();
  bool isLoading = true;
  TextEditingController messageController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    var kMessageId = ModalRoute.of(context)!.settings.arguments as String?;
    return Container(
      height: double.infinity,
      width: double.infinity,
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: AssetImage(
            'assets/images/background.png',
          ),
          fit: BoxFit.fill,
        ),
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: appBar(),
        body: Column(
          children: [
            Expanded(
              child: BlocBuilder<ChatCubit, ChatState>(
                builder: (context, state) {
                  var messagesList =
                      BlocProvider.of<ChatCubit>(context).messagesList;
                  return ListView.builder(
                    reverse: true,
                    controller: _scrollController,
                    physics: const BouncingScrollPhysics(),
                    itemCount: messagesList.length,
                    itemBuilder: (context, index) =>
                        messagesList[index].id == kMessageId
                            ? ChatBubble(
                                message: messagesList[index],
                                isFriend: false,
                              )
                            : ChatBubble(
                                message: messagesList[index],
                                isFriend: true,
                              ),
                  );
                },
              ),
            ),
            CustomTextField(
                messages: BlocProvider.of<ChatCubit>(context).messages,
                messageController: messageController,
                email: kMessageId,
                scrollController: _scrollController)
          ],
        ),
      ),
    );
  }
}
