import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:task_project/UI/Screens/pin_verification_screen.dart';
import 'package:task_project/UI/Screens/sign_up_screen.dart';
import 'package:task_project/UI/widgets/Screen_background.dart';
import 'package:task_project/ UI/Screens/sign_up_screen.dart';

import 'Sign_in_screen.dart';

class ChangePasswordScreen extends StatefulWidget {
  const ChangePasswordScreen({super.key});
  static const String name = '/change-password';

  @override
  State<ChangePasswordScreen> createState() => _ChangePasswordScreenState();
}

class _ChangePasswordScreenState extends State<ChangePasswordScreen> {
  final TextEditingController _passwordTEController = TextEditingController();
  final TextEditingController _confirmPasswordTEController = TextEditingController();

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ScreenBackground(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Column(
                      children: [
                        const SizedBox(height: 120),
                        Text(
                          'Set New Password',
                          style: Theme.of(context).textTheme.titleLarge,
                        ),
                        SizedBox(height: 15),
                        Text(
                          'Minimum length password 8 characters with letters and numbers combination',
                          style: Theme.of(context).textTheme.titleSmall?.copyWith(
                            color: Colors.grey,
                          )                                                                                                                   ,
                        ),
                        SizedBox(height: 15),

                        TextFormField(
                          controller: _passwordTEController,
                          textInputAction: TextInputAction.next,
                          autovalidateMode: AutovalidateMode.onUserInteraction,
                          decoration: InputDecoration(
                            fillColor: Colors.white,
                            filled: true,
                            hintText: 'set new password',
                            contentPadding: EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 8,
                            ),
                            hintStyle: TextStyle(color: Colors.grey),
                            border: OutlineInputBorder(
                              borderSide: BorderSide.none,
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderSide: BorderSide.none,
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderSide: BorderSide.none,
                            ),
                            errorBorder: OutlineInputBorder(
                              borderSide: BorderSide.none,
                            ),
                          ),

                          validator: (String? value) {
                            if (value?.isEmpty ?? true) {
                              return 'Enter a valid email address';
                            }
                            return null;
                          },
                        ),
                        SizedBox(height: 10),
                        TextFormField(
                          controller:_confirmPasswordTEController,
                          textInputAction: TextInputAction.next,
                          autovalidateMode: AutovalidateMode.onUserInteraction,
                          decoration: InputDecoration(
                            fillColor: Colors.white,
                            filled: true,
                            hintText: 'Confirm password',
                            contentPadding: EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 8,
                            ),
                            hintStyle: TextStyle(color: Colors.grey),
                            border: OutlineInputBorder(
                              borderSide: BorderSide.none,
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderSide: BorderSide.none,
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderSide: BorderSide.none,
                            ),
                            errorBorder: OutlineInputBorder(
                              borderSide: BorderSide.none,
                            ),
                          ),

                          validator: (String? value) {
                            if ((value?? '' ) != _passwordTEController.text) {
                              return 'Password does not match';
                            }
                            return null;
                          },
                        ),

                        SizedBox(height: 20),
                        ElevatedButton(
                          onPressed: _onTapSubmitButton,
                          child: Icon(
                            Icons.arrow_circle_right_outlined,
                            size: 25,
                            color: Colors.white,
                          ),
                        ),
                        SizedBox(height: 20),


                        RichText(
                          text: TextSpan(
                            text: "have account? ",
                            style: TextStyle(
                              color: Colors.black,
                              fontWeight: FontWeight.w600,
                              letterSpacing: 0.5,
                            ),
                            children: [
                              TextSpan(
                                text: 'Sign In',
                                style: TextStyle(color: Colors.green),
                                recognizer:
                                TapGestureRecognizer()
                                  ..onTap =  _onTapSignInButton,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _onTapSubmitButton() {
    //if (_formKey.currentState!.validate()) {}
    Navigator.pushNamed(context, PinVerificationScreen.name);
  }



  void _onTapSignInButton() {
    Navigator.pushNamedAndRemoveUntil(context, SignInScreen.name,(predicate)=> false);
  }
  void _onTapForgotPasswordButton() {}

  @override
  void dispose() {
    _passwordTEController.dispose();
    _confirmPasswordTEController.dispose();
    super.dispose();
  }


}


