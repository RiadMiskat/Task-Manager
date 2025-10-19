import 'package:flutter/material.dart';
import 'task_project/UI/utils/AssetPaths.dart';
import 'package:flutter_svg/flutter_svg.dart';


class ScreenBackground extends StatelessWidget {
  const ScreenBackground({super.key, required this.child});

  final Widget child;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Task Manager')),

      body: SafeArea(
        child: Stack(
          children: [
            SvgPicture.asset(
              'AssetsPaths.backgroundSvg',
              fit: BoxFit.cover,
              height: double.maxFinite,
              width: double.maxFinite,
            ),
            SafeArea(child: child),

          ],
        ),
      ),
    );
  }
}
