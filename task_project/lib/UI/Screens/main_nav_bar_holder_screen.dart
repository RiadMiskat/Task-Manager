import 'package:flutter/material.dart';
import 'package:task_project/UI/Screens/cancllled_task_list_screen.dart';
import 'package:task_project/UI/Screens/new_task_list_screen.dart';
import 'package:task_project/UI/Screens/progress_task_list_screen.dart';


import '../widgets/tm_app_bar.dart';
import 'New_tasklist_screen.dart';


class MainNavBarHolderScreen extends StatefulWidget {
  const MainNavBarHolderScreen({super.key});

  static const String name = '/main-nav-bar-holder';

  @override
  State<MainNavBarHolderScreen> createState() => _MainNavBarHolderScreenState();
}

class _MainNavBarHolderScreenState extends State<MainNavBarHolderScreen> {
  List<Widget> _Screens = [
    NewTaskListScreen(),
    ProgressTaskListScreen(),
    NewTasklistScreen2(),
    CancllledTaskListScreen(),
  ];
  int _selectedIndex = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: TMAppBar(),
      body: _Screens[_selectedIndex],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (int index){
          _selectedIndex = index;
          setState(() {

          });
        },
          destinations: [
            NavigationDestination(icon: Icon(Icons.account_balance_rounded), label:'bank account' ),
            NavigationDestination(icon: Icon(Icons.arrow_circle_right_outlined), label:'progress' ),
            NavigationDestination(icon: Icon(Icons.facebook ), label:'Competed' ),
            NavigationDestination(icon: Icon(Icons.cancel_outlined), label:'Cancle' ),
          ]

      ),
    );
  }
}


