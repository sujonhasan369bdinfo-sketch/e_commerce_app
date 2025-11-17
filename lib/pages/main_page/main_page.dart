import 'package:demo_apps/pages/brands_page/nikepage.dart';
import 'package:demo_apps/pages/home/card_page.dart';
import 'package:demo_apps/pages/home/home_page.dart';
import 'package:demo_apps/pages/home/wishlist_page.dart';
import 'package:demo_apps/routes/route_name.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

GlobalKey<ScaffoldState> keyscaffold = GlobalKey<ScaffoldState>();

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int selecteIndex = 0;
  void onItemTap(int index) {
    setState(() {
      selecteIndex = index;
    });
  }

  List<Widget> all_pages = [HomePage(), WishlistPage(), CardPage(), Nikepage()];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawerScrimColor: Colors.black,
      drawer: _customDrawer(),
      key: keyscaffold,
      body: all_pages[selecteIndex],
      bottomNavigationBar: BottomNavigationBar(
        onTap: onItemTap,
        currentIndex: selecteIndex,
        items: [
          BottomNavigationBarItem(
            icon: SvgPicture.asset(
              'assets/home.svg',
              color: selecteIndex == 0 ? Colors.deepPurpleAccent : Colors.grey,
            ),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: SvgPicture.asset(
              'assets/wishlist.svg',
              color: selecteIndex == 1 ? Colors.deepPurpleAccent : Colors.grey,
            ),
            label: 'Wishlist',
          ),
          BottomNavigationBarItem(
            icon: SvgPicture.asset(
              'assets/Bag.svg',
              color: selecteIndex == 2 ? Colors.deepPurpleAccent : Colors.grey,
            ),
            label: 'Card',
          ),
        ],
      ),
    );
  }

  _customDrawer() {
    return Drawer(
      key: keyscaffold,
      child: ListView(
        children: [
          DrawerHeader(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CircleAvatar(
                  radius: 35,
                  backgroundColor: Color(0xffF5F6FA),
                  child: SvgPicture.asset('assets/menu.svg'),
                ),
                SizedBox(height: 5),
                Row(
                  children: [
                    CircleAvatar(
                      radius: 26,
                      backgroundColor: Color(0xffF5F6FA),
                      child: IconButton(
                        onPressed: () {},
                        icon: Icon(Icons.person),
                      ),
                    ),
                    SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        'Zakaria',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          ListTile(
            leading: IconButton(
              onPressed: () {
                Get.toNamed(RouteName.account_info);
              },
              icon: SvgPicture.asset('assets/Info Circle.svg'),
            ),
            title: Text('Account Information'),
          ),
          ListTile(
            leading: IconButton(
              onPressed: () {},
              icon: SvgPicture.asset('assets/Bag.svg'),
            ),
            title: Text('Order'),
          ),
          ListTile(
            leading: IconButton(
              onPressed: () {},
              icon: Icon(Icons.account_balance_wallet),
            ),
            title: Text('My Cards'),
          ),
          ListTile(
            leading: IconButton(onPressed: () {}, icon: Icon(Icons.settings)),
            title: Text('Settings '),
          ),
          SizedBox(height: 280),
          ListTile(
            leading: IconButton(
              onPressed: () {},
              icon: Icon(Icons.logout),
              color: Colors.red,
            ),
            title: Text(
              'Logout',
              style: TextStyle(
                color: Colors.red,
                fontWeight: FontWeight.w500,
                fontSize: 15,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
