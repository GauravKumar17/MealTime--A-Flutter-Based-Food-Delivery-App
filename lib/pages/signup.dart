import 'package:flutter/material.dart';
import 'package:mealtime/pages/bottom_nav.dart';
import 'package:mealtime/widgets/widget_suport.dart';

class Signup extends StatefulWidget {
  const Signup({super.key});

  @override
  State<Signup> createState() => _SignupState();
}

class _SignupState extends State<Signup> {
  final _formkey= GlobalKey<FormState>();
  String email = "", password = "", name = "";

  TextEditingController  userNameController =  TextEditingController();
  TextEditingController  userEmailController =  TextEditingController();
  TextEditingController  userPasswordController = TextEditingController();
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
                          Navigator.pop(context);
                        },
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text("Already have an account?  ",style: AppWidget.MidSizeTextFieldStyle(),),
                            Text("Signin",style: AppWidget.semiBoldTextFieldStyle(),),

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
                          height: MediaQuery.of(context).size.height/1.9,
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
                                    "Signup",
                                    style: AppWidget.HeadlineTextFieldStyle(),
                                  ),
                                  SizedBox(
                                    height: 20,
                                  ),
                                  TextFormField(
                                    controller: userNameController,
                                    validator: (value){
                                      if(value == null || value.isEmpty){
                                        return "Please enter your name";
                                      }
                                    },
                                    decoration: InputDecoration(
                                      hintText: "Name",
                                      hintStyle: AppWidget.LightTextFieldStyle(),
                                      prefixIcon: Icon(Icons.person_outline),
                                    ),
                                  ),
                                  SizedBox(
                                    height: 20,
                                  ),
                                  TextFormField(
                                    controller: userEmailController,
                                    validator: (value){
                                      if(value == null || value.isEmpty){
                                        return "Please enter your email";
                                      }
                                    },
                                    decoration: InputDecoration(
                                      hintText: "Email",
                                      hintStyle: AppWidget.LightTextFieldStyle(),
                                      prefixIcon: Icon(Icons.email_outlined),
                                    ),
                                  ),

                                  SizedBox(height: 20,),

                                  TextFormField(
                                    controller: userPasswordController,
                                    validator: (value){
                                      if(value == null || value.isEmpty){
                                        return "Please enter a valid password";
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

                                  ElevatedButton(
                                    onPressed: (){
                                      if(_formkey.currentState!.validate()){
                                        Navigator.push(context, MaterialPageRoute(builder: (context) => BottomNav()));
                                        setState(() {
                                          email = userEmailController.text;
                                          password = userPasswordController.text;
                                          name = userNameController.text;
                                        });
                                      };
                                    },
                                    child: Text("Signup",style: AppWidget.semiBoldTextFieldStyle(),),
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
