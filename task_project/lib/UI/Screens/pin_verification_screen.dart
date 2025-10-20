import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import 'package:task_project/UI/Screens/change_password_screen.dart';
import 'package:task_project/UI/Screens/sign_up_screen.dart';
import 'package:task_project/UI/widgets/Screen_background.dart';
import 'package:task_project/ UI/Screens/sign_up_screen.dart';

import 'Sign_in_screen.dart';

class PinVerificationScreen extends StatefulWidget {
  const PinVerificationScreen({super.key});
  static const String name = '/pin-verification';

  @override
  State<PinVerificationScreen> createState() => _PinVerificationScreenState();
}

class _PinVerificationScreenState extends State<PinVerificationScreen> {
  final TextEditingController _otpTEController = TextEditingController();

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
                          'Pin Verification',
                          style: Theme.of(context).textTheme.titleLarge,
                        ),
                        SizedBox(height: 15),
                        Text(
                          'A 6 digit OTP has been sent to your email address',
                          style: Theme.of(context).textTheme.titleSmall?.copyWith(
                            color: Colors.grey,
                          )                                                                                                                   ,
                        ),
                        SizedBox(height: 15),

                        PinCodeTextField(
                          length: 6,
                          obscureText: false,
                          animationType: AnimationType.fade,
                          pinTheme: PinTheme(
                            shape: PinCodeFieldShape.box,
                            borderRadius: BorderRadius.circular(5),
                            fieldHeight: 50,
                            fieldWidth: 40,
                            activeFillColor: Colors.white,
                          ),
                          animationDuration: Duration(milliseconds: 300),
                          backgroundColor: Colors.transparent,

                          controller: _otpTEController,
                          onCompleted: (v) {
                            print("Completed");
                          },
                         appContext: context,
                        ),

                        SizedBox(height: 20),
                        ElevatedButton(
                          onPressed: _onTapSubmitButton,
                          child: Text('Verify', style: TextStyle(color:Colors.white, fontSize: 15),),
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
   // if (_formKey.currentState!.validate()) {}
     Navigator.pushNamed(context,ChangePasswordScreen.name);

  }



  void _onTapSignInButton() {
    Navigator.pushNamedAndRemoveUntil(context, SignInScreen.name,(predicate)=> false);
  }
  void _onTapForgotPasswordButton() {}

  @override


  void dispose() {
    _otpTEController.dispose();
    super.dispose();
  }


}


