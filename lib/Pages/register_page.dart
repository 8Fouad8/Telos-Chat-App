import 'package:chat_app/Helper/show_snackbar.dart';
import 'package:chat_app/Pages/cubits/register_cubit/register_cubit.dart';
import 'package:chat_app/Widgets/custom_button.dart';
import 'package:chat_app/Widgets/custom_text_form_field.dart';
import 'package:chat_app/Widgets/platform_sign_button.dart';
import 'package:chat_app/constants.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';

class RegisterPage extends StatelessWidget {
   RegisterPage({super.key});

  static const String id = 'RegisterPage';

final TextEditingController passwordController = TextEditingController();
final TextEditingController emailController = TextEditingController();

  final GlobalKey<FormState> formkey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<RegisterCubit, RegisterState>(
 listener: (BuildContext context, RegisterState state) { 
if (state is RegisterSuccess) {
          showSnackBar(context, "Successful!");
          Navigator.pop(context);
        } else if (state is RegisterError) {
          showSnackBar(context, state.errorMessage);
        }
       
  },

      builder: (context, state) {
        final bool isLoading = state is RegisterLoading;
        return ModalProgressHUD(
          inAsyncCall: isLoading,
          color: kPrimaryColor,

          child: Scaffold(
            backgroundColor: backgroundColor,
            body: SafeArea(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: Form(
                  key: formkey,
                  child: ListView(
                    children: [
                      SizedBox(
                        height: MediaQuery.of(context).size.height * 0.06,
                      ),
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
                              fontWeight: FontWeight.w800,
                              color: kPrimaryColor,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(
                        height: MediaQuery.of(context).size.height * 0.06,
                      ),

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

                      CustomTextFormField(
                        hintText: "Email",
                        controller: emailController,
                      ),
                      const SizedBox(height: 10),

                      CustomTextFormField(
                        obscureText: true,
                        hintText: "Password",
                        controller: passwordController,
                      ),
                      const SizedBox(height: 30),
                      CustomButton(
                        textButton: "Register",
                        ontap: () async {
                          if (formkey.currentState!.validate()) {
                            await BlocProvider.of<RegisterCubit>(
                              context,
                            ).registerUser(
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
                      PlatformSignButton(),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
