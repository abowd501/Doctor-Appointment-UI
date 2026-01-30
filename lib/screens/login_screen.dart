import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:mobile_app_project/screens/signup_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool passToggle = true;

  @override
  Widget build(BuildContext context) {
    return  Material(
      color: Colors.white,
      child: SingleChildScrollView(
        child: SafeArea(
          child: Column(
            children: [
              SizedBox(height: 10),
              Padding(
                  padding: EdgeInsets.all(10),
                child: Image.asset("images/doctors.png"),
              ),
              SizedBox(height: 20),
              Padding(
                padding: EdgeInsets.all(12),
                child: TextField(
                  decoration: InputDecoration(
                    border: OutlineInputBorder(),
                    label: Text("Ener User Name"),
                    prefixIcon: Icon(Icons.person),
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsets.all(12),
                child: TextField(
                  obscureText: passToggle,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(),
                    label: Text("Ener Password"),
                    prefixIcon: Icon(Icons.lock),
                    suffixIcon: InkWell(
                      onTap: (){
                        if(passToggle==true){
                          passToggle=false;
                        }else{
                          passToggle=true;
                        }
                        setState((){});
                      },
                      child: passToggle? Icon(CupertinoIcons.eye_slash_fill):Icon(CupertinoIcons.eye_fill),
                    ),
                  ),
                ),
              ),
              SizedBox(height: 20,),
              Padding(
                padding: const EdgeInsets.all(10),
                child: SizedBox(
                  width: double.infinity,
                  child: Material(
                    color: Color(0xFF7165D6),
                    borderRadius: BorderRadius.circular(10),

                    child: InkWell(
                      onTap: (){
                       // Navigator.push(context,MaterialPageRoute(
                        //    builder: (context)=>LoginScreen()
                        //));
                      },
                      child: Center(
                        child: Padding(
                          padding: EdgeInsets.symmetric(vertical: 15,horizontal: 40),
                          child: Text("Log In",style: TextStyle(
                                color: Colors.white,
                              fontSize: 25,
                              fontWeight: FontWeight.bold
                          ),),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text("Don,t any accont",
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w400,
                    color: Colors.black54,
                  ),
                  ),
                  TextButton(onPressed:(){
                    Navigator.push(context,MaterialPageRoute(
                        builder: (context)=>SignUpScreen()));
                  },
                      child: Text("Creat Accont",
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: Colors.blue
                  ),
                  ))
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}
