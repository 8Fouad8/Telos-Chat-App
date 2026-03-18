import 'package:chat_app/Helper/show_snackbar.dart';
import 'package:chat_app/Pages/cubits/login_cubit/login_cubit.dart';
import 'package:chat_app/Pages/landing_page.dart';
import 'package:chat_app/Pages/register_page.dart';
import 'package:chat_app/Widgets/custom_button.dart';
import 'package:chat_app/Widgets/custom_text_form_field.dart';
import 'package:chat_app/constants.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';


class LoginPage extends StatelessWidget {
  LoginPage({super.key});

  static const String id = 'LoginPage';
final TextEditingController passwordController = TextEditingController();
final TextEditingController emailController = TextEditingController();
  
  final GlobalKey<FormState> formkey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<LoginCubit, LoginState>(
      listener: (context, state) {
        if (state is LoginSuccess) {
          showSnackBar(context, "Successful!");
          Navigator.pushNamed(
            context,
            LandingPage.id,
            arguments: emailController.text.trim(),
          );
        } else if (state is LoginError) {
          showSnackBar(context, state.errorMessage);
        }
      },
      builder: (context, state) {
        final bool isLoading = state is LoginLoading;

        return ModalProgressHUD(
          inAsyncCall: isLoading,
          color: kPrimaryColor,
          child: Scaffold(
            backgroundColor: backgroundColor,
            body: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Form(
                key: formkey,
                child: ListView(
                  children: [
                    SizedBox(height: MediaQuery.of(context).size.height * 0.06),
                    Image.asset(
                      kLogo,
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
                            color: kPrimaryColor,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: MediaQuery.of(context).size.height * 0.06),
                    const Row(
                      children: [
                        Text(
                          'Login',
                          style: TextStyle(
                            fontSize: 26,
                            fontWeight: FontWeight.bold,
                            color: kPrimaryColor,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    CustomTextFormField(
                      hintText: "Email",
                      onChanged: (data) {
                        emailController.text = data.trim();
                      },
                    ),
                    const SizedBox(height: 10),
                    CustomTextFormField(
                      controller: passwordController,
                      obscureText: true,
                      hintText: "Password",
                      onChanged: (data) {
                        passwordController.text = data;
                        
                      },
                    ),
                    const SizedBox(height: 30),
                    CustomButton(
                      textButton: "Login",
                      ontap: () async {
                        if (formkey.currentState!.validate()) {
                          BlocProvider.of<LoginCubit>(context).loginUser(
                            emailAddress: emailController.text.trim(),
                            password: passwordController.text,
                          );
                        }
                      },
                    ),
                    const SizedBox(height: 10),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text("Don't have an account?   "),
                        GestureDetector(
                          onTap: () =>
                              Navigator.pushNamed(context, RegisterPage.id),
                          child: const Text(
                            'Register',
                            style: TextStyle(color: kPrimaryColor),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
