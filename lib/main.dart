import 'package:chat_app/Pages/cubits/chat_cubit/chat_cubit.dart';
import 'package:chat_app/Pages/cubits/login_cubit/login_cubit.dart';
import 'package:chat_app/Pages/cubits/register_cubit/register_cubit.dart';
import 'package:chat_app/Pages/landing_page.dart';
import 'package:chat_app/Pages/login_page.dart';
import 'package:chat_app/Pages/register_page.dart';
import 'package:chat_app/simple_bloc_observer.dart';
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'firebase_options.dart';
import 'package:device_preview/device_preview.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
 
 Bloc.observer = SimpleBlocObserver();
  runApp(
    DevicePreview(
      enabled: false,
      builder: (context) => const TelosApp(),
    ),
  );
}

class TelosApp extends StatelessWidget {
  const TelosApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<LoginCubit>(
          create: (context) => LoginCubit(),
        ),
        BlocProvider<RegisterCubit>(
          create: (context) => RegisterCubit(),

        ),
        BlocProvider<ChatCubit>(
          create: (context) => ChatCubit(),
        ),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Telos App',
        // theme: ThemeData(
        //   useMaterial3: false,
        // ),
        routes: {
          LoginPage.id: (context) => LoginPage(),
          RegisterPage.id: (context) =>  RegisterPage(),
          LandingPage.id: (context) => const LandingPage(),
        },
        initialRoute: LoginPage.id,
      ),
    );
  }
}
