import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:task_project/UI/Screens/Sign_in_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {

  void initState() {
    super.initState();
    _moveToNextScreen();
  }

  Future<void> _moveToNextScreen() async{
    await Future.delayed(Duration(seconds: 2));
    Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => SignInScreen()),
    );


  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Task Manager')),

      body: Stack(
        children: [
          SvgPicture.asset(
            'AsstsPaths.backgroundSvg',
            fit: BoxFit.cover,
            height: double.maxFinite,
            width: double.maxFinite,
          ),

          Align(
            alignment: Alignment.center,
            child: SvgPicture.asset('assets/images/logo.svg'),
          ),
        ],
      ),
    );
  }
}
