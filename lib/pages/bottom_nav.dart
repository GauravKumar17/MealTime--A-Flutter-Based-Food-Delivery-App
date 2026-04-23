import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:flutter/material.dart';
import 'package:mealtime/pages/profile.dart';
import 'package:mealtime/pages/wallet.dart';

import 'home.dart';
import 'orders.dart';

class BottomNav extends StatefulWidget {
  const BottomNav({super.key});

  @override
  State<BottomNav> createState() => _BottomNavState();
}

class _BottomNavState extends State<BottomNav> {
  int currentTabIndex = 0;
  late List<Widget>pages;

  @override
  void initState() {
    pages = [Home(),Orders(),Profile(),Wallet()];
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: CurvedNavigationBar(
        index: currentTabIndex,
        backgroundColor: Colors.white,
        color: Colors.black,
          animationDuration: Duration(milliseconds:500 ),
        onTap:(index){
          setState(() {
            currentTabIndex : index;
          });
        },
        items: [
          Icon(Icons.home_outlined,color: Colors.white,),
          Icon(Icons.shopping_cart_outlined,color: Colors.white,),
          Icon(Icons.person_outline,color: Colors.white,),
          Icon(Icons.wallet_outlined,color: Colors.white,),
        ],
      ),
      body: pages[currentTabIndex],
    );
  }
}
