import 'package:demo_apps/pages/main_page/main_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:flutter_svg/svg.dart';

class Nikepage extends StatefulWidget {
  const Nikepage({super.key});

  @override
  State<Nikepage> createState() => _NikepageState();
}

class _NikepageState extends State<Nikepage> {
  List products = [
    {'name': 'Adidas', 'icon': 'assets/images/product3.jpg'},
    {'name': 'Nike', 'icon': 'assets/images/img_product1.png'},
    {'name': 'Fila', 'icon': 'assets/images/img_product2.png'},
    {'name': 'Adidas', 'icon': 'assets/images/product3.jpg'},
    {'name': 'Nike', 'icon': 'assets/images/img_product1.png'},
    {'name': 'Fila', 'icon': 'assets/images/img_product2.png'},

  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
     // bottomNavigationBar: MainPage(),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
          child: Center(
            child: Column(
              children: [
                SizedBox(height: 38),
            Container(
              height: 45,
              width: 68,
              padding: EdgeInsets.symmetric(horizontal: 10),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                color: Color(0xffF5F6FA),
              ),
              child: SvgPicture.asset('assets/nike.svg', height: 25, width: 48,),
                
            ),
                SizedBox(height: 38),
                Row(
                  children: [
                    Expanded(
                      child: ListTile(
                        title: Text(
                          '365 Items',
                          style: TextStyle(
                            fontWeight: FontWeight.w500,
                            fontSize: 17,
                          ),
                        ),
                        subtitle: Text(
                          'Available in stock',
                          style: TextStyle(
                            color: Colors.grey,
                            fontSize: 15,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ),
                    ),
                    Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        color: Color(0xffF5F6FA),
                      ),
                      height: 68,
                      padding: EdgeInsets.symmetric(horizontal: 8),

                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            onPressed: () {},
                            icon: Icon(Icons.sort),
                            // icon: SvgPicture.asset('assets/Edit.svg', width: 20, height: 20),
                          ),
                          SizedBox(width: 4),
                          Text(
                            'Sort',
                            style: TextStyle(
                              fontWeight: FontWeight.w500,
                              fontSize: 15,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 20,),
                MasonryGridView.count(
                  crossAxisCount: 2,
                  crossAxisSpacing: 10,
                  itemCount: products.length,
                  padding: EdgeInsets.symmetric(horizontal: 20),
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  itemBuilder: (context, index) {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Stack(
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(10),
                              child: Image(
                                height: 300,
                                width: double.infinity,
                                image: AssetImage(
                                  products[index]['icon'],
                                ),
                                fit: BoxFit.fill,
                              ),
                            ),
                            Positioned(
                              top: 10,
                              right: 10,
                              child: SvgPicture.asset('assets/wishlist.svg'),
                            ),
                          ],
                        ),
                        Text(products[index]['name'], style: TextStyle(fontWeight: FontWeight.w500, fontSize: 11, overflow: TextOverflow.ellipsis),),
                        SizedBox(height: 5,),
                        Text('\$56', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600),)
                      ],
                    );
                  },
                ),

              ],
            ),
          ),
        ),
      ),
    );
  }
}
