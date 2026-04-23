import 'package:flutter/material.dart';
import 'package:mealtime/widgets/widget_suport.dart';
class Details extends StatefulWidget {
  const Details({super.key});

  @override
  State<Details> createState() => _DetailsState();
}

class _DetailsState extends State<Details> {
  int a = 1, total = 199, price = 199;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        margin: EdgeInsets.only(top:50,left: 20,right:20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            //back button
            GestureDetector(
              onTap:(){
                Navigator.pop(context);
              },
              child:Icon(Icons.arrow_back_ios,color: Colors.black,size: 25,),
            ),
            SizedBox(height: 10),
            //image
            Container(

              child: Image.asset("images/salad2.png",height:300,width:300,fit: BoxFit.fill,),
            ),
            SizedBox(height: 20),
            Row(
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                        width: MediaQuery.of(context).size.width/2,
                        child: Text("Mediterranean Chickpea Salad",style: AppWidget.boldTextFieldStyle(), )),
                  ],
                ),
                Spacer(),
                GestureDetector(
                  onTap:(){
                    setState(() {
                      if(a > 1){
                        a--;
                        total = price*a;
                      }
                    });
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      color:Colors.black,
                      borderRadius: BorderRadius.circular(10)
                    ),
                    child: Icon(Icons.remove,color: Colors.white,),
                  ),
                ),
                SizedBox(width:10),
                Text(a.toString(),style: AppWidget.boldTextFieldStyle(),),
                SizedBox(width:10),
                GestureDetector(
                  onTap:(){
                    setState(() {
                      a++;
                      total = price*a;
                    });
                  },
                  child: Container(
                    decoration: BoxDecoration(
                        color:Colors.black,
                        borderRadius: BorderRadius.circular(10)
                    ),
                    child: Icon(Icons.add,color: Colors.white,),
                  ),
                )

              ],
            ),
            SizedBox(height: 10),
            Container(
              child: Text('''Lorem ipsum dolor sit amet, consectetur adipiscing elite sed do eiusmod tempor incididunt ut labore et dolore magna aliqua.''',style: AppWidget.LightTextFieldStyle(),)
            ),
            SizedBox(height: 10),
            Container(
              child:Row(
                children: [
                  Text("Delivery in",style: AppWidget.semiBoldTextFieldStyle(),),
                  SizedBox(width: 20,),
                  Icon(Icons.alarm,color: Colors.black,size: 20,),
                  SizedBox(width: 10,),
                  Text("30 mins",style: AppWidget.semiBoldTextFieldStyle(),),
                ],
              ),
            ),
            Spacer(),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    children: [
                      Text("Total",style: AppWidget.LightTextFieldStyle(),),
                      Text("\u20B9" + total.toString(),style: AppWidget.boldTextFieldStyle(),),
                    ],
                  ),
                  Container(
                    padding: EdgeInsets.all(5),
                    decoration: BoxDecoration(
                      color: Colors.black,
                      borderRadius: BorderRadius.circular(10)

                    ),
                    child:Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Row(
                        children: [
                          Text("Add to cart",style: AppWidget.WhiteTextFieldStyle()),
                          SizedBox(width: 3,),
                          Container(
                            padding: EdgeInsets.all(4),
                            child:Icon(Icons.add_shopping_cart_outlined,color: Colors.white,),
                          ),
                        ],
                      ),
                    )
                  ),
                ],
              ),
            )







          ],
        )

      ),
    );
  }
}
