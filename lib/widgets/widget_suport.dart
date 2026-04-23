import 'package:flutter/material.dart';

class AppWidget{

  static TextStyle boldTextFieldStyle(){
    return TextStyle(
              color:Colors.black, 
              fontSize:20, 
              fontWeight: FontWeight.bold, 
              fontFamily: "Poppins"
            );
            
  }

  static TextStyle semiBoldTextFieldStyle(){
    return TextStyle(
        color:Colors.black,
        fontSize:17,
        fontWeight: FontWeight.w700,
        fontFamily: "Poppins"
    );

  }

  static TextStyle HeadlineTextFieldStyle(){
    return TextStyle(
              color:Colors.black, 
              fontSize:24, 
              fontWeight: FontWeight.bold, 
              fontFamily: "Poppins"
            );
            
  }

  static TextStyle MidSizeTextFieldStyle(){
    return TextStyle(
        color:Colors.black45,
        fontSize:16,
        fontWeight: FontWeight.w500,
        fontFamily: "Poppins"
    );

  }
  static TextStyle LightTextFieldStyle(){
    return TextStyle(
              color:Colors.black38, 
              fontSize:15, 
              fontWeight: FontWeight.w500, 
              fontFamily: "Poppins"
            );
            
  }
  static TextStyle WhiteTextFieldStyle(){
    return TextStyle(
      color: Colors.white,
      fontSize: 18,
      fontWeight: FontWeight.w700,
      fontFamily: "Poppins"
    );
  }
  
}