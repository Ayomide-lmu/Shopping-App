import 'package:flutter/material.dart';
import 'package:shopping_app/components/botton_nav_bar.dart';
import 'package:shopping_app/pages/cart_page.dart';
import 'package:shopping_app/pages/shop_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // This selected index id to control the bottom nav bar
  int _selectedIndex = 0;

  // This method will update our selected index
  //When a user clicks on a botton nav bar item
  void navigateBottonNavBar(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  //Pages to display
  final List<Widget> _pages = [
    const ShopPage(), //Shop Page

    const CartPage(), //Cart Page
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: MyBottonNavBar(
        onTabChange: (index) => navigateBottonNavBar(index),
      ),
      backgroundColor: Colors.grey[350],
      body: _pages[_selectedIndex],
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: Builder(
          builder: (context) => IconButton(
            onPressed: () {
              Scaffold.of(context).openDrawer();
            },
            icon: Icon(Icons.menu),
          ),
        ),
      ),
      drawer: Drawer(
        child: Container(
          color: Colors.grey,
          child: Column(
            children: [
              DrawerHeader(
                decoration: BoxDecoration(color: Colors.grey),
                child: Image.asset(
                  "lib/images/newlogo.png",
                  fit: BoxFit.contain,
                  height: 150, // Reduced height for better proportion
                ),
              ),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 25.0),
                child: Divider(color: Colors.grey[300], thickness: 1),
              ),

              const Padding(
                padding: EdgeInsets.only(left: 25.0),
                child: ListTile(
                  leading: Icon(Icons.home, color: Colors.white),
                  title: Text('Home', style: TextStyle(color: Colors.white)),
                ),
              ),

              Padding(
                padding: const EdgeInsets.only(left: 25.0),
                child: ListTile(
                  leading: Icon(Icons.info, color: Colors.white),
                  title: Text('About', style: TextStyle(color: Colors.white)),
                ),
              ),

              const Expanded(
                child: SizedBox(height: 20),
              ), // This pushes the logout to bottom

              const Padding(
                padding: EdgeInsets.only(left: 25.0, bottom: 25.0),
                child: ListTile(
                  leading: Icon(Icons.logout, color: Colors.white),
                  title: Text('Logout', style: TextStyle(color: Colors.white)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
