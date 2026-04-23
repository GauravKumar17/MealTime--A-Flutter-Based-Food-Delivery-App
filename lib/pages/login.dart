import 'package:flutter/material.dart';
import 'package:mealtime/pages/bottom_nav.dart';
import 'package:mealtime/pages/forgot_password.dart';
import 'package:mealtime/pages/signup.dart';
import 'package:mealtime/widgets/widget_suport.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  final _formkey= GlobalKey<FormState>();
  String email = "", password = "";

  TextEditingController  userEmailController = new TextEditingController();
  TextEditingController  userPasswordController = new TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: SafeArea(
        child: Container(
          child: Stack(
            children: [
              Container(
                height: MediaQuery.of(context).size.height/2.5,
                width: MediaQuery.of(context).size.width,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors:[
                      Color(0xFFff5c30),
                      Color(0xFFe74b1a),
                    ]
                  ),
                ),
              ),
              Container(
                margin: EdgeInsets.only(top:MediaQuery.of(context).size.height/3),
                padding: EdgeInsets.only(right: 10,left: 10),
                height: MediaQuery.of(context).size.height,
                width: MediaQuery.of(context).size.width,
                decoration: BoxDecoration(
                  color:Colors.white,
                  borderRadius: BorderRadius.only(topLeft: Radius.circular(40),topRight: Radius.circular(40)),
                ),
                child: Container(
                  padding: EdgeInsets.only(bottom:30),
                  alignment: Alignment.bottomCenter,
                  child: GestureDetector(
                      onTap:(){
                        Navigator.push(context, MaterialPageRoute(builder: (context) => Signup()));
                      },
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text("Don't have an account?  ",style: AppWidget.MidSizeTextFieldStyle(),),
                          Text("Signup",style: AppWidget.semiBoldTextFieldStyle(),),
                        ],
                      )
                ),
                ),
              ),
              Container(
                margin: EdgeInsets.only(top:10,left:20,right: 20,),
                child: Column(
                  children: [
                    Center(
                      child: Image.asset("images/mealtime3.png",width: 500, fit: BoxFit.contain,),
                    ),
                    SizedBox(height:10),
                    Material(
                      elevation: 5,
                      borderRadius: BorderRadius.circular(20),
                      child: Container(
                        padding: EdgeInsets.only(left:10,right:10),
                        height: MediaQuery.of(context).size.height/2,
                        width: MediaQuery.of(context).size.width,
                        decoration: BoxDecoration(
                          color:Colors.white,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Form(
                          key: _formkey,
                          child: Column(
                            children: [
                              SizedBox(height: 30,),
                              Text(
                                "Login",
                                style: AppWidget.HeadlineTextFieldStyle(),
                              ),
                              SizedBox(
                                height: 30,
                              ),
                              TextFormField(
                                controller: userEmailController,
                                validator: (value){
                                  if(value == null || value.isEmpty){
                                      return "Please enter a valid email";
                                  }
                                },
                                decoration: InputDecoration(
                                  hintText: "Email",
                                  hintStyle: AppWidget.LightTextFieldStyle(),
                                  prefixIcon: Icon(Icons.email_outlined),
                                ),
                              ),
        
                              SizedBox(height: 30,),
        
                              TextFormField(
                                controller: userPasswordController,
                                validator: (value){
                                  if(value == null || value.isEmpty){
                                    return "Please enter a valid Password";
                                  }
                                },
        
                                decoration: InputDecoration(
                                  hintText: "Password",
                                  hintStyle: AppWidget.LightTextFieldStyle(),
                                  prefixIcon: Icon(Icons.password_outlined),
                                ),
                                obscureText: true,
                              ),
        
                              SizedBox(height: 20,),
                              Container(
                                alignment: Alignment.bottomRight,
                                child: GestureDetector(
                                    onTap:(){
                                      Navigator.push(context, MaterialPageRoute(builder: (context) => ForgotPassword()));
                                    },
                                    child: Text("Forgot Password?",style: AppWidget.LightTextFieldStyle(),))
                              ),
                              SizedBox(height: 20,),
                              ElevatedButton(
                                  onPressed: (){
                                    if(_formkey.currentState!.validate()){
                                      Navigator.push(context, MaterialPageRoute(builder: (context) => BottomNav()));
                                      setState(() {
                                        email = userEmailController.text;
                                        password = userPasswordController.text;
                                      });
                                    };
                                  },
                                  child: Text("Login",style: AppWidget.semiBoldTextFieldStyle(),),
                              ),
        
                            ],
                          )
                        ),
        
                      ),
        
                      ),
                  ],
                ),
              )
            ],
          ),
        ),
      )
    );
  }
}
