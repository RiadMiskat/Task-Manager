import 'package:flutter/material.dart';
import 'package:task_project/UI/Screens/Sign_in_screen.dart';
import 'package:task_project/UI/Screens/update_profile_screen.dart';
import 'package:task_project/app.dart';

class TMAppBar extends StatefulWidget implements PreferredSizeWidget {
  const TMAppBar({
    super.key,
  });

  @override
  State<TMAppBar> createState() => _TMAppBarState();
@override
  Size get preferredSize => Size.fromHeight(kToolbarHeight);
}
class _TMAppBarState extends State<TMAppBar> {
  @override

   State<TMAppBar> createState() => _TMAppBarState();

  @override
  // TODO: implement preferredSize
  Size get preferredSize => Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.green,
      title: GestureDetector(
        onTap: _onTapProfileInfo,
        child: Row(
          children: [
            CircleAvatar(),
            SizedBox(width: 6,),
            Expanded(
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Riad Miskat', style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: Colors.white,
                    ), ),
                    Text('mdriad20000@gmail.com', style: TextStyle( fontSize: 12,
                      fontWeight: FontWeight.w400,
                      color: Colors.white,),)


                  ]
              ),
            ),
            IconButton(onPressed: _onTapLogOutButton, icon: Icon(Icons.logout))
          ],
        ),
      ),
    );
  }

  void _onTapLogOutButton(){
         Navigator.pushNamedAndRemoveUntil(context, SignInScreen.name, (predicate) => false);
  }
  void _onTapProfileInfo(){
    if (ModalRoute.of(context)!.settings.name == UpdateProfileScreen.name){
      return;
    }
    Navigator.pushNamed(context, UpdateProfileScreen.name);
  }
}
