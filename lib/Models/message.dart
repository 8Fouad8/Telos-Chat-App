 class Message {
   

  String message ; 
  String emailAddress;
   Message({required this.message, required this.emailAddress});
   factory Message.fromJson(jsonData) {
     return Message(
       message: jsonData['message'],
       emailAddress: jsonData['id'],
     );
   }

   
   }

