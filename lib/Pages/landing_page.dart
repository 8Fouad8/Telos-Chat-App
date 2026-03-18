import 'package:chat_app/Models/message.dart';
import 'package:chat_app/Pages/cubits/chat_cubit/chat_cubit.dart';
import 'package:chat_app/Widgets/bubble_chat.dart';
import 'package:chat_app/constants.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LandingPage extends StatelessWidget {
  const LandingPage({super.key});
  static const String id = 'LandingPage';
  @override
  Widget build(BuildContext context) {
    final String emailAddress =
        ModalRoute.of(context)!.settings.arguments as String;
    final ScrollController scrollController = ScrollController();

    final List<Message> messagesList = BlocProvider.of<ChatCubit>(
      context,
    ).messagesList;
    final TextEditingController controller = TextEditingController();
    return Scaffold(
      appBar: AppBar(
        animateColor: false,
        elevation: 0,

        surfaceTintColor: backgroundColor,
        backgroundColor: backgroundColor,
        automaticallyImplyLeading: false,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(kLogo, height: 50),
            Text(
              'Chat',
              style: TextStyle(
                color: kPrimaryColor,

                fontWeight: FontWeight.bold,
                fontSize: 24,
              ),
            ),
            SizedBox(width: 10),
          ],
        ),
      ),
      body: Container(
        color: backgroundColor,
        child: Column(
          children: [
            Expanded(
              child: BlocBuilder<ChatCubit, ChatState>(
                builder: (context, state) {
                  BlocProvider.of<ChatCubit>(context).getMessages();
                  return ListView.builder(
                    reverse: true,
                    controller: scrollController,
                    itemCount: messagesList.length,
                    itemBuilder: (context, index) {
                      return (messagesList[index].emailAddress == emailAddress)
                          ? BubbleChat(message: messagesList[index])
                          : BubbleChatForSender(message: messagesList[index]);
                    },
                  );
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Theme(
                data: Theme.of(context).copyWith(
                  colorScheme: ThemeData.light().colorScheme.copyWith(
                    primary: kPrimaryColor,
                  ),
                ),
                child: TextField(
                  maxLines: 10,
                  minLines: 1,
                  controller: controller,
                  cursorErrorColor: kPrimaryColor,
                  cursorColor: kPrimaryColor,

                  onTapOutside: (event) {
                    FocusManager.instance.primaryFocus!.unfocus();
                  },
                  decoration: InputDecoration(
                    suffixIcon: GestureDetector(
                      onTap: () {
                        String data = controller.text.trim();
                        if (data.isEmpty) {
                          return;
                        }
                        BlocProvider.of<ChatCubit>(context).sendMessage(
                          emailAddress: emailAddress,
                          message: data,
                        );

                        controller.clear();
                        scrollController.animateTo(
                          scrollController.position.minScrollExtent,
                          duration: Duration(milliseconds: 500),
                          curve: Curves.easeOut,
                        );
                      },
                      child: Icon(Icons.send, color: kPrimaryColor),
                    ),
                    filled: true,
                    fillColor: kAccentColor,

                    hintText: 'Type your message here...',
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 10,
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(30),
                      borderSide: BorderSide(color: kPrimaryColor),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(30),
                      borderSide: BorderSide(color: kPrimaryColor, width: 2),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
