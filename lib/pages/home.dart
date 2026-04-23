
import 'package:flutter/material.dart';
import 'package:mealtime/pages/details.dart';
import 'package:mealtime/widgets/widget_suport.dart';


class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  bool iceCream = false, salad = false, burger = false, pizza = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:Container(
        margin:EdgeInsets.only(top:50,left:20),
        child:Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children:[
            //Top Row
            Container(
              margin: EdgeInsets.only(right:10),
              child: Row(

                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Hello Gaurav,",
                     style: AppWidget.boldTextFieldStyle(),
                  ),
                  Container(
                    padding: EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      color:Colors.black,
                      borderRadius: BorderRadius.circular(10)
                    ),
                    child:Icon(Icons.add_shopping_cart_outlined,color: Colors.white, size: 25,)
                  )
                ],
              ),
            ),
            SizedBox(height: 20,),
            Text(
                "Delicious Foods Waiting!",
                style: AppWidget.HeadlineTextFieldStyle(),
              ),
            Text(
                "Discover and Get Great Food",
                style: AppWidget.LightTextFieldStyle(),
              ),

            SizedBox(height: 20,),
            //logos list
            showItems(),
            SizedBox(height: 20,),
            //Horizontal List
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children:[
                  GestureDetector(
                    onTap:(){
                      Navigator.push(context, MaterialPageRoute(builder: (context) => Details()));
                      },
                    child: Container(
                      margin: EdgeInsets.all(4),
                      child: Material(
                        elevation: 5,
                        borderRadius: BorderRadius.circular(20),
                        child: Container(
                          padding: EdgeInsets.all(14),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Image.asset("images/salad2.png",height: 130,width: 130,fit: BoxFit.cover,),
                              Text("Veggie Taco Hash",style: AppWidget.semiBoldTextFieldStyle()),
                              Text("Fresh and Healthy",style: AppWidget.LightTextFieldStyle(),),
                              SizedBox(height:5),
                              Text("\u20B9 199",style:AppWidget.boldTextFieldStyle()),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: 15,),

                  Container(
                    margin: EdgeInsets.all(4),
                    child: Material(
                      elevation: 5,
                      borderRadius: BorderRadius.circular(20),
                      child: Container(
                        padding: EdgeInsets.all(14),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Image.asset("images/salad2.png",height: 130,width: 130,fit: BoxFit.cover,),
                            Text("Veggie Tacco Hash",style: AppWidget.semiBoldTextFieldStyle()),
                            Text("Fresh and Healthy",style: AppWidget.LightTextFieldStyle(),),
                            SizedBox(height:5),
                            Text("\u20B9 199",style: AppWidget.boldTextFieldStyle(),),
                          ],
                        ),
                      ),
                    ),
                  )
                ],
              ),
            ),
            SizedBox(height: 20,),
            //vertical list
            Container(
              margin: EdgeInsets.only(right:10.0),
              child: Material(
                elevation: 5,
                borderRadius: BorderRadius.circular(20),
                child: Container(
                  padding: EdgeInsets.all(10),
                  child: Row(
                    children: [
                      Image.asset("images/salad2.png",height: 120,width: 120,fit:BoxFit.cover),
                      SizedBox(width:10),
                      Column(
                        children: [
                          Container(
                              width: MediaQuery.of(context).size.width/2,
                              child: Text("Mediterranean Chickpea Salad",style: AppWidget.boldTextFieldStyle(),),

                          ),
                          SizedBox(height:5),
                          Container(
                              width: MediaQuery.of(context).size.width/2,
                              child: Text("Honey Goot Cheese",style: AppWidget.LightTextFieldStyle(),),
                          ),
                          SizedBox(height:8),
                          Container(
                              width: MediaQuery.of(context).size.width/2,
                              child: Text("\u20B9 199",style: AppWidget.boldTextFieldStyle(),),
                          ),
                        ],
                      ),

                    ],
                  ),
                ),
              ),
            )


          ],
        )
      )
    );
  }
  //logos list implementation
  Widget showItems(){
  return Container(
            margin: EdgeInsets.only(right:10),
            child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children:[
                  buildItem("images/ice-cream.png", iceCream, (){
                    setState(() {
                      iceCream = true;
                      salad = burger = pizza = false;
                    });
                  }),
                  buildItem("images/salad.png", salad, (){
                    setState(() {
                      salad = true;
                      iceCream = burger = pizza = false;
                    });
                  }),
                  buildItem("images/burger.png", burger, (){
                    setState(() {
                      burger = true;
                      salad = iceCream = pizza = false;
                    });
                  }),
                  buildItem("images/pizza.png", pizza, (){
                    setState(() {
                      pizza = true;
                      salad = burger = iceCream = false;
                    });
                  }),
                ]
              ),
  );
        }
//logos list building
  Widget buildItem(String image, bool isSelected, VoidCallback onTap){
    return GestureDetector(
      onTap:onTap,
      child:Material(
              elevation:5,
              borderRadius: BorderRadius.circular(10),
              child: Container(
                decoration: BoxDecoration(color:isSelected? Colors.black:Colors.white,borderRadius:BorderRadius.circular(10)),
                padding:EdgeInsets.all(8),
                child:Image.asset(image ,height:40,width:40,fit:BoxFit.cover,color:isSelected? Colors.white:Colors.black),
              ),
      )
    );
  }
}
