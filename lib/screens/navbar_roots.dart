
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:mobile_app_project/screens/appointment_screen.dart';
import 'package:mobile_app_project/screens/home_screen.dart';
import 'package:mobile_app_project/screens/messages_screen.dart';
import 'package:mobile_app_project/screens/schedule-screen.dart';
import 'package:mobile_app_project/screens/setting_screen.dart';

class NavBarScreen extends StatefulWidget {
  const NavBarScreen({super.key});

  @override
  State<NavBarScreen> createState() => _NavBarScreenState();
}

class _NavBarScreenState extends State<NavBarScreen> {
  int _selectIndex=0;
  final _screen=[
    //home screen
    HomeScreen(),
    // messages screen
    MessagesScreen(),
    //schedule screen
    ScheduleScreen(),
    //setting screen
    SettingScreen(),
  ];
  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      backgroundColor: Colors.white,
      body: _screen[_selectIndex],
      bottomNavigationBar: Container(
        height: 80,
        child: BottomNavigationBar(
          backgroundColor: Colors.white,
          type: BottomNavigationBarType.fixed,
          selectedItemColor: Color(0xFF7165D6),
          unselectedItemColor: Colors.black26,
          selectedLabelStyle: TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.bold,
          ),
          currentIndex: _selectIndex,
          onTap: (index){
            setState((){
              _selectIndex=index;
            });
          },
items: [
  BottomNavigationBarItem(icon:Icon( Icons.home_filled), label: "Home"),
  BottomNavigationBarItem(icon:Icon( CupertinoIcons.chat_bubble_text_fill), label: "Messages"),
  BottomNavigationBarItem(icon:Icon( Icons.calendar_month), label: "Schedule"),
  BottomNavigationBarItem(icon:Icon( Icons.settings), label: "Settings"),
],
        ),
      ),
    );
  }
}
