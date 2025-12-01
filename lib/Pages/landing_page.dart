import 'package:chat_app/Models/message.dart';
import 'package:chat_app/Widgets/bubble_chat.dart';
import 'package:chat_app/constants.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class LandingPage extends StatelessWidget {
  const LandingPage({super.key});
  static const String id = 'LandingPage';
  @override
  Widget build(BuildContext context) {
    CollectionReference messages = FirebaseFirestore.instance.collection(
      'messages',
    );
    final String emailAddress =
        ModalRoute.of(context)!.settings.arguments as String;
    ScrollController scrollController = ScrollController();

    TextEditingController controller = TextEditingController();
    return StreamBuilder(
      stream: messages.orderBy('CreatedAt', descending: true).snapshots(),
      builder: (context, snapshot) {
        if (snapshot.hasData) {
          List<Message> messagesList = [];
          for (int i = 0; i < snapshot.data!.docs.length; i++) {
            messagesList.add(Message.fromJson(snapshot.data!.docs[i]));
          }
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
                    child: ListView.builder(
                      reverse: true,
                      controller: scrollController,
                      itemCount: messagesList.length,
                      itemBuilder: (context, index) {
                        return (messagesList[index].emailAddress ==
                                emailAddress)
                            ? BubbleChat(message: messagesList[index])
                            : BubbleChatForSender(message: messagesList[index]);
                      },
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Theme(
                    

                      data: Theme.of(context).copyWith(
                        colorScheme: ThemeData
                            .light()
                            .colorScheme
                            .copyWith(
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
                      
                              messages.add({
                                'message': data,
                                'CreatedAt': DateTime.now(),
                                'id': emailAddress,
                              });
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
                            borderSide: BorderSide(
                              color: kPrimaryColor,
                      
                              width: 2,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        } else {
          return const Center(
            child: CircularProgressIndicator(
              valueColor: AlwaysStoppedAnimation<Color>(kPrimaryColor),
            ),
          );
        }
      },
    );
  }
}
