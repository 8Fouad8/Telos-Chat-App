import 'package:chat_app/Widgets/custom_button.dart';
import 'package:chat_app/Widgets/custom_text_field.dart';
import 'package:chat_app/constants.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class RegisterPage extends StatelessWidget {
  RegisterPage( {super.key});

  static const String id = 'RegisterPage';
    String? emailAddress;
    String? password;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10),
        child: ListView(
          children: [
            SizedBox(height: MediaQuery.of(context).size.height * 0.06),
            Image.asset(
              'assets/images/Telos_Logo.png',
              height: MediaQuery.of(context).size.height * 0.2,
            ),
            const Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Chat App',
                  style: TextStyle(
                    fontSize: 36,
                    fontWeight: FontWeight.bold,
                    fontFamily: "pacifico",
                    color: kPrimaryColor,
                  ),
                ),
              ],
            ),
            SizedBox(height: MediaQuery.of(context).size.height * 0.06),

            Row(
              children: [
                const Text(
                  'Sign Up',
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                    color: kPrimaryColor,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            CustomTextField(hintText: "Username"),
            const SizedBox(height: 10),
            CustomTextField(hintText: "Email", onChanged: (data){
              emailAddress = data;
            },),
            const SizedBox(height: 10),

            CustomTextField(hintText: "Password"
            , onChanged: (data){
              password = data;
            },),
            const SizedBox(height: 30),
            CustomButton(textButton: "Register", ontap: () {

               FirebaseAuth.instance.createUserWithEmailAndPassword(
    email: emailAddress!,
    password: password!,
  );
            }),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text("Already have an account?   "),
                GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: const Text(
                    'Login',
                    style: TextStyle(color: kPrimaryColor),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
