import 'package:bloc/bloc.dart';
import 'package:chat_app/Models/message.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:meta/meta.dart';

part 'chat_state.dart';

class ChatCubit extends Cubit<ChatState> {
  ChatCubit() : super(ChatInitial());
  List<Message> messagesList = []; 
  CollectionReference messages = FirebaseFirestore.instance.collection(
    'messages',
  );
  void sendMessage({required String emailAddress, required String message}) {
    messages.add({
      'message': message,
      'CreatedAt': DateTime.now(),
      'id': emailAddress,
    });
  }
  void getMessages() {
    messages.orderBy('CreatedAt', descending: true).snapshots().listen((event) {
      messagesList.clear(); 
      for (int i = 0; i < event.docs.length; i++) {
        messagesList.add(Message.fromJson(event.docs[i]));
      }
    //  messagesList.addAll(messagesList);
      emit(ChatSuccess(messagesList: [...messagesList]));
      }
    ); 
  }
}
