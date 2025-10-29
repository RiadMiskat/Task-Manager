import 'package:flutter/material.dart';
import 'package:task_project/UI/Screens/Sign_in_screen.dart';
import 'package:task_project/UI/Screens/add_new_task_screen.dart';
import 'package:task_project/UI/Screens/change_password_screen.dart';
import 'package:task_project/UI/Screens/pin_verification_screen.dart';
import 'package:task_project/UI/Screens/splash_screen.dart';
import 'package:task_project/UI/Screens/forgot_password_email_screen.dart';
import 'package:task_project/UI/Screens/update_profile_screen.dart';

import 'UI/Screens/main_nav_bar_holder_screen.dart';
import 'UI/Screens/sign_up_screen.dart';
class TaskManaggerApp extends StatelessWidget {
  const TaskManaggerApp({super.key});
  static  GlobalKey<NavigatorState> navigator = GlobalKey<NavigatorState>();

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      navigatorKey: navigator,
        debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorSchemeSeed: Colors.green,

        textTheme: TextTheme(
          titleLarge: TextStyle(
            fontSize: 26,
            fontWeight: FontWeight.w700,

          )
        ),
        inputDecorationTheme: InputDecorationTheme(
          fillColor: Colors.white,
          filled: true,

          contentPadding: EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 8,
          ),
          hintStyle: TextStyle(
            color: Colors.grey,
          ),
          border: OutlineInputBorder(
            borderSide: BorderSide.none,
          ),
          enabledBorder: OutlineInputBorder(
            borderSide: BorderSide.none,
          ),
          focusedBorder: OutlineInputBorder(
            borderSide: BorderSide.none,
          ),
          errorBorder : OutlineInputBorder(
            borderSide: BorderSide.none,
          ),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            fixedSize: Size.fromWidth(double.maxFinite),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(6),
            ),
            padding: EdgeInsets.symmetric(vertical: 12),
            backgroundColor: Colors.green,
          ),
        ),
        textButtonTheme: TextButtonThemeData(
          style : TextButton.styleFrom(
            foregroundColor: Colors.green,
        ),
      ),
      ),

        initialRoute: '/',
        routes: {
         SplashScreen.name : (context) => SplashScreen(),
       SignInScreen.name : (context) => SignInScreen(),
          SignUpScreen.name : (context) => SignUpScreen(),
          ForgotPasswordEmailScreen.name : (context) => ForgotPasswordEmailScreen(),
          PinVerificationScreen.name : (context) => PinVerificationScreen(),
          ChangePasswordScreen.name : (context) => ChangePasswordScreen(),
          MainNavBarHolderScreen.name : (context) => MainNavBarHolderScreen(),
          AddNewTaskScreen.name : (context) => AddNewTaskScreen(),
          UpdateProfileScreen.name : (context) => UpdateProfileScreen(),
    },
    );
  }
}
