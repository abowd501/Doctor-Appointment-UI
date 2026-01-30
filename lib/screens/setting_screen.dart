
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class SettingScreen extends StatelessWidget {
  const SettingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
        padding: EdgeInsets.only(top: 50,left: 20,right: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("Settings",style: TextStyle(
            fontWeight: FontWeight.w500,
            fontSize: 30,
          ),),
          SizedBox(height: 20,),
          ListTile(
            leading: CircleAvatar(
              backgroundImage: AssetImage("images/doctor5.jpg"),

            ),
            title: Text("Dr. Doctor Name",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 20),),
            subtitle:  Text("Profile",style: TextStyle(fontWeight: FontWeight.w500,fontSize: 15),),
          ),
          Divider(height: 30,),

          ListTile(

            leading: Container(
              decoration: BoxDecoration(
              //  color: Colors.blue.shade100,
                shape: BoxShape.circle,

              ),
              child: Icon(CupertinoIcons.person,
              size: 35,
                color: Colors.blue,
              ),
            ),
            title: Text(
              "Profile",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,

              ),
            ),
            trailing: Icon(Icons.arrow_forward_ios,

            ),
          ),
          SizedBox(height: 20,),
          ListTile(
            leading: Container(
              decoration: BoxDecoration(
                //color: Colors.purple.shade100,
                shape: BoxShape.circle,


              ),
              child: Icon(Icons.notifications_none_outlined,
                size: 37,
                color: Colors.purple,
              ),
            ),
            title: Text(
              "Notifications ",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,

              ),
            ),
            trailing: Icon(Icons.arrow_forward_ios,),
          ),
          SizedBox(height: 20,),
          ListTile(
            leading: Container(
              decoration: BoxDecoration(
               // color: Colors.indigo.shade100,
                shape: BoxShape.circle,

              ),
              child: Icon(Icons.privacy_tip_outlined,
                size: 35,
                color: Colors.deepPurple,
              ),
            ),
            title: Text(
              "Privacy",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,

              ),
            ),
            trailing: Icon(Icons.arrow_forward_ios,),
          ),
          SizedBox(height: 20,),
          ListTile(
            leading: Container(
              decoration: BoxDecoration(
              //  color: Colors.green.shade100,
                shape: BoxShape.circle,

              ),
              child: Icon(Icons.settings_suggest_outlined,
                size: 40,
                color: Colors.green,
              ),
            ),
            title: Text(
              "General",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,

              ),
            ),
            trailing: Icon(Icons.arrow_forward_ios,),
          ),
          SizedBox(height: 20,),
          ListTile(
            leading: Container(
              decoration: BoxDecoration(
                //color: Colors.orange.shade100,
                shape: BoxShape.circle,

              ),
              child: Icon(Icons.info_outline_rounded,
                size: 35,
                color: Colors.orange,
              ),
            ),
            title: Text(
              "About us",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,

              ),
            ),
            trailing: Icon(Icons.arrow_forward_ios,),
          ),
          Divider(height: 20,),
          ListTile(
            leading: Container(
              decoration: BoxDecoration(
                //color: Colors.redAccent.shade100,
                shape: BoxShape.circle,

              ),
              child: Icon(Icons.login_outlined,
                size: 30,
                color: Colors.redAccent,
              ),
            ),
            title: Text(
              "Log Out",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,

              ),
            ),
            trailing: Icon(Icons.arrow_forward_ios,),
          ),
        ],
      ),
    );
  }
}
